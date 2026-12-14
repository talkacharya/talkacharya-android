import 'dart:async';
import 'dart:math';
import 'package:bloc/bloc.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../models/call_join.dart';
import '../models/video_rung.dart';
import '../models/call_state.dart';
import '../ports/call_ports.dart';
import 'call_proximity.dart';
import 'call_telecom.dart';
import 'rtc_engine.dart';

/// Timings, overridable in tests.
class CallTimings {
  const CallTimings({
    this.hello = const Duration(seconds: 3),
    this.reconnectAfter = const Duration(seconds: 4),
    this.reofferCooldown = const Duration(seconds: 5),
    this.stats = const Duration(seconds: 2),
    this.networkSettle = const Duration(milliseconds: 400),
    this.ringbackLimit = const Duration(seconds: 100),
    this.disconnectGrace = const Duration(milliseconds: 1500),
    this.recoverEvery = const Duration(seconds: 3),
  });

  /// Re-announce presence while not connected.
  final Duration hello;

  /// How long a `disconnected` ICE state may last before an ICE restart.
  final Duration reconnectAfter;

  /// Minimum gap between offers to the same peer (no offer storms).
  final Duration reofferCooldown;
  final Duration stats;

  /// How long to let the network settle after a change before restarting ICE.
  /// Mobile hand-offs arrive as a burst of events; this collapses them into
  /// one restart on the network the phone actually ended up on.
  final Duration networkSettle;

  /// The longest ringback ever plays. A request the astrologer never answers
  /// expires on the server after 90 s; if the news of that never reaches this
  /// phone (no socket, the room closed while minimized), the tone still stops.
  final Duration ringbackLimit;

  /// How long ICE may say `disconnected` before the call shows (and reports)
  /// reconnecting. Mobile links blink for a second all the time and ICE
  /// recovers on its own; showing each blink — a banner, a tone, billing
  /// paused — is what makes a fine call feel broken. `failed` is not waited on.
  final Duration disconnectGrace;

  /// While reconnecting, how often to try again. One attempt is not enough: the
  /// network that broke the call often loses that very message too.
  final Duration recoverEvery;
}

/// Runs one 1:1 voice call over self-hosted WebRTC.
///
/// **Signaling** (JSON on the participant-only `call:{id}` Centrifugo channel; every
/// message carries `from` = role and `sid` = a random id per call-screen instance, and
/// optionally `to` = the target sid):
///
/// * `hello` — "I'm here". Both sides broadcast it every [CallTimings.hello] until
///   connected; the non-initiator (astrologer) also answers a broadcast hello directly.
/// * `offer` — sent **only by the initiator** (customer) when it learns the peer's sid,
///   or as an ICE restart when a connected call drops.
/// * `answer`, `ice` — the usual WebRTC exchange (candidates are queued until the
///   remote description is set).
/// * `media` — "my camera just went on/off", so the peer can swap the frozen last
///   frame for an avatar. Video itself never renegotiates: both sides publish their
///   camera from the start of a video call and toggling only enables/disables the
///   track, which keeps a flaky mobile connection from having to redo SDP mid-call.
/// * `bye` — deliberate hang-up.
///
/// A new `sid` from the peer (their app restarted / screen re-opened) replaces the old
/// peer connection, so either side can drop and rejoin mid-call.
///
/// **Backend**: `reportState(connected | reconnecting | disconnected)` on every change
/// after the first connection and every `heartbeat_seconds` — the server starts
/// billing when both are connected and pauses it when a side drops or goes silent.
class CallController extends Cubit<CallState> {
  CallController({
    required CallBackend backend,
    required CallSignaling signaling,
    required RtcEngine engine,
    required CallPermissions permissions,
    CallKeepAlive keepAlive = const NoopCallKeepAlive(),
    CallConnectivity connectivity = const NoopCallConnectivity(),
    CallDiagnostics diagnostics = const NoopCallDiagnostics(),
    this.keepAliveTitle = 'Call in progress',
    this.timings = const CallTimings(),
    CallSounds sounds = const NoopCallSounds(),
    bool ringback = false,
    String? sessionId,
    String? telecomCallId,
    Stream<CallTelecomEvent>? telecomEvents,
  }) : _backend = backend,
       _telecomCallIdOverride = telecomCallId,
       _telecomEvents = telecomEvents,
       _sounds = sounds,
       _wantsRingback = ringback,
       _signaling = signaling,
       _engine = engine,
       _permissions = permissions,
       _keepAlive = keepAlive,
       _connectivity = connectivity,
       _diagnostics = diagnostics,
       sid = sessionId ?? _randomSid(),
       super(const CallState()) {
    _syncRingback(state.phase);
  }

  final CallBackend _backend;
  final CallSignaling _signaling;
  final RtcEngine _engine;
  final CallPermissions _permissions;
  final CallKeepAlive _keepAlive;
  final CallConnectivity _connectivity;
  final CallDiagnostics _diagnostics;
  final CallSounds _sounds;

  /// Overridable so tests can drive Telecom without a platform channel.
  final Stream<CallTelecomEvent>? _telecomEvents;

  /// The id this call has with Telecom. The consultation's id when the app
  /// passes it — which is what the ringing call was reported under, so the
  /// live call adopts that one instead of placing a second.
  final String? _telecomCallIdOverride;
  String get _telecomCallId => _telecomCallIdOverride ?? sid;

  /// This side placed the call: play ringback from creation (e.g. while the
  /// consultation still waits to be accepted) until audio first flows.
  final bool _wantsRingback;
  bool _ringing = false;

  /// Set the moment the call is being ended, before any network round-trip:
  /// the tone must stop when the user (or the server) ends it, not when the
  /// teardown that follows finally finishes.
  bool _ringbackOff = false;

  /// Ringback played at some point: an unanswered call still ends with the end tone.
  bool _rangBack = false;
  Timer? _ringbackLimitTimer;
  bool _connectedOnce = false;
  final String keepAliveTitle;
  final CallTimings timings;

  /// This call-screen instance's signaling id.
  final String sid;

  CallJoin? _join;
  RtcPeer? _peer;
  String? _remoteSid;
  DateTime? _lastOfferAt;
  bool _everConnected = false;
  bool _closed = false;
  final List<Map<String, dynamic>> _pendingCandidates = [];

  StreamSubscription<Map<String, dynamic>>? _signalSub;
  StreamSubscription<Map<String, dynamic>>? _candidateSub;
  StreamSubscription<RtcIceState>? _iceSub;
  StreamSubscription<RtcVideoStream?>? _localVideoSub;
  StreamSubscription<RtcVideoStream?>? _remoteVideoSub;
  StreamSubscription<void>? _networkSub;
  StreamSubscription<CallTelecomEvent>? _telecomSub;
  Timer? _helloTimer;
  Timer? _heartbeatTimer;
  Timer? _reconnectTimer;
  Timer? _statsTimer;
  Timer? _networkDebounce;
  Timer? _disconnectTimer;
  Timer? _recoverLoop;
  bool _proximityHeld = false;

  /// ICE gave up before the first connection: the next offer restarts ICE
  /// instead of repeating candidates that already failed.
  bool _iceFailedEarly = false;

  /// What ICE said last — the blink timer asks whether it is still down.
  RtcIceState? _lastIce;

  /// Signaling frames are handled one at a time, in arrival order. Handled
  /// concurrently, two quick hellos built two peers and the answer to the first
  /// offer landed on the second — a failed connect and a 5 s wait for a retry.
  Future<void> _signalChain = Future<void>.value();

  /// Latest transport sample, sent along with the next heartbeat.
  int? _lastRttMs;
  int? _lastLossPct;

  bool _mutedBeforeHold = false;

  /// Hello is announced quickly at first and backs off: a peer that opens its
  /// screen a moment later shouldn't wait a full interval in silence.
  int _helloAttempt = 0;

  /// Consecutive stats samples at either end of the scale, for [_adaptVideo].
  int _poorSamples = 0;
  int _goodSamples = 0;

  /// Where we are on [kVideoLadder]. 0 is the best picture.
  int _videoRung = 0;

  /// The camera is off because the network couldn't carry it — as opposed to
  /// because the user turned it off, which we must never quietly undo.
  bool _cameraOffForNetwork = false;

  static const _poorSamplesBeforeVideoOff = 3;
  static const _goodSamplesBeforeVideoOn = 5;

  CallJoin? get joinInfo => _join;
  bool get _initiator => _join?.initiator ?? false;
  String get _role => _join?.role ?? '';

  static String _randomSid() {
    final r = Random.secure();
    return List.generate(12, (_) => r.nextInt(36).toRadixString(36)).join();
  }

  // --- sounds ------------------------------------------------------------------

  static const _ringbackPhases = {
    CallPhase.idle,
    CallPhase.preparing,
    CallPhase.joining,
    CallPhase.waitingPeer,
    CallPhase.connecting,
  };

  void _syncRingback(CallPhase phase) {
    final want =
        _wantsRingback &&
        !_ringbackOff &&
        !_closed &&
        !_connectedOnce &&
        _ringbackPhases.contains(phase);
    if (want == _ringing) return;
    _ringing = want;
    if (want) {
      _rangBack = true;
      _sounds.startRingback();
      _ringbackLimitTimer?.cancel();
      _ringbackLimitTimer = Timer(timings.ringbackLimit, () {
        _diagnostics.log('ringback: stopped at the limit');
        _silenceRingback();
      });
    } else {
      _ringbackLimitTimer?.cancel();
      _ringbackLimitTimer = null;
      _sounds.stopRingback();
    }
  }

  /// Stop the ringback now and for good — whatever phase comes next.
  void _silenceRingback() {
    _ringbackOff = true;
    _syncRingback(state.phase);
  }

  // --- proximity ---------------------------------------------------------------

  /// Screen off while the phone is at the ear — only on a voice call that is
  /// actually live and on the earpiece. On speaker, or on video, the phone is
  /// in front of the user's face and blanking it would be wrong.
  void _syncProximity(CallState s) {
    final want =
        !s.video && !s.speakerOn && s.phase == CallPhase.connected && !_closed;
    if (want == _proximityHeld) return;
    _proximityHeld = want;
    unawaited(CallProximity.setActive(active: want));
  }

  @override
  void onChange(Change<CallState> change) {
    super.onChange(change);
    _syncProximity(change.nextState);
    final from = change.currentState.phase;
    final to = change.nextState.phase;
    if (from == to) return;
    if (to == CallPhase.connected && !_connectedOnce) {
      _connectedOnce = true;
      _syncRingback(to);
      _sounds.connected();
      return;
    }
    // A call that drops and returns gets its own pair of tones — the first
    // connect tone only ever plays once, so without these a recovery mid-call
    // is silent and indistinguishable from the call having died.
    if (to == CallPhase.reconnecting) {
      _sounds.reconnecting();
    } else if (to == CallPhase.connected && from == CallPhase.reconnecting) {
      _sounds.reconnected();
    }
    _syncRingback(to);
    if (to == CallPhase.ended && (_rangBack || from != CallPhase.idle)) {
      _sounds.ended();
    }
  }

  // --- lifecycle ---------------------------------------------------------------

  /// Ask for the mic, fetch join info, open signaling and start announcing.
  Future<void> start() async {
    if (state.phase.isLive || _closed) return;
    // A call is only started once it has been answered, so the ringback has
    // done its job: what follows is connecting, not ringing. Playing it on
    // until the audio arrived told the caller nobody had picked up, for as
    // long as the connection took.
    _silenceRingback();
    final setup = Stopwatch()..start();
    _diagnostics.log('start');
    emit(state.copyWith(phase: CallPhase.preparing, clearError: true));

    // The join is a network round-trip and the permission check is local, so
    // they overlap: on a mobile connection that is a few hundred milliseconds
    // off the front of every call. The future is started here and awaited
    // below; if the microphone is refused it is left to fail on its own.
    final joining = _joinWithRetry();
    // It is awaited below, but not on the path where the microphone is
    // refused — and a future that completes with an error and no listener at
    // all is an unhandled rejection, which the app reports as a crash.
    unawaited(joining.then((_) {}, onError: (_) {}));

    final mic = await _permissions.requestMicrophone();
    if (mic != MediaPermission.granted) {
      emit(
        state.copyWith(
          phase: CallPhase.permissionDenied,
          permanentlyDenied: mic == MediaPermission.permanentlyDenied,
        ),
      );
      return;
    }

    emit(state.copyWith(phase: CallPhase.joining));
    final CallJoin join;
    try {
      join = await joining;
    } catch (e) {
      if (_closed) return;
      _diagnostics.log('join failed: $e');
      emit(state.copyWith(phase: CallPhase.failed, error: '$e'));
      return;
    }
    if (_closed) return;
    _join = join;
    _diagnostics.log('join ready after ${setup.elapsedMilliseconds}ms');
    _diagnostics.log(
      'joined as ${join.role}${join.initiator ? ' (initiator)' : ''}, '
      '${join.iceServers.length} ice servers, video=${join.video}',
    );

    // Only a video consultation asks for the camera, and only once we know that is
    // what this call is — a voice call never triggers the camera prompt.
    var video = join.video;
    if (video) {
      final camera = await _permissions.requestCamera();
      if (camera != MediaPermission.granted) {
        // Carry on with audio: losing the picture is better than losing a paid
        // session the customer is already being charged for.
        video = false;
      }
      if (_closed) return;
    }
    emit(state.copyWith(video: join.video, cameraOn: video));

    // Subscribed *before* opening the camera: `localVideo` is a broadcast stream,
    // which never replays a missed event to a late listener. `openMedia()` pushes
    // the camera's first frame stream as its very last step, so listening only
    // after it returns misses that one event forever — the self-view tile then
    // stays blank until something else (toggling the camera) pushes a second one.
    // That was a real bug, not a hypothetical: the self-view only ever appeared
    // after switching the camera off and back on.
    _localVideoSub = _engine.localVideo.listen(
      (stream) => _emitIfOpen(
        stream == null
            ? state.copyWith(clearLocalVideo: true)
            : state.copyWith(localVideo: stream),
      ),
    );

    // Subscribe during device startup, but defer peer negotiation until tracks exist.
    final signals =
        _signaling
            .frames(join.signalingChannel)
            .listen(_queueSignal, onError: (_) {})
          ..pause();
    _signalSub = signals;
    try {
      await _engine.openMedia(video: video);
      if (_closed) return;
      _diagnostics.log('media ready after ${setup.elapsedMilliseconds}ms');
    } catch (e) {
      await signals.cancel();
      if (_closed) return;
      emit(state.copyWith(phase: CallPhase.failed, error: 'microphone: $e'));
      return;
    }
    if (video) emit(state.copyWith(speakerOn: true));

    _networkSub = _connectivity.changes.listen(
      (_) => _onNetworkChanged(),
      onError: (_) {},
    );
    _telecomSub = (_telecomEvents ?? CallTelecom.events).listen(
      _onTelecom,
      onError: (_) {},
    );
    // Tell Android this phone is in a call. Best-effort: if Telecom declines,
    // the consultation runs exactly as it did before.
    unawaited(
      CallTelecom.start(callId: _telecomCallId, peerName: join.peerName),
    );
    unawaited(
      _keepAlive.start(
        title: keepAliveTitle,
        text: join.peerName,
        video: video,
      ),
    );
    if (video) unawaited(_keepScreenOn());

    emit(state.copyWith(phase: CallPhase.waitingPeer, peerName: join.peerName));
    signals.resume();
    _sendHello();
    _scheduleHello();
    _heartbeatTimer = Timer.periodic(
      Duration(seconds: max(3, join.heartbeatSeconds)),
      (_) => _heartbeat(),
    );
  }

  /// Keep the screen lit through a video call. A device (or a test) without
  /// the plugin just doesn't — never a reason for the call itself to fail.
  Future<void> _keepScreenOn() async {
    try {
      await WakelockPlus.enable();
    } catch (_) {}
  }

  /// Re-announce presence until the peer answers, quickly at first.
  ///
  /// A flat interval means the side that opens its call screen a moment later
  /// waits a whole one in silence before it hears from us. The first few
  /// retries are fractions of [CallTimings.hello] so the common case — both
  /// screens opening within a second or two of each other — connects almost at
  /// once, then it settles down to the steady interval.
  void _scheduleHello() {
    _helloTimer?.cancel();
    final base = timings.hello.inMilliseconds;
    final ms = switch (_helloAttempt) {
      0 => base ~/ 10,
      1 => base ~/ 4,
      2 => base ~/ 2,
      _ => base,
    };
    _helloAttempt++;
    _helloTimer = Timer(Duration(milliseconds: max(ms, 1)), () {
      if (_closed || state.phase == CallPhase.connected) return;
      _sendHello();
      _scheduleHello();
    });
  }

  Future<CallJoin> _joinWithRetry() async {
    Object? last;
    for (var attempt = 0; attempt < 3; attempt++) {
      try {
        return await _backend.join();
      } catch (e) {
        last = e;
        await Future<void>.delayed(Duration(milliseconds: 600 * (attempt + 1)));
        if (_closed) break;
      }
    }
    throw last ?? StateError('join failed');
  }

  /// Retry after the user granted the microphone in settings.
  Future<void> retry() async {
    if (state.phase == CallPhase.permissionDenied ||
        state.phase == CallPhase.failed) {
      emit(state.copyWith(phase: CallPhase.idle));
      await start();
    }
  }

  Future<void> openSettings() => _permissions.openSettings();

  /// The user ends the call: tell the peer, the backend, then tear down.
  Future<void> hangUp() async {
    if (state.phase == CallPhase.ended) return;
    _silenceRingback();
    await _publish({'t': 'bye'});
    unawaited(_report(CallNetState.disconnected));
    try {
      await _backend.endConsultation();
    } catch (_) {}
    await _teardown(CallEndReason.localHangUp);
  }

  /// The consultation ended server-side (balance ran out, peer ended, ops…).
  Future<void> onConsultationEnded() async {
    if (state.phase == CallPhase.ended) return;
    _silenceRingback();
    await _publish({'t': 'bye'});
    await _teardown(CallEndReason.consultationEnded);
  }

  Future<void> toggleMute() async {
    final muted = !state.muted;
    try {
      await _engine.setMicrophoneEnabled(!muted);
    } catch (_) {}
    emit(state.copyWith(muted: muted));
  }

  /// Send the audio to [output] — the picker the call screen shows once a
  /// headset is connected. Only through Telecom: it is the one that knows
  /// the headset is there, and the one that owns the route.
  Future<void> selectAudioRoute(CallAudioOutput output) async {
    if (output == CallAudioOutput.speaker ||
        output == CallAudioOutput.earpiece) {
      if (!await CallTelecom.setAudioRoute(output)) {
        try {
          await _engine.setSpeakerphone(output == CallAudioOutput.speaker);
        } catch (_) {}
      }
      _emitIfOpen(
        state.copyWith(
          speakerOn: output == CallAudioOutput.speaker,
          bluetooth: false,
        ),
      );
      return;
    }
    // Headsets have no fallback — without Telecom we cannot address one. The
    // route event that follows is what updates the state.
    await CallTelecom.setAudioRoute(output);
  }

  Future<void> toggleSpeaker() async {
    final on = !state.speakerOn;
    // Telecom owns the route when it is managing the call, and it is the only
    // one aware of a connected headset — going around it leaves the two
    // disagreeing about where the audio is. It answers false when it isn't
    // managing this call, and then the engine sets the route itself.
    if (!await CallTelecom.setSpeaker(on: on)) {
      try {
        await _engine.setSpeakerphone(on);
      } catch (_) {}
    }
    _emitIfOpen(state.copyWith(speakerOn: on, bluetooth: false));
  }

  /// Camera on/off during a video call. The track stays in place (no renegotiation);
  /// the peer is told so their tile can fall back to an avatar.
  ///
  /// Pressing this hands control back to the user: if the network had paused
  /// the picture ([_adaptVideo]), it stops trying to manage it from here on.
  Future<void> toggleCamera() async {
    if (!state.video) return;
    _cameraOffForNetwork = false;
    _poorSamples = 0;
    _goodSamples = 0;
    await _setCamera(!state.cameraOn, pausedForNetwork: false);
  }

  Future<void> _setCamera(bool on, {required bool pausedForNetwork}) async {
    if (!state.video) return;
    try {
      await _engine.setCameraEnabled(on);
    } catch (_) {}
    _emitIfOpen(
      state.copyWith(cameraOn: on, videoPausedForNetwork: pausedForNetwork),
    );
    await _publish({'t': 'media', 'video': on});
  }

  /// Front <-> back camera.
  Future<void> switchCamera() async {
    if (!state.video || !state.cameraOn) return;
    try {
      final front = await _engine.switchCamera();
      emit(state.copyWith(frontCamera: front));
    } catch (_) {}
  }

  // --- signaling -------------------------------------------------------------------

  Future<void> _publish(Map<String, dynamic> body) async {
    final join = _join;
    if (join == null) return;
    try {
      await _signaling.publish(join.signalingChannel, {
        ...body,
        'from': _role,
        'sid': sid,
        'v': 1,
      });
    } catch (_) {}
  }

  void _sendHello({String? to}) =>
      unawaited(_publish({'t': 'hello', 'to': ?to}));

  void _queueSignal(Map<String, dynamic> msg) {
    _signalChain = _signalChain.then((_) => _onSignal(msg)).catchError((
      Object e,
    ) {
      _diagnostics.log('signal handling failed: $e');
    });
  }

  Future<void> _onSignal(Map<String, dynamic> msg) async {
    if (_closed) return;
    final from = msg['from'];
    final remoteSid = msg['sid'] as String?;
    if (from == null || from == _role || remoteSid == null) return; // own echo
    final to = msg['to'] as String?;
    if (to != null && to != sid) return;

    switch (msg['t']) {
      case 'hello':
        await _onHello(remoteSid, broadcast: to == null);
      case 'offer':
        if (!_initiator) await _onOffer(remoteSid, '${msg['sdp']}');
      case 'answer':
        if (_initiator && remoteSid == _remoteSid) {
          await _onAnswer('${msg['sdp']}');
        }
      case 'ice':
        await _onRemoteCandidate(
          remoteSid,
          (msg['c'] as Map?)?.cast<String, dynamic>(),
        );
      case 'media':
        _emitIfOpen(state.copyWith(peerCameraOn: msg['video'] == true));
      case 'quality':
        final q = (msg['q'] as num?)?.toInt() ?? 0;
        if (q > 0) _emitIfOpen(state.copyWith(peerQuality: q));
      case 'bye':
        if (remoteSid == _remoteSid || _remoteSid == null) {
          await _teardown(CallEndReason.remoteHangUp);
        }
    }
  }

  Future<void> _onHello(String remoteSid, {required bool broadcast}) async {
    _diagnostics.log('hello from peer');
    if (_initiator) {
      final newPeer = _peer == null || _remoteSid != remoteSid;
      if (newPeer) {
        await _newPeer(remoteSid);
        await _offer();
      } else if (state.phase != CallPhase.connected && _offerCooledDown) {
        await _offer(iceRestart: _everConnected || _iceFailedEarly);
      }
    } else {
      if (broadcast) _sendHello(to: remoteSid);
      // Prepare while the caller creates its offer. ICE can arrive before SDP.
      if (_peer == null || _remoteSid != remoteSid) {
        await _newPeer(remoteSid);
      }
    }
    if (state.phase == CallPhase.waitingPeer) {
      emit(state.copyWith(phase: CallPhase.connecting));
    }
    if (state.video) await _publish({'t': 'media', 'video': state.cameraOn});
    // Re-announce on a hello: whoever just arrived has no idea how our line is
    // doing, and 0 has to read as unknown rather than as good.
    if (state.quality > 0) await _publish({'t': 'quality', 'q': state.quality});
  }

  bool get _offerCooledDown =>
      _lastOfferAt == null ||
      DateTime.now().difference(_lastOfferAt!) >= timings.reofferCooldown;

  Future<void> _offer({bool iceRestart = false}) async {
    final peer = _peer;
    final to = _remoteSid;
    if (peer == null || to == null) return;
    _lastOfferAt = DateTime.now();
    try {
      final sdp = await peer.createOffer(iceRestart: iceRestart);
      await _publish({'t': 'offer', 'to': to, 'sdp': sdp});
      _diagnostics.log('offer sent');
    } catch (_) {}
  }

  Future<void> _onOffer(String remoteSid, String sdp) async {
    _diagnostics.log('offer received');
    if (_peer == null || _remoteSid != remoteSid) {
      await _newPeer(remoteSid);
    }
    try {
      final answer = await _peer!.acceptOffer(sdp);
      await Future.wait([
        _publish({'t': 'answer', 'to': remoteSid, 'sdp': answer}),
        _flushCandidates(),
      ]);
      _diagnostics.log('answer sent');
      if (state.phase == CallPhase.waitingPeer) {
        emit(state.copyWith(phase: CallPhase.connecting));
      }
    } catch (_) {}
  }

  Future<void> _onAnswer(String sdp) async {
    _diagnostics.log('answer received');
    try {
      await _peer?.acceptAnswer(sdp);
      await _flushCandidates();
    } catch (_) {}
  }

  Future<void> _onRemoteCandidate(
    String remoteSid,
    Map<String, dynamic>? c,
  ) async {
    if (c == null || remoteSid != _remoteSid) return;
    final peer = _peer;
    if (peer == null || !peer.hasRemoteDescription) {
      _pendingCandidates.add(c);
      return;
    }
    try {
      await peer.addRemoteCandidate(c);
    } catch (_) {}
  }

  Future<void> _flushCandidates() async {
    final peer = _peer;
    if (peer == null) return;
    final queued = List.of(_pendingCandidates);
    _pendingCandidates.clear();
    for (final c in queued) {
      try {
        await peer.addRemoteCandidate(c);
      } catch (_) {}
    }
  }

  // --- peer connection --------------------------------------------------------------

  Future<void> _newPeer(String remoteSid) async {
    await _dropPeer();
    _remoteSid = remoteSid;
    final peer = await _engine.createPeer(
      _join?.iceServers ?? const [],
      video: state.video,
    );
    if (_closed) {
      await peer.close();
      return;
    }
    _peer = peer;
    _candidateSub = peer.localCandidates.listen(
      (c) => unawaited(_publish({'t': 'ice', 'to': _remoteSid, 'c': c})),
    );
    _iceSub = peer.iceStates.listen(_onIceState);
    _remoteVideoSub = peer.remoteVideo.listen(
      (stream) => _emitIfOpen(
        stream == null
            ? state.copyWith(clearRemoteVideo: true)
            : state.copyWith(remoteVideo: stream),
      ),
    );
  }

  Future<void> _dropPeer() async {
    await _candidateSub?.cancel();
    await _iceSub?.cancel();
    await _remoteVideoSub?.cancel();
    _candidateSub = null;
    _iceSub = null;
    _remoteVideoSub = null;
    if (state.remoteVideo != null) {
      _emitIfOpen(state.copyWith(clearRemoteVideo: true));
    }
    _pendingCandidates.clear();
    final peer = _peer;
    _peer = null;
    await peer?.close();
  }

  void _onIceState(RtcIceState ice) {
    if (_closed) return;
    _lastIce = ice;
    switch (ice) {
      case RtcIceState.connected:
        _reconnectTimer?.cancel();
        _disconnectTimer?.cancel();
        _disconnectTimer = null;
        _stopRecoverLoop();
        _iceFailedEarly = false;
        _diagnostics.log(_everConnected ? 'ice: recovered' : 'ice: connected');
        _everConnected = true;
        emit(
          state.copyWith(
            phase: CallPhase.connected,
            connectedAt: state.connectedAt ?? DateTime.now(),
          ),
        );
        _startStats();
        // Cap the sender the moment there is one. Unconstrained video will
        // happily take the bandwidth the voice needs, and the voice is what is
        // being paid for.
        if (state.video) unawaited(_applyVideoRung(kVideoLadder[_videoRung]));
        unawaited(_report(CallNetState.connected));
      case RtcIceState.disconnected:
      case RtcIceState.failed:
        if (!_everConnected) {
          // Still negotiating — hellos keep retrying; a failure makes the next
          // offer an ICE restart.
          if (ice == RtcIceState.failed) _iceFailedEarly = true;
          return;
        }
        _diagnostics.log(
          'ice: ${ice.name}'
          '${state.relayed ? ' (relayed)' : ''} rtt=${_lastRttMs}ms '
          'loss=$_lastLossPct%',
        );
        if (ice == RtcIceState.failed) {
          _disconnectTimer?.cancel();
          _disconnectTimer = null;
          _enterReconnecting();
          _reconnectTimer?.cancel();
          _reconnectTimer = Timer(Duration.zero, _recover);
        } else if (state.phase != CallPhase.reconnecting &&
            _disconnectTimer == null) {
          // A blink, most of the time: give ICE its moment before anyone sees it.
          _disconnectTimer = Timer(timings.disconnectGrace, () {
            _disconnectTimer = null;
            if (_closed || _lastIce == RtcIceState.connected) return;
            _enterReconnecting();
            _reconnectTimer?.cancel();
            _reconnectTimer = Timer(timings.reconnectAfter, _recover);
          });
        }
      case RtcIceState.checking:
      case RtcIceState.closed:
        break;
    }
  }

  /// The call shows, sounds and reports that it is recovering, and keeps trying.
  void _enterReconnecting() {
    if (_closed) return;
    if (state.phase != CallPhase.reconnecting) {
      emit(state.copyWith(phase: CallPhase.reconnecting));
      unawaited(_report(CallNetState.reconnecting));
    }
    _recoverLoop ??= Timer.periodic(timings.recoverEvery, (_) {
      if (_closed || state.phase != CallPhase.reconnecting) {
        _stopRecoverLoop();
        return;
      }
      unawaited(_recover());
    });
  }

  void _stopRecoverLoop() {
    _recoverLoop?.cancel();
    _recoverLoop = null;
  }

  /// ICE restart from the initiator; the other side asks for one with a hello.
  ///
  /// [force] skips the re-offer cooldown, for a recovery we already know is
  /// needed (the network changed underneath us) rather than one ICE is merely
  /// suspicious about.
  Future<void> _recover({bool force = false}) async {
    if (_closed || state.phase == CallPhase.connected) return;
    if (_initiator) {
      if (force || _offerCooledDown) await _offer(iceRestart: true);
    } else {
      _sendHello();
    }
  }

  /// Android's telecom stack acted on the call it is managing for us.
  ///
  /// A hold is what happens when a cellular call takes the line: the
  /// consultation stays up and billed, but our microphone goes quiet so the
  /// astrologer isn't listening in on the other conversation. A disconnect is
  /// Telecom taking the call away — a headset hang-up button, or the system
  /// making room — and is as final as pressing End.
  Future<void> _onTelecom(CallTelecomEvent event) async {
    if (_closed) return;
    switch (event) {
      case TelecomHold():
        _diagnostics.log('telecom: held (cellular call)');
        _mutedBeforeHold = state.muted;
        if (!state.muted) await toggleMute();
      case TelecomUnhold():
        _diagnostics.log('telecom: released');
        if (!_mutedBeforeHold && state.muted) await toggleMute();
      case TelecomDisconnect(:final callId):
        // Another call's disconnect — a ring declined elsewhere — is not ours.
        if (callId.isNotEmpty && callId != _telecomCallId) return;
        _diagnostics.log('telecom: disconnect');
        await hangUp();
      case TelecomAudioRoute(
        speaker: final speaker,
        bluetooth: final bluetooth,
        :final routes,
      ):
        // Telecom owns the route, so this corrects our own idea of it — a
        // headset connecting mid-call used to leave the speaker button
        // claiming something that was no longer true. The set of routes is
        // what decides whether the screen shows a toggle or a picker.
        final routesChanged =
            routes.isNotEmpty &&
            (routes.length != state.audioRoutes.length ||
                !routes.containsAll(state.audioRoutes));
        if (speaker != state.speakerOn ||
            bluetooth != state.bluetooth ||
            routesChanged) {
          _diagnostics.log(
            'audio route: ${bluetooth ? 'bluetooth' : (speaker ? 'speaker' : 'earpiece')}',
          );
          _emitIfOpen(
            state.copyWith(
              speakerOn: speaker,
              bluetooth: bluetooth,
              audioRoutes: routes.isEmpty ? null : routes,
            ),
          );
        }
      case TelecomAnswer() || TelecomReject() || TelecomMissed():
        // A ringing consultation — the app acts on those, not the live call.
        break;
    }
  }

  /// The phone moved to another network (Wi-Fi <-> mobile, or came back from a
  /// dead spot). Whatever path the call was on is gone, so restart ICE now:
  /// waiting for ICE to work that out itself costs seconds of silence, and on
  /// a paid call that silence is the customer's money.
  ///
  /// Debounced, because a hand-off arrives as a burst of events and only the
  /// network the phone settles on is worth renegotiating against.
  void _onNetworkChanged() {
    if (_closed || !_everConnected) return;
    _diagnostics.log('network changed');
    _networkDebounce?.cancel();
    _networkDebounce = Timer(timings.networkSettle, () {
      if (_closed || !_everConnected) return;
      if (state.phase != CallPhase.connected &&
          state.phase != CallPhase.reconnecting) {
        return; // ended, failed — nothing to recover
      }
      _disconnectTimer?.cancel();
      _disconnectTimer = null;
      _enterReconnecting();
      _reconnectTimer?.cancel();
      unawaited(_recover(force: true));
    });
  }

  // --- backend + stats ----------------------------------------------------------------

  bool _reportedConnection = false;

  Future<void> _report(CallNetState s) async {
    final elapsed = Stopwatch()..start();
    final initial = s == CallNetState.connected && !_reportedConnection;
    if (initial) _reportedConnection = true;
    try {
      final body = await _backend.reportState(
        s,
        relayed: state.relayed ? true : null,
        quality: state.quality > 0 ? state.quality : null,
        rttMs: _lastRttMs,
        lossPct: _lastLossPct,
      );
      // The server tells us the consultation ended (balance ran out, ops ended
      // it, the other side hung up before the signaling 'bye' arrived, etc.).
      // Without this the heartbeat loop keeps hammering /call/state forever on
      // an already-ended call — we saw this filling the log every few seconds.
      final status = body?['status'];
      if (initial) {
        _diagnostics.log(
          'connected report: ${elapsed.elapsedMilliseconds}ms, status=$status',
        );
      }
      if (_finishedStatuses.contains(status) && !_closed) {
        _diagnostics.log('server: consultation $status (heartbeat response)');
        unawaited(onConsultationEnded());
      }
    } catch (_) {
      if (initial) {
        _reportedConnection = false;
        _diagnostics.log(
          'connected report failed after ${elapsed.elapsedMilliseconds}ms',
        );
      }
    }
  }

  /// Consultation statuses after which there is no call left to run.
  static const _finishedStatuses = {
    'ended',
    'no_show',
    'cancelled',
    'expired',
    'rejected',
  };

  void _heartbeat() {
    if (_closed) return;
    unawaited(
      _report(
        state.phase == CallPhase.connected
            ? CallNetState.connected
            : CallNetState.reconnecting,
      ),
    );
  }

  void _startStats() {
    _statsTimer ??= Timer.periodic(timings.stats, (_) => _sampleStats());
    unawaited(_sampleStats());
  }

  Future<void> _sampleStats() async {
    final peer = _peer;
    if (peer == null || _closed) return;
    try {
      final s = await peer.stats();
      final rtt = s.roundTripSeconds;
      final loss = s.lossRatio;
      if (rtt != null) _lastRttMs = (rtt * 1000).round().clamp(0, 60000);
      if (loss != null) _lastLossPct = (loss * 100).round().clamp(0, 100);
      var quality = state.quality;
      if (rtt != null || loss != null) {
        final r = rtt ?? 0;
        final l = loss ?? 0;
        quality = (r < 0.3 && l < 0.02)
            ? 3
            : (r < 0.6 && l < 0.06)
            ? 2
            : 1;
      }
      if (!isClosed) {
        final changed = quality != state.quality;
        emit(
          state.copyWith(quality: quality, relayed: s.relayed ?? state.relayed),
        );
        // Only on a change: the sampler runs every few seconds and the other
        // side does not need a frame per sample to know the line is fine.
        if (changed && quality > 0) {
          unawaited(_publish({'t': 'quality', 'q': quality}));
        }
      }
      await _adaptVideo(quality);
    } catch (_) {}
  }

  /// Give the picture up a step at a time, and take it back the same way.
  ///
  /// Video is what saturates a weak link, and when it does the audio goes with
  /// it — which on a paid consultation is the part that actually matters. But
  /// going straight from full resolution to no camera throws away the whole
  /// middle of the range, which is where most mobile connections actually sit:
  /// a smaller, softer picture is worth far more to both sides than none.
  ///
  /// Only the bottom rung turns the camera off, and only after the rungs above
  /// it have failed to hold.
  ///
  /// The thresholds stay deliberately asymmetric: quick to step down (~3 poor
  /// samples), slow to step back up (~5 good). A borderline link should settle
  /// rather than flap.
  Future<void> _adaptVideo(int quality) async {
    if (_closed || !state.video || state.phase != CallPhase.connected) return;

    if (quality >= 3) {
      _poorSamples = 0;
      _goodSamples++;
      if (_goodSamples < _goodSamplesBeforeVideoOn) return;
      _goodSamples = 0;
      await _stepVideo(-1);
      return;
    }

    if (quality <= 1) {
      _goodSamples = 0;
      _poorSamples++;
      if (_poorSamples < _poorSamplesBeforeVideoOff) return;
      _poorSamples = 0;
      await _stepVideo(1);
      return;
    }
    // quality 2: good enough to hold where we are, not good enough to climb.
    _poorSamples = 0;
    _goodSamples = 0;
  }

  /// Move [by] rungs down (+1, worse) or up (-1, better) the ladder.
  Future<void> _stepVideo(int by) async {
    final target = (_videoRung + by).clamp(0, kVideoLadder.length - 1);
    if (target == _videoRung) return;
    // A camera the user turned off themselves stays off; we only ever undo our
    // own doing.
    if (!state.cameraOn && !_cameraOffForNetwork) return;

    _videoRung = target;
    final rung = kVideoLadder[target];

    if (rung.cameraOff) {
      if (state.cameraOn) {
        _cameraOffForNetwork = true;
        _diagnostics.log('video paused: weak connection');
        await _setCamera(false, pausedForNetwork: true);
      }
      return;
    }

    await _applyVideoRung(rung);
    if (!state.cameraOn && _cameraOffForNetwork) {
      _cameraOffForNetwork = false;
      _diagnostics.log('video resumed at ${rung.label}');
      await _setCamera(true, pausedForNetwork: false);
    } else {
      _diagnostics.log('video ${rung.label}');
    }
  }

  Future<void> _applyVideoRung(VideoRung rung) async {
    final peer = _peer;
    if (peer == null || rung.cameraOff) return;
    try {
      await peer.setVideoSendQuality(
        scaleDownBy: rung.scaleDownBy,
        maxBitrateBps: rung.maxBitrateBps,
        maxFramerate: rung.maxFramerate,
      );
    } catch (_) {
      // Never a reason to drop a call.
    }
  }

  void _emitIfOpen(CallState next) {
    if (!isClosed && !_closed) emit(next);
  }

  // --- teardown ------------------------------------------------------------------------

  Future<void> _teardown(CallEndReason reason) async {
    if (_closed) return;
    _closed = true;
    // Before anything that can wait or fail.
    _silenceRingback();
    try {
      await _release(reason);
    } catch (e) {
      _diagnostics.log('teardown step failed: $e');
    } finally {
      if (!isClosed) {
        emit(
          state.copyWith(
            phase: CallPhase.ended,
            endReason: reason,
            clearLocalVideo: true,
            clearRemoteVideo: true,
          ),
        );
      }
    }
  }

  /// Everything a finished call lets go of. Each step is on its own: one that
  /// throws must not keep the next (the microphone, Telecom, the screen lock)
  /// held.
  Future<void> _release(CallEndReason reason) async {
    Future<void> step(Future<void> Function() f) async {
      try {
        await f();
      } catch (_) {}
    }

    // The last breadcrumb, and the one that says how the call actually went.
    _diagnostics.log(
      'call ended: ${reason.name}, connected=$_everConnected '
      'relayed=${state.relayed} quality=${state.quality} '
      'rtt=${_lastRttMs}ms loss=$_lastLossPct%',
    );
    _helloTimer?.cancel();
    _heartbeatTimer?.cancel();
    _reconnectTimer?.cancel();
    _statsTimer?.cancel();
    _networkDebounce?.cancel();
    _disconnectTimer?.cancel();
    _stopRecoverLoop();
    _ringbackLimitTimer?.cancel();
    await step(() async => _signalSub?.cancel());
    await step(() async => _localVideoSub?.cancel());
    await step(() async => _networkSub?.cancel());
    await step(() async => _telecomSub?.cancel());
    await step(_dropPeer);
    await step(_engine.release);
    unawaited(step(_keepAlive.stop));
    await step(WakelockPlus.disable);
    // Or the OS goes on believing this phone is in a call — blocking the next
    // one and holding the audio route.
    unawaited(CallTelecom.end());
    // Never leave the proximity lock behind: the screen would stay dark and
    // the phone would look broken long after the call is over.
    if (_proximityHeld) {
      _proximityHeld = false;
      unawaited(CallProximity.setActive(active: false));
    }
  }

  @override
  Future<void> close() async {
    if (!_closed) {
      // screen closed without an explicit hang-up (e.g. app killed the route)
      if (_everConnected) unawaited(_report(CallNetState.disconnected));
      await _teardown(CallEndReason.none);
    }
    return super.close();
  }
}
