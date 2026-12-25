import 'dart:async';
import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../models/chat_enums.dart';
import '../models/chat_message.dart';
import '../models/chat_pin.dart';
import '../models/chat_presence.dart';
import '../ports/chat_media.dart';
import '../ports/chat_outbox.dart';
import '../ports/chat_store.dart';
import '../ports/voice_note.dart';
import '../ports/chat_ports.dart';
import '../ports/stt_engine.dart';
import '../ports/tts_engine.dart';

part 'chat_session_state.dart';

/// The chat engine for one *thread* — the permanent conversation with an
/// astrologer, which outlives the consultations inside it. Realtime-primary:
/// the `conv:` socket
/// drives updates; a slow poll runs only while the socket is down; REST is the
/// authoritative backfill on reconnect. Optimistic sends reconcile by
/// `clientMessageId`. Shared verbatim between the customer and astrologer apps.
class ChatController extends Cubit<ChatSessionState> {
  ChatController({
    required this.threadId,
    required ChatTransport transport,
    required ChatRealtime realtime,
    required ChatIdentity identity,
    PickImages? pickImages,
    ChatOutbox? outbox,
    ChatStore? store,
    TtsEngine? tts,
    SttEngine? stt,
    ChatSounds sounds = const NoopChatSounds(),
    VoiceRecorder? recorder,
    VoicePlayer? voicePlayer,
    ChatMediaStore? media,
  }) : _recorder = recorder,
       _media = media,
       _voicePlayer = voicePlayer,
       _t = transport,
       _sounds = sounds,
       _rt = realtime,
       _id = identity,
       _pickImages = pickImages,
       _outbox = outbox ?? const NoopChatOutbox(),
       _store = store ?? const NoopChatStore(),
       tts = tts ?? DeviceTtsEngine(),
       stt = stt ?? DeviceSttEngine(),
       super(const ChatSessionState());

  /// The conversation's id. A consultation id also resolves server-side, but
  /// the realtime channels are keyed on the thread, so passing one here would
  /// subscribe to a channel nothing publishes to.
  final String threadId;
  final ChatTransport _t;

  /// Null where the app has not wired recording up; the composer then simply
  /// does not offer it, rather than offering a button that fails.
  final VoiceRecorder? _recorder;
  final VoicePlayer? _voicePlayer;

  VoicePlayer? get voicePlayer => _voicePlayer;

  /// Where photos and voice notes are kept on the device. Null where the app
  /// has not wired one: the bubbles then load from the server every time.
  final ChatMediaStore? _media;
  ChatMediaStore? get media => _media;

  /// Keep the file just sent as this device's copy, so the sender never
  /// downloads their own photo back. Best-effort: failing only costs a fetch.
  Future<void> _keepSent(ChatAttachment uploaded, String path) async {
    try {
      await _media?.keep(uploaded, path);
    } catch (_) {}
  }

  bool get canRecordVoice => _recorder != null;

  DateTime? _recordingSince;
  final ChatRealtime _rt;
  final ChatIdentity _id;
  final PickImages? _pickImages;
  final ChatOutbox _outbox;
  final ChatStore _store;
  final ChatSounds _sounds;
  final TtsEngine tts;
  final SttEngine stt;

  String get _channel => 'conv:$threadId';
  String get _typingChannel => 'chattyping:$threadId';
  ChatIdentity get identity => _id;

  /// Whether the composer should show an image-attach button.
  bool get canAttachImages => _pickImages != null;

  /// What the room opens with, and what one scroll-up fetches. Both are page
  /// sizes the server honours directly.
  static const _kOpenPage = 60;
  static const _kOlderPage = 40;

  /// Catching up after the room was away: pages of this many, forward from the
  /// newest message the phone has, up to [_kCatchUpPages] of them.
  static const _kCatchUpPage = 100;
  static const _kCatchUpPages = 5;

  final _rng = Random();
  StreamSubscription<Map<String, dynamic>>? _frames;
  StreamSubscription<Map<String, dynamic>>? _typingFrames;
  StreamSubscription<ConnectionStatus>? _conn;
  StreamSubscription<PresenceEvent>? _presence;
  Timer? _poll;
  Timer? _typingStop;
  Timer? _otherTypingClear;
  Timer? _seenDebounce;
  bool _sentTyping = false;

  /// The newest of the other side's messages this phone has in the room.
  int _seenTarget = 0;

  /// What the server has already been told: read up to, delivered up to.
  int _readSent = 0;
  int _deliveredSent = 0;

  /// Whether the room is actually in front of the user. A room left open
  /// behind another app (or a minimized call) receives messages — that is
  /// "delivered" — but nobody is reading them.
  bool _foreground = true;

  // --- lifecycle ---------------------------------------------------------

  Future<void> start() async {
    emit(state.copyWith(loading: true, error: null));
    // Unsent messages carry no number until the server gives them one (older
    // builds stored a guessed one, which collided with real arrivals).
    final pending = [
      for (final m in await _loadOutbox()) m.seq > 0 ? m.copyWith(seq: 0) : m,
    ];

    // What the customer read last time, straight off the device. Older
    // messages never change, so this is the whole room for all but the tail —
    // and it is on screen before the request below has left the phone.
    final cached = await _cached(_kOpenPage);
    if (cached.isNotEmpty) {
      emit(
        state.copyWith(
          loading: false,
          messages: _sorted([...cached, ...pending]),
          // Assume there is more until the server says otherwise; a short
          // cached page usually means a trimmed cache, not a short thread.
          hasMoreOlder: true,
        ),
      );
    }
    try {
      final maxSeq = cached.fold<int>(0, (max, m) => m.seq > max ? m.seq : max);

      var history = <ChatMessage>[];
      // Whether what is on screen and what just came join up with no hole.
      var joined = true;
      if (maxSeq > 0) {
        // Delta sync: everything after the newest message on the phone — all of
        // it, a page at a time. One page used to be all it took, so a room more
        // than a page behind opened without its newest messages.
        final caught = await _fetchAfter(maxSeq, maxPages: _kCatchUpPages);
        history = caught.messages;
        if (!caught.complete) {
          // Too far behind to walk forward: open on the newest page instead.
          // The device's older copy stays on disk; scrolling up fills the gap
          // from the server, since the cache never answers across a hole.
          history = await _t.history(limit: _kOpenPage);
          joined = false;
        }
      } else {
        // First time on this device: fetch latest page
        history = await _t.history(limit: _kOpenPage);
      }

      unawaited(_remember(history));
      // The room went away while the history was loading (a call accepted
      // from the room swaps it out): nothing is left to show it in.
      if (isClosed) return;
      final merged = joined ? [...state.messages] : <ChatMessage>[];
      for (final m in history) {
        _mergeInto(merged, m);
      }
      for (final m in pending) {
        _mergeInto(merged, m);
      }
      emit(
        state.copyWith(
          loading: false,
          error: null,
          messages: _sorted(merged),
          // The server's newest page is short: this is the entire thread
          hasMoreOlder: !joined
              ? true
              : maxSeq > 0
              ? state.hasMoreOlder
              : (history.length >= _kOpenPage),
        ),
      );
    } catch (e) {
      // Offline with a cache is a readable room, not an error — the composer
      // and the connection banner already say the socket is down.
      if (cached.isNotEmpty) {
        emit(state.copyWith(loading: false));
      } else {
        emit(
          state.copyWith(
            loading: false,
            error: '$e',
            messages: _sorted(pending),
          ),
        );
      }
    }
    unawaited(loadPins());
    unawaited(_loadRemedies());
    for (final m in pending) {
      final path = _localPathOf(m);
      if (path.isNotEmpty) {
        unawaited(_dispatchImage(m.clientMessageId, path));
      } else if (m.body.isNotEmpty) {
        unawaited(_dispatch(m.clientMessageId, body: m.body));
      }
    }

    _frames = _rt.frames(_channel).listen(_onFrame, onError: (_) {});
    _typingFrames = _rt
        .frames(_typingChannel)
        .listen(_onTypingFrame, onError: (_) {});
    _conn = _rt.connection.listen(_onConnection);
    _presence = _rt
        .presenceEvents(_channel)
        .listen(_onPresenceEvent, onError: (_) {});
    emit(state.copyWith(connection: _rt.connectionNow));

    unawaited(_refreshPresence());
    if (state.autoTranslate) unawaited(_translatePending());
    _seenTarget = state.lastSeq;
    _flushSeen();
    _syncPoll();
  }

  // --- realtime --------------------------------------------------------

  void _onFrame(Map<String, dynamic> frame) {
    final type = frame['type'] as String? ?? '';
    final data = (frame['data'] as Map?)?.cast<String, dynamic>() ?? const {};
    switch (type) {
      case 'message.new':
        final m = ChatMessage.fromMap(data);
        final theirs =
            m.senderRole != _id.role && m.senderRole != ParticipantRole.system;
        if (theirs && !_has(m)) _sounds.incoming();
        _merge(m);
        // On this phone now: delivered at once, read if the room is in view.
        if (theirs) markSeen(m.seq);
      case 'message.pinned':
      case 'message.unpinned':
        unawaited(loadPins());
      case 'remedy.updated':
        _applyRemedies([data]);
      case 'message.receipt':
        _applyReceipt(data);
      case 'typing':
        _applyTyping(data);
      case 'presence.leave':
      case 'presence.join':
        unawaited(_refreshPresence());
    }
  }

  /// The ephemeral `chattyping:` channel: clients publish a raw
  /// `{user_id, role, is_typing}` map straight to it (no frame envelope).
  void _onTypingFrame(Map<String, dynamic> raw) {
    final data = raw.containsKey('data')
        ? (raw['data'] as Map?)?.cast<String, dynamic>() ?? const {}
        : raw;
    _applyTyping(data);
  }

  void _applyTyping(Map<String, dynamic> data) {
    final role = roleFromString(data['role'] as String?);
    final byId = data['user_id']?.toString();
    if (role == _id.role || byId == _id.userId) return;
    _setOtherTyping(data['is_typing'] == true);
  }

  void _onConnection(ConnectionStatus status) {
    final was = state.connection;
    emit(state.copyWith(connection: status));
    if (status == ConnectionStatus.online && was != ConnectionStatus.online) {
      unawaited(_backfill());
      unawaited(_loadRemedies());
      unawaited(_refreshPresence());
      _retryUnsent();
    }
    _syncPoll();
  }

  void _onPresenceEvent(PresenceEvent e) {
    if (e.userId == _id.userId) return;
    emit(
      state.copyWith(
        presence: state.presence.copyWith(
          otherOnline: e.joined,
          otherLastSeen: e.joined ? null : DateTime.now(),
        ),
      ),
    );
  }

  Future<void> _refreshPresence() async {
    try {
      final p = await _t.presence();
      emit(
        state.copyWith(
          presence: state.presence.copyWith(otherOnline: p.otherOnline),
        ),
      );
    } catch (_) {}
  }

  Future<void> _backfill() async {
    try {
      // Every message missed while the socket was down, not just the first page.
      final caught = await _fetchAfter(state.lastSeq, maxPages: 20);
      for (final m in caught.messages) {
        _merge(m);
      }
      if (caught.messages.isNotEmpty) _bumpSeen();
    } catch (_) {}
  }

  /// Messages after [afterSeq], oldest first, a page at a time until the server
  /// runs out — or [maxPages] pages, when [complete] says there is more.
  Future<({List<ChatMessage> messages, bool complete})> _fetchAfter(
    int afterSeq, {
    required int maxPages,
  }) async {
    final out = <ChatMessage>[];
    var from = afterSeq;
    for (var page = 0; page < maxPages; page++) {
      final batch = await _t.history(afterSeq: from, limit: _kCatchUpPage);
      out.addAll(batch);
      if (batch.length < _kCatchUpPage) return (messages: out, complete: true);
      final last = batch.fold<int>(from, (m, x) => x.seq > m ? x.seq : m);
      if (last <= from) return (messages: out, complete: true);
      from = last;
    }
    return (messages: out, complete: false);
  }

  // --- poll fallback (only while the socket is down) --------------------

  void _syncPoll() {
    final needPoll = state.connection != ConnectionStatus.online;
    if (needPoll && _poll == null) {
      _poll = Timer.periodic(const Duration(seconds: 15), (_) => _backfill());
    } else if (!needPoll) {
      _poll?.cancel();
      _poll = null;
    }
  }

  // --- sending --------------------------------------------------------

  Future<void> sendText(String text) async {
    final body = text.trim();
    if (body.isEmpty) return;
    final cmid = _clientId();
    final quoted = state.replyingTo;
    _merge(
      ChatMessage(
        id: cmid,
        clientMessageId: cmid,
        seq: 0, // the server numbers it; 0 until then
        senderRole: _id.role,
        body: body,
        sourceLanguage: _id.language.split('-').first,
        // Shown on the optimistic bubble too, so the quote doesn't appear only
        // once the server answers.
        replyTo: quoted == null
            ? null
            : ChatReplyTo(
                seq: quoted.seq,
                senderRole: quoted.senderRole,
                type: quoted.type,
                body: quoted.body,
              ),
        createdAt: DateTime.now(),
        sendStatus: SendStatus.sending,
      ),
    );
    if (quoted != null) emit(state.copyWith(replyingTo: null));
    _persistOutbox();
    _stopTypingNow();
    await _dispatch(cmid, body: body, replyToSeq: quoted?.seq);
  }

  // --- replies + pins -------------------------------------------------

  /// Quote [message] in the composer. Null clears it.
  void replyTo(ChatMessage? message) =>
      emit(state.copyWith(replyingTo: message));

  Future<void> loadPins() async {
    try {
      // Fetch first, *then* read state: `state.copyWith(pins: await …)` would
      // capture the receiver before suspending and emit a snapshot from before
      // the request, throwing away anything sent while it was in flight.
      final pins = await _t.pins();
      emit(state.copyWith(pins: pins));
    } catch (_) {
      // a pin list that won't load is not worth an error in the room
    }
  }

  // --- suggested remedies ----------------------------------------------
  //
  // A card is a message, and messages never change; what became of the remedy
  // does. The latest word on each is kept here and laid over every card that
  // shows up, including old ones read back from the device.

  final _remedies = <String, Map<String, dynamic>>{};

  Future<void> _loadRemedies() async {
    try {
      final rows = await _t.remedies();
      if (!isClosed) _applyRemedies(rows);
    } catch (_) {
      // the cards still show the remedy as it was suggested
    }
  }

  void _applyRemedies(List<Map<String, dynamic>> rows) {
    for (final row in rows) {
      final id = row['id']?.toString() ?? '';
      if (id.isNotEmpty) _remedies[id] = row;
    }
    if (!state.messages.any((m) => !identical(_current(m), m))) return;
    emit(
      state.copyWith(messages: [for (final m in state.messages) _current(m)]),
    );
  }

  /// [m] with its remedy as it stands now; anything else untouched.
  ChatMessage _current(ChatMessage m) {
    final now = m.isRemedyRef ? _remedies[m.remedy?.id] : null;
    if (now == null || identical(m.meta['remedy'], now)) return m;
    return m.copyWith(meta: {...m.meta, 'remedy': now});
  }

  Future<void> pin(ChatMessage message) async {
    if (message.seq <= 0) return;
    try {
      await _t.pin(message.seq);
      await loadPins();
    } catch (_) {}
  }

  Future<void> unpin(int seq) async {
    try {
      await _t.unpin(seq);
      await loadPins();
    } catch (_) {}
  }

  Future<void> retry(ChatMessage failed) async {
    final localPath = failed.attachments
        .map((a) => a.localPath)
        .firstWhere((p) => p.isNotEmpty, orElse: () => '');
    if (localPath.isNotEmpty) {
      _patch(
        failed.dedupeKey,
        (m) => m.copyWith(sendStatus: SendStatus.sending),
      );
      await _dispatchImage(failed.clientMessageId, localPath);
      return;
    }
    if (failed.body.isEmpty) return;
    _patch(failed.dedupeKey, (m) => m.copyWith(sendStatus: SendStatus.sending));
    await _dispatch(failed.clientMessageId, body: failed.body);
  }

  Future<void> _dispatch(
    String cmid, {
    required String body,
    int? replyToSeq,
  }) async {
    try {
      final server = await _t.send(
        body: body,
        clientMessageId: cmid,
        replyToSeq: replyToSeq,
      );
      _merge(
        server.copyWith(clientMessageId: cmid, sendStatus: SendStatus.sent),
      );
      _sounds.sent();
    } catch (_) {
      _patch('c:$cmid', (m) => m.copyWith(sendStatus: SendStatus.failed));
    }
    _persistOutbox();
  }

  // --- image attachments ---------------------------------------------

  /// Begin a voice note. False when the microphone was refused, so the
  /// composer can say why rather than looking broken.
  Future<bool> startVoiceNote() async {
    final recorder = _recorder;
    if (recorder == null || state.recording) return false;
    final ok = await recorder.start();
    if (!ok) return false;
    _recordingSince = DateTime.now();
    _safeEmit(state.copyWith(recording: true));
    return true;
  }

  /// Stop and send. A recording too short to be speech is thrown away rather
  /// than sent — that is a slipped finger, not a message.
  Future<void> sendVoiceNote({
    Duration minimum = const Duration(seconds: 1),
  }) async {
    final recorder = _recorder;
    if (recorder == null || !state.recording) return;
    final since = _recordingSince;
    _recordingSince = null;
    _safeEmit(state.copyWith(recording: false));

    final path = await recorder.stop();
    if (path == null || path.isEmpty) return;
    final held = since == null
        ? Duration.zero
        : DateTime.now().difference(since);
    if (held < minimum) return;

    final cmid = _clientId();
    _merge(
      ChatMessage(
        id: cmid,
        clientMessageId: cmid,
        seq: 0, // the server numbers it; 0 until then
        senderRole: _id.role,
        type: 'audio',
        createdAt: DateTime.now(),
        sendStatus: SendStatus.sending,
        attachments: [
          ChatAttachment(
            id: '',
            kind: 'audio',
            localPath: path,
            durationSeconds: held.inSeconds,
          ),
        ],
      ),
    );
    unawaited(_dispatchVoice(cmid, path, held.inSeconds));
    _persistOutbox();
  }

  /// Throw the recording away.
  Future<void> cancelVoiceNote() async {
    final recorder = _recorder;
    if (recorder == null) return;
    _recordingSince = null;
    _safeEmit(state.copyWith(recording: false));
    await recorder.cancel();
  }

  Future<void> _dispatchVoice(String cmid, String path, int seconds) async {
    try {
      final uploaded = await _t.uploadAttachment(
        path,
        durationSeconds: seconds,
      );
      await _keepSent(uploaded, path);
      final server = await _t.send(
        attachmentIds: [uploaded.id],
        clientMessageId: cmid,
      );
      _merge(
        server.copyWith(clientMessageId: cmid, sendStatus: SendStatus.sent),
      );
    } catch (_) {
      _patch('c:$cmid', (m) => m.copyWith(sendStatus: SendStatus.failed));
    }
    _persistOutbox();
  }

  Future<void> attachImages(PickSource source) async {
    final pick = _pickImages;
    if (pick == null) return;
    List<String> paths;
    try {
      paths = await pick(source);
    } catch (_) {
      return;
    }
    for (final path in paths) {
      if (path.isEmpty) continue;
      final cmid = _clientId();
      _merge(
        ChatMessage(
          id: cmid,
          clientMessageId: cmid,
          seq: 0, // the server numbers it; 0 until then
          senderRole: _id.role,
          type: 'image',
          createdAt: DateTime.now(),
          sendStatus: SendStatus.sending,
          attachments: [ChatAttachment(id: '', kind: 'image', localPath: path)],
        ),
      );
      unawaited(_dispatchImage(cmid, path));
    }
    _persistOutbox();
  }

  Future<void> _dispatchImage(String cmid, String path) async {
    try {
      final uploaded = await _t.uploadAttachment(path);
      await _keepSent(uploaded, path);
      final server = await _t.send(
        attachmentIds: [uploaded.id],
        clientMessageId: cmid,
      );
      _merge(
        server.copyWith(clientMessageId: cmid, sendStatus: SendStatus.sent),
      );
    } catch (_) {
      _patch('c:$cmid', (m) => m.copyWith(sendStatus: SendStatus.failed));
    }
    _persistOutbox();
  }

  Future<void> reportMessage(int seq, String reason) async {
    try {
      await _t.reportMessage(seq, reason);
    } catch (_) {}
  }

  void _retryUnsent() {
    for (final m in state.messages) {
      if (m.sendStatus != SendStatus.failed &&
          m.sendStatus != SendStatus.sending) {
        continue;
      }
      final localPath = m.attachments
          .map((a) => a.localPath)
          .firstWhere((p) => p.isNotEmpty, orElse: () => '');
      if (localPath.isNotEmpty) {
        unawaited(_dispatchImage(m.clientMessageId, localPath));
      } else if (m.body.isNotEmpty) {
        unawaited(_dispatch(m.clientMessageId, body: m.body));
      }
    }
  }

  // --- older-message pagination --------------------------------------

  void _safeEmit(ChatSessionState next) {
    if (!isClosed) emit(next);
  }

  /// Find something said earlier. Empty query clears the results.
  Future<void> searchMessages(String query) async {
    final q = query.trim();
    if (q.length < 2) {
      _safeEmit(state.copyWith(searchQuery: q, searchResults: const []));
      return;
    }
    _safeEmit(state.copyWith(searchQuery: q, searching: true));
    try {
      final hits = await _t.search(q);
      // Guard against a stale response overwriting a newer query: people type
      // faster than a round trip.
      if (state.searchQuery != q) return;
      _safeEmit(state.copyWith(searchResults: hits, searching: false));
    } catch (_) {
      if (state.searchQuery == q) {
        _safeEmit(state.copyWith(searching: false, searchResults: const []));
      }
    }
  }

  /// Ask the transcript to scroll to [seq] — picked from a search result.
  void jumpTo(int seq) => _safeEmit(state.copyWith(jumpToSeq: seq));

  void jumpHandled() => _safeEmit(state.copyWith(clearJump: true));

  void clearSearch() => _safeEmit(
    state.copyWith(searchQuery: '', searchResults: const [], searching: false),
  );

  Future<void> loadOlder() async {
    if (state.loadingOlder || !state.hasMoreOlder) return;
    final oldest = state.firstSeq;
    if (oldest <= 1) {
      emit(state.copyWith(hasMoreOlder: false));
      return;
    }
    emit(state.copyWith(loadingOlder: true));

    // The cache answers only when it can do so without a hole — see
    // [ChatStore.before]. An empty page from it is the top of the thread.
    final local = await _cachedBefore(oldest, _kOlderPage);
    if (local != null) {
      for (final m in local) {
        _merge(m);
      }
      emit(
        state.copyWith(
          loadingOlder: false,
          hasMoreOlder: local.length >= _kOlderPage,
        ),
      );
      return;
    }
    try {
      final page = await _t.history(beforeSeq: oldest, limit: _kOlderPage);
      for (final m in page) {
        _merge(m);
      }
      emit(
        state.copyWith(
          loadingOlder: false,
          hasMoreOlder: page.length >= _kOlderPage,
        ),
      );
    } catch (_) {
      emit(state.copyWith(loadingOlder: false));
    }
  }

  // --- typing --------------------------------------------------------

  void onComposerChanged(String value) {
    if (!_sentTyping && value.isNotEmpty) {
      _sentTyping = true;
      _emitTyping(true);
    }
    _typingStop?.cancel();
    _typingStop = Timer(const Duration(seconds: 3), _stopTypingNow);
  }

  void _stopTypingNow() {
    _typingStop?.cancel();
    if (_sentTyping) {
      _sentTyping = false;
      _emitTyping(false);
    }
  }

  void _emitTyping(bool isTyping) {
    // Prefer a direct publish to the ephemeral channel; fall back to the HTTP
    // relay when the socket is down.
    if (state.connection == ConnectionStatus.online) {
      unawaited(
        _rt.publish(_typingChannel, {
          'user_id': _id.userId,
          'role': _id.role.name,
          'is_typing': isTyping,
        }),
      );
    } else {
      unawaited(_t.sendTyping(isTyping));
    }
  }

  void _setOtherTyping(bool typing) {
    _otherTypingClear?.cancel();
    emit(state.copyWith(otherTyping: typing));
    if (typing) {
      _otherTypingClear = Timer(
        const Duration(seconds: 6),
        () => emit(state.copyWith(otherTyping: false)),
      );
    }
  }

  // --- receipts ------------------------------------------------------
  //
  // "Delivered" is this phone having the message; "read" is the room being in
  // front of the user while it is there. Both go up to a sequence number, and
  // each is sent once per advance.

  /// The other side's message [seq] is here (it arrived, or its bubble was
  /// laid out). Read if the room is in view, delivered otherwise.
  void markSeen(int seq) {
    if (seq > _seenTarget) _seenTarget = seq;
    _scheduleReceipts();
  }

  /// The app came to the front or went behind something. Coming back reads
  /// whatever arrived meanwhile.
  void setForeground(bool foreground) {
    if (_foreground == foreground) return;
    _foreground = foreground;
    if (foreground) _scheduleReceipts();
  }

  void _bumpSeen() => markSeen(state.lastSeq);

  void _scheduleReceipts() {
    _seenDebounce?.cancel();
    _seenDebounce = Timer(const Duration(milliseconds: 300), _flushSeen);
  }

  bool _hasTheirsAbove(int from, int upTo) => state.messages.any(
    (m) =>
        m.senderRole != _id.role &&
        !m.isSystem &&
        m.seq > from &&
        m.seq <= upTo,
  );

  void _flushSeen() {
    if (isClosed) return;
    final target = _seenTarget;
    if (target <= 0) return;
    if (_foreground) {
      if (target <= _readSent || !_hasTheirsAbove(_readSent, target)) return;
      final readBefore = _readSent;
      final deliveredBefore = _deliveredSent;
      _readSent = target;
      // Read implies delivered.
      if (target > _deliveredSent) _deliveredSent = target;
      _t.markRead(target).catchError((_) {
        // Not told: let the next look try again.
        if (_readSent == target) {
          _readSent = readBefore;
          _deliveredSent = deliveredBefore;
        }
      });
    } else {
      if (target <= _deliveredSent ||
          !_hasTheirsAbove(_deliveredSent, target)) {
        return;
      }
      final before = _deliveredSent;
      _deliveredSent = target;
      _t.markDelivered(target).catchError((_) {
        if (_deliveredSent == target) _deliveredSent = before;
      });
    }
  }

  void _applyReceipt(Map<String, dynamic> data) {
    final by = roleFromString(data['by'] as String?);
    if (by == _id.role) return; // it's the other side acknowledging my messages
    final upTo = (data['up_to_seq'] as num?)?.toInt() ?? (1 << 30);
    final read = data['state'] == 'read';
    emit(
      state.copyWith(
        messages: [
          for (final m in state.messages)
            (m.senderRole == _id.role && m.seq > 0 && m.seq <= upTo)
                ? m.copyWith(
                    deliveredAt: m.deliveredAt ?? DateTime.now(),
                    readAt: read ? (m.readAt ?? DateTime.now()) : m.readAt,
                  )
                : m,
        ],
      ),
    );
  }

  // --- translation --------------------------------------------------

  Future<void> setAutoTranslate(bool on) async {
    emit(state.copyWith(autoTranslate: on));
    if (on) await _translatePending();
  }

  Future<void> translateOne(int seq) async {
    final m = state.messages.firstWhere(
      (x) => x.seq == seq,
      orElse: () => const ChatMessage(id: ''),
    );
    if (m.id.isEmpty || m.hasTranslationFor(_id.language)) return;
    await _fetchTranslation(m);
  }

  Future<void> _translatePending() async {
    final lang = _id.language.split('-').first;
    final todo = state.messages.where(
      (m) =>
          m.senderRole != _id.role &&
          !m.isSystem &&
          m.body.isNotEmpty &&
          m.sourceLanguage.isNotEmpty &&
          m.sourceLanguage != lang &&
          !m.hasTranslationFor(lang),
    );
    for (final m in todo.take(20)) {
      await _fetchTranslation(m);
    }
  }

  Future<void> _fetchTranslation(ChatMessage m) async {
    try {
      final text = await _t.translate(m.seq, _id.language);
      if (text == null) return;
      _patch(m.dedupeKey, (x) {
        final lang = _id.language.split('-').first;
        return x.copyWith(translations: {...x.translations, lang: text});
      });
    } catch (_) {}
  }

  // --- TTS / dictation ---------------------------------------------

  Future<void> speak(ChatMessage m) => tts.speak(
    m.bodyFor(_id.language, preferTranslation: state.autoTranslate),
    language: _id.language,
  );

  Future<void> stopSpeaking() => tts.stop();

  Future<void> beginDictation(void Function(String) onText) async {
    if (!_id.canDictate) return;
    await stt.start(
      language: _id.language,
      onResult: (transcript, _) => onText(transcript),
    );
  }

  Future<void> endDictation() => stt.stop();

  // --- message list helpers -------------------------------------------

  bool _has(ChatMessage m) => state.messages.any(
    (x) =>
        (m.id.isNotEmpty && x.id == m.id) ||
        (m.clientMessageId.isNotEmpty &&
            x.clientMessageId == m.clientMessageId),
  );

  /// [_merge] against a caller's list, so a batch can be reconciled before any
  /// of it is emitted. Returns the merged message.
  ChatMessage _mergeInto(List<ChatMessage> list, ChatMessage message) {
    final incoming = _current(message);
    int i = -1;
    if (incoming.clientMessageId.isNotEmpty) {
      i = list.indexWhere((x) => x.clientMessageId == incoming.clientMessageId);
    }
    if (i < 0 && incoming.id.isNotEmpty) {
      i = list.indexWhere((x) => x.id == incoming.id);
    }
    if (i >= 0) {
      final prev = list[i];
      return list[i] = incoming.copyWith(
        sendStatus: incoming.sendStatus == SendStatus.sending
            ? prev.sendStatus
            : SendStatus.sent,
        // keep any translation we already fetched
        translations: {...prev.translations, ...incoming.translations},
        deliveredAt: incoming.deliveredAt ?? prev.deliveredAt,
        readAt: incoming.readAt ?? prev.readAt,
      );
    }
    list.add(incoming);
    return incoming;
  }

  void _merge(ChatMessage incoming) {
    final list = [...state.messages];
    final merged = _mergeInto(list, incoming);
    // Realtime arrivals and send confirmations land here too, so this is where
    // the cache stays current between one room visit and the next.
    unawaited(_remember([merged]));
    emit(state.copyWith(messages: _sorted(list)));
    if (state.autoTranslate && incoming.senderRole != _id.role) {
      unawaited(_fetchTranslation(incoming));
    }
  }

  void _patch(String dedupeKey, ChatMessage Function(ChatMessage) f) {
    emit(
      state.copyWith(
        messages: [
          for (final m in state.messages) m.dedupeKey == dedupeKey ? f(m) : m,
        ],
      ),
    );
  }

  /// Confirmed messages in the server's order; unsent ones after them, in the
  /// order they were written — the way a messenger shows a message still on
  /// its way.
  List<ChatMessage> _sorted(List<ChatMessage> l) {
    final copy = [...l]
      ..sort((a, b) {
        final ap = a.seq <= 0, bp = b.seq <= 0;
        if (ap != bp) return ap ? 1 : -1;
        if (!ap) return a.seq.compareTo(b.seq);
        final at = a.createdAt ?? DateTime(2000);
        final bt = b.createdAt ?? DateTime(2000);
        return at.compareTo(bt);
      });
    return copy;
  }

  String _clientId() =>
      '${DateTime.now().microsecondsSinceEpoch}-${_rng.nextInt(1 << 32)}';

  // --- outbox (survives a full app-kill mid-send) --------------------

  String _localPathOf(ChatMessage m) => m.attachments
      .map((a) => a.localPath)
      .firstWhere((p) => p.isNotEmpty, orElse: () => '');

  Future<List<ChatMessage>> _loadOutbox() async {
    try {
      return await _outbox.load(threadId);
    } catch (_) {
      return const [];
    }
  }

  // --- local history cache -------------------------------------------

  /// Only what the server has confirmed. An optimistic or failed send is the
  /// outbox's business; caching one would bring a message that never arrived
  /// back as though it had.
  bool _isCacheable(ChatMessage m) =>
      m.seq > 0 && m.sendStatus == SendStatus.sent;

  Future<void> _remember(List<ChatMessage> messages) async {
    final keep = messages.where(_isCacheable).toList();
    if (keep.isEmpty) return;
    try {
      await _store.save(threadId, keep);
    } catch (_) {
      // A cache that cannot write is a slow room, not a broken one.
    }
  }

  Future<List<ChatMessage>> _cached(int limit) async {
    try {
      return await _store.newest(threadId, limit: limit);
    } catch (_) {
      return const [];
    }
  }

  Future<List<ChatMessage>?> _cachedBefore(int beforeSeq, int limit) async {
    try {
      return await _store.before(threadId, beforeSeq, limit: limit);
    } catch (_) {
      return null;
    }
  }

  void _persistOutbox() {
    final unsent = state.messages
        .where(
          (m) =>
              m.clientMessageId.isNotEmpty &&
              (m.sendStatus == SendStatus.sending ||
                  m.sendStatus == SendStatus.failed),
        )
        .toList();
    unawaited(_outbox.save(threadId, unsent));
  }

  @override
  Future<void> close() async {
    await _frames?.cancel();
    await _typingFrames?.cancel();
    await _conn?.cancel();
    await _presence?.cancel();
    _poll?.cancel();
    _typingStop?.cancel();
    _otherTypingClear?.cancel();
    _seenDebounce?.cancel();
    _stopTypingNow();
    tts.dispose();
    stt.dispose();
    return super.close();
  }
}
