import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../engine/call_controller.dart';
import '../models/booking_call.dart';
import '../models/call_join.dart';
import '../models/call_state.dart';
import '../ports/call_ports.dart';
import 'call_hub.dart';
import 'call_screen.dart';

/// Builds the app's call engine around [backend].
typedef BookingCallEngine =
    CallController Function(
      CallBackend backend, {
      required String telecomId,
      required bool ringback,
    });

/// A booking's call from the first ring to the hang-up, on either side.
///
/// The astrologer sees it ringing until the customer answers; the customer
/// sees who is calling, with Accept and Decline. Once connected it is the
/// ordinary call screen, and can be minimized like one.
class BookingCallPage extends StatefulWidget {
  const BookingCallPage({
    required this.callId,
    required this.api,
    required this.hub,
    required this.engine,
    required this.changes,
    this.placed,
    this.answer = false,
    this.strings = const CallStrings(),
    this.accent,
    this.onRinging,
    this.onSettled,
    this.onOver,
    super.key,
  });

  final String callId;
  final BookingCallApi api;
  final CallHub hub;
  final BookingCallEngine engine;

  /// Every booking call's news, as the realtime channel brings it.
  final Stream<BookingCall> changes;

  /// The call as placing it answered, so the astrologer's screen opens at once.
  final BookingCall? placed;

  /// Already answered outside the app (a headset, a watch): go straight in.
  final bool answer;
  final CallStrings strings;
  final Color? accent;

  /// The customer's phone should start / stop ringing in the app.
  final VoidCallback? onRinging;
  final VoidCallback? onSettled;

  /// It ended without a conversation ([BookingCall.status] says how).
  final void Function(BookingCall call)? onOver;

  /// The call whose page is up, so nothing opens a second one for it.
  static String? showing;

  @override
  State<BookingCallPage> createState() => _BookingCallPageState();
}

class _BookingCallPageState extends State<BookingCallPage> {
  BookingCall? _call;
  CallController? _engine;
  StreamSubscription<BookingCall>? _sub;
  Timer? _poll;
  bool _busy = false;
  bool _leaving = false;

  String get _ringId => BookingCall.ringIdOf(widget.callId);

  @override
  void initState() {
    super.initState();
    BookingCallPage.showing = widget.callId;
    _sub = widget.changes.where((c) => c.id == widget.callId).listen(_onNews);
    widget.hub.roomOpened(_ringId);
    if (widget.hub.isFor(_ringId)) {
      // Back from the minimized bar: the same call, never a second one.
      _engine = widget.hub.controller;
      widget.hub.expand();
      return;
    }
    final placed = widget.placed;
    if (placed != null) {
      _onNews(placed);
    } else {
      unawaited(_refresh());
    }
    // The realtime frame is what moves this on; the poll is for when it is lost.
    _poll = Timer.periodic(const Duration(seconds: 3), (_) {
      if (_call?.isRinging ?? true) unawaited(_refresh());
    });
  }

  @override
  void dispose() {
    if (BookingCallPage.showing == widget.callId) {
      BookingCallPage.showing = null;
    }
    unawaited(_sub?.cancel());
    _poll?.cancel();
    widget.onSettled?.call();
    final hub = widget.hub..roomClosed(_ringId);
    final engine = _engine;
    if (engine != null && hub.isFor(_ringId)) {
      if (engine.state.phase.isLive) {
        hub.minimize();
      } else {
        // Left while it still rang, or before it connected: that is hanging up.
        // Let go of it at once; telling the server doesn't wait on the phone's
        // own clean-up, nor the other way round.
        unawaited(engine.hangUp());
        unawaited(hub.release());
      }
    }
    super.dispose();
  }

  Future<void> _refresh() async {
    try {
      final call = await widget.api.get(widget.callId);
      if (mounted) _onNews(call);
    } catch (_) {
      // Offline for a moment; the next try, or the frame, says.
      if (mounted && _call == null && widget.placed == null) _leave();
    }
  }

  void _onNews(BookingCall call) {
    if (!mounted || _leaving) return;
    final first = _call == null;
    setState(() => _call = call);
    if (call.isOver) {
      widget.onSettled?.call();
      final engine = _engine;
      if (engine == null || engine.state.phase == CallPhase.idle) {
        widget.onOver?.call(call);
        if (engine != null) unawaited(engine.onConsultationEnded());
        _leave();
      } else {
        unawaited(engine.onConsultationEnded());
      }
      return;
    }
    if (call.isCustomer) {
      if (call.isRinging) {
        if (first && widget.answer) {
          unawaited(_accept());
        } else if (first) {
          widget.onRinging?.call();
        }
      } else if (first) {
        // Answered already (the app restarted in the middle): go back in.
        final engine = _begin(ringback: false);
        if (engine != null) unawaited(engine.start());
      }
      return;
    }
    final engine = _begin(ringback: call.isRinging);
    if (call.isAnswered && engine?.state.phase == CallPhase.idle) {
      unawaited(engine!.start());
    }
  }

  /// The call engine, made on first use and handed to the app-wide hub.
  CallController? _begin({required bool ringback, CallJoin? joined}) {
    final existing = _engine;
    final call = _call;
    if (existing != null || call == null) return existing;
    final engine = widget.engine(
      BookingCallBackend(widget.api, call.id, joined: joined),
      telecomId: call.ringId,
      ringback: ringback,
    );
    widget.hub.attach(
      engine,
      CallInfo(
        consultationId: call.ringId,
        peerName: call.peerName,
        video: call.video,
      ),
    );
    setState(() => _engine = engine);
    return engine;
  }

  Future<void> _accept() async {
    if (_busy) return;
    setState(() => _busy = true);
    widget.onSettled?.call();
    try {
      final joined = await widget.api.accept(widget.callId);
      if (!mounted) return;
      await _begin(ringback: false, joined: joined)?.start();
    } catch (_) {
      // Given up while the customer reached for the button.
      if (mounted) _leave();
    }
  }

  Future<void> _decline() async {
    if (_busy) return;
    setState(() => _busy = true);
    widget.onSettled?.call();
    try {
      await widget.api.end(widget.callId);
    } catch (_) {}
    if (mounted) _leave();
  }

  void _leave() {
    if (_leaving) return;
    _leaving = true;
    // Not inside a build or initState.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) Navigator.of(context).pop();
    });
    WidgetsBinding.instance.scheduleFrame();
  }

  @override
  Widget build(BuildContext context) {
    final engine = _engine;
    final call = _call;
    if (engine == null) {
      return _Incoming(
        call: call,
        busy: _busy,
        accent: widget.accent,
        onAccept: _accept,
        onDecline: _decline,
      );
    }
    return BlocProvider.value(
      value: engine,
      child: BlocBuilder<CallController, CallState>(
        buildWhen: (a, b) => a.phase != b.phase,
        builder: (context, state) => CallScreen(
          // Only a running call can be minimized. Leaving earlier gives it up.
          onMinimize: state.phase.isLive
              ? () {
                  widget.hub.minimize();
                  Navigator.of(context).maybePop();
                }
              : null,
          peerName: call?.peerName ?? widget.hub.info?.peerName ?? '',
          strings: widget.strings,
          accent: widget.accent,
          statusOverride: state.phase == CallPhase.idle
              ? widget.strings.ringing
              : null,
          onEnded: _leave,
        ),
      ),
    );
  }
}

class _Incoming extends StatelessWidget {
  const _Incoming({
    required this.call,
    required this.busy,
    required this.onAccept,
    required this.onDecline,
    this.accent,
  });

  /// Null for the moment it is still being looked up.
  final BookingCall? call;
  final bool busy;
  final Color? accent;
  final VoidCallback onAccept;
  final VoidCallback onDecline;

  @override
  Widget build(BuildContext context) {
    final hindi = Localizations.localeOf(context).languageCode == 'hi';
    final c = call;
    final halo = accent ?? const Color(0xFFFFB347);
    return PopScope(
      // Answered or declined, not backed out of.
      canPop: c == null || c.isOver || busy,
      child: Scaffold(
        backgroundColor: const Color(0xFF140B2E),
        body: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF140B2E), Color(0xFF2A1454)],
            ),
          ),
          child: SafeArea(
            child: c == null || !c.isCustomer
                ? const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  )
                : Column(
                    children: [
                      const SizedBox(height: 72),
                      CircleAvatar(
                        radius: 52,
                        backgroundColor: halo.withValues(alpha: 0.25),
                        child: Text(
                          c.peerName.isEmpty
                              ? '★'
                              : c.peerName.characters.first.toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 40,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        c.peerName,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        c.video
                            ? (hindi ? 'वीडियो कॉल आ रही है' : 'Video call')
                            : (hindi ? 'वॉइस कॉल आ रही है' : 'Voice call'),
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Text(
                          '${c.title} · ${hindi ? 'मुफ़्त' : 'Free'}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _RoundButton(
                            icon: Icons.call_end_rounded,
                            color: const Color(0xFFE53935),
                            label: hindi ? 'मना करें' : 'Decline',
                            onTap: busy ? null : onDecline,
                          ),
                          _RoundButton(
                            icon: c.video
                                ? Icons.videocam_rounded
                                : Icons.call_rounded,
                            color: const Color(0xFF2E7D32),
                            label: hindi ? 'उठाएँ' : 'Accept',
                            onTap: busy ? null : onAccept,
                          ),
                        ],
                      ),
                      const SizedBox(height: 56),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.icon,
    required this.color,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: label,
    excludeSemantics: true,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: onTap == null ? color.withValues(alpha: 0.5) : color,
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: SizedBox.square(
              dimension: 72,
              child: Icon(icon, color: Colors.white, size: 32),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 14)),
      ],
    ),
  );
}
