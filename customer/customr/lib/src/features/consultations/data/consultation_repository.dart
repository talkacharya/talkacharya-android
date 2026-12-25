import 'dart:async';

import 'consultation_api.dart';
import 'room_snapshots.dart';
import 'models/consultation.dart';
import 'models/conversation.dart';
import 'models/queue_entry.dart';

/// Consultation lifecycle (request / detail / list / cancel / end / review).
/// The live chat stream is owned by `talkacharya_chat`'s `ChatController` via
/// `DioChatTransport` — not this repo.
class ConsultationRepository {
  ConsultationRepository(this._api, [this._snapshots]);

  final ConsultationApi _api;

  /// Where each room's last known state is kept between launches. Null in
  /// tests: rooms then open from the network only.
  final RoomSnapshots? _snapshots;
  final _conversationCache = <String, Conversation>{};
  final _detailCache = <String, Consultation>{};

  void _cacheConversation(Conversation c) {
    _conversationCache[c.id] = c;
    if (c.lastConsultationId != null) {
      _conversationCache[c.lastConsultationId!] = c;
    }
    if (c.pendingConsultationId != null) {
      _conversationCache[c.pendingConsultationId!] = c;
    }
  }

  void _cacheConsultation(Consultation c) {
    _detailCache[c.id] = c;
  }

  Future<Consultation> request({
    Map<String, dynamic>? expectedIntro,
    required String astrologerId,
    required String channel,
    String? birthProfileId,
    String? matchId,
    String question = '',
  }) async {
    final c = await _api.request(
      expectedIntro: expectedIntro,
      astrologerId: astrologerId,
      channel: channel,
      birthProfileId: birthProfileId,
      matchId: matchId,
      question: question,
    );
    _cacheConsultation(c);
    return c;
  }

  Future<Conversation> setPreferences(
    String threadId, {
    bool? muted,
    bool? archived,
    bool? blocked,
  }) async {
    final updated = await _api.setPreferences(
      threadId,
      muted: muted,
      archived: archived,
      blocked: blocked,
    );
    _cacheConversation(updated);
    return updated;
  }

  /// Another session inside an existing thread, straight from the room.
  Future<Consultation> consultAgain(
    String threadId, {
    String channel = 'chat',
  }) async {
    final c = await _api.consultAgain(threadId, channel: channel);
    _cacheConsultation(c);
    return c;
  }

  /// Share a birth profile or a match with the astrologer mid-session.
  Future<Consultation> share(
    String id, {
    String? birthProfileId,
    String? matchId,
  }) async {
    final c = await _api.share(
      id,
      birthProfileId: birthProfileId,
      matchId: matchId,
    );
    _cacheConsultation(c);
    return c;
  }

  /// What the room looked like last time — this launch's copy if there is
  /// one, else the phone's — or nulls. Never touches the network.
  Future<({Conversation? conversation, Consultation? consultation})> snapshot(
    String id,
  ) async {
    var conversation = _conversationCache[id];
    if (conversation == null) {
      final json = await _snapshots?.conversation(id);
      if (json != null) conversation = Conversation.fromMap(json);
    }
    final sessionId = conversation == null
        ? null
        : conversation.window.consultationId ??
              conversation.pendingConsultationId ??
              conversation.lastConsultationId;
    Consultation? consultation;
    if (sessionId != null) {
      consultation = _detailCache[sessionId];
      if (consultation == null) {
        final json = await _snapshots?.consultation(sessionId);
        if (json != null) consultation = Consultation.fromMap(json);
      }
    }
    return (conversation: conversation, consultation: consultation);
  }

  /// The thread from the server (and remembered for next time).
  Future<Conversation> freshConversation(String id) async {
    final json = await _api.conversationJson(id);
    final fresh = Conversation.fromMap(json);
    _cacheConversation(fresh);
    unawaited(
      _snapshots?.putConversation({
        id,
        fresh.id,
        ?fresh.lastConsultationId,
        ?fresh.pendingConsultationId,
      }, json),
    );
    return fresh;
  }

  /// The session from the server (and remembered for next time).
  Future<Consultation> freshDetail(String id) async {
    final json = await _api.detailJson(id);
    final fresh = Consultation.fromMap(json);
    _cacheConsultation(fresh);
    unawaited(_snapshots?.putConsultation(fresh.id, json));
    return fresh;
  }

  /// Forget every room kept on this phone (sign-out).
  Future<void> clearSnapshots() async => _snapshots?.clear();

  Future<Consultation> detail(String id) async {
    final cached = _detailCache[id];
    if (cached != null) {
      unawaited(
        _api
            .detail(id)
            .then((fresh) {
              _cacheConsultation(fresh);
            })
            .catchError((_) {}),
      );
      return cached;
    }
    final fresh = await _api.detail(id);
    _cacheConsultation(fresh);
    return fresh;
  }

  Future<List<Consultation>> list({String? status}) =>
      _api.list(status: status);

  /// The chats list — one thread per astrologer, not one per consultation.
  Future<List<Conversation>> conversations() async {
    final list = await _api.conversations();
    for (final c in list) {
      _cacheConversation(c);
    }
    return list;
  }

  Future<Conversation> conversation(String id) async {
    final cached = _conversationCache[id];
    if (cached != null) {
      unawaited(
        _api
            .conversation(id)
            .then((fresh) {
              _cacheConversation(fresh);
            })
            .catchError((_) {}),
      );
      return cached;
    }
    final fresh = await _api.conversation(id);
    _cacheConversation(fresh);
    return fresh;
  }

  Future<List<int>> transcript(String threadId, {String? consultationId}) =>
      _api.transcript(threadId, consultationId: consultationId);

  Future<Consultation> upgradeChannel(String id, String channel) async {
    final c = await _api.upgradeChannel(id, channel);
    _cacheConsultation(c);
    return c;
  }

  Future<Consultation> cancel(String id) async {
    final c = await _api.cancel(id);
    _cacheConsultation(c);
    return c;
  }

  Future<Consultation> end(String id) async {
    final c = await _api.end(id);
    _cacheConsultation(c);
    return c;
  }

  Future<void> review(String id, {required int rating, String text = ''}) =>
      _api.review(id, rating: rating, text: text);

  Future<QueueEntry> joinQueue({
    required String astrologerId,
    required String channel,
  }) async {
    final entry = await _api.joinQueue(
      astrologerId: astrologerId,
      channel: channel,
    );
    waitlistChanges.value++;
    return entry;
  }

  Future<List<QueueEntry>> myQueue() => _api.myQueue();

  Future<int> welcomeOfferMinutes() => _api.welcomeOfferMinutes();

  Future<void> leaveQueue(String id) => _api.leaveQueue(id);
}
