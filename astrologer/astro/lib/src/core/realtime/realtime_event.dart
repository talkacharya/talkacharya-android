import 'package:talkacharya_call/talkacharya_call.dart' show BookingCall;

/// Typed view of the Centrifugo frames the astrologer app reacts to across
/// `user:`, `astro:`, `conv:` and `call:`. See backend/docs/realtime.md.
///
/// Raw frame shape: `{ "v": 1, "type": "...", "ts": <ms>, "data": {...} }`.
sealed class RealtimeEvent {
  const RealtimeEvent();

  /// Parse a decoded frame. Returns `null` for frame types we ignore.
  static RealtimeEvent? fromFrame(Map<String, dynamic> frame) {
    final type = frame['type'] as String? ?? '';
    final data = (frame['data'] as Map?)?.cast<String, dynamic>() ?? const {};
    switch (type) {
      case 'consultation.requested':
        return ConsultationRequested(
          consultationId:
              _nested(data, 'consultation', 'id') ??
              data['consultation']?.toString() ??
              '',
          channel: data['channel'] as String? ?? 'chat',
          question: data['question'] as String? ?? '',
          conversationId: data['conversation']?.toString() ?? '',
        );
      case 'call.ringing':
        return CallRinging(
          consultationId:
              _nested(data, 'consultation', 'id') ??
              data['consultation']?.toString() ??
              '',
          channel: data['channel'] as String? ?? 'voice',
          agoraChannel: data['agora_channel'] as String?,
        );
      case 'consultation.cancelled':
      case 'consultation.expired':
      case 'consultation.no_show':
        return RequestRemoved(
          consultationId:
              _nested(data, 'consultation', 'id') ??
              data['consultation']?.toString() ??
              '',
          reason: type.split('.').last,
        );
      case 'consultation.accepted':
      case 'consultation.started':
      case 'consultation.ended':
      case 'consultation.rejected':
        return ConsultationEvent(
          kind: type.split('.').last,
          consultationId:
              _nested(data, 'consultation', 'id') ??
              data['consultation']?.toString(),
        );
      case 'booking.call':
        return BookingCallEvent(BookingCall.fromMap(data));
      case 'booking.message':
        return BookingMessage(
          bookingId: data['booking']?.toString() ?? '',
          threadId: data['conversation']?.toString() ?? '',
          title: data['title']?.toString() ?? '',
          preview: data['preview']?.toString() ?? '',
          seq: (data['seq'] as num?)?.toInt() ?? 0,
        );
      case 'chat.new_message':
        return NewChatMessage(
          consultationId:
              _nested(data, 'consultation', 'id') ??
              data['consultation']?.toString() ??
              '',
          preview: data['preview'] as String? ?? '',
          seq: (data['seq'] as num?)?.toInt() ?? 0,
        );
      case 'billing.tick':
        return BillingTick(
          minutesBilled: (data['minutes_billed'] as num?)?.toInt() ?? 0,
          amountCharged: '${data['amount_charged'] ?? ''}',
          runwaySeconds: (data['runway_seconds'] as num?)?.toInt() ?? 0,
        );
      case 'billing.low_balance':
        return LowBalance(
          runwaySeconds: (data['runway_seconds'] as num?)?.toInt() ?? 0,
        );
      case 'gift.received':
        return GiftReceived(
          senderName: data['sender_name'] as String?,
          giftName: _nested(data, 'gift', 'name'),
          animationKey: data['animation_key'] as String?,
        );
      case 'queue.updated':
        return QueueUpdated(waiting: (data['waiting'] as num?)?.toInt() ?? 0);
      case 'onboarding.updated':
        return const OnboardingUpdated();
      case 'system.reconnect_hint':
        return const ReconnectHint();
      case 'assistant.message':
        return AssistantFrame(data);
      default:
        return const InboxPing();
    }
  }

  static String? _nested(Map<String, dynamic> data, String key, String inner) {
    final obj = data[key];
    if (obj is Map) return obj[inner]?.toString();
    return data['${key}_$inner']?.toString();
  }
}

/// The astrologer's waitlist changed: someone joined, left or was called in.
class QueueUpdated extends RealtimeEvent {
  const QueueUpdated({required this.waiting});
  final int waiting;
}

class ConsultationRequested extends RealtimeEvent {
  const ConsultationRequested({
    required this.consultationId,
    required this.channel,
    required this.question,
    this.conversationId = '',
  });
  final String consultationId;
  final String channel;
  final String question;

  /// The thread the request was made in. Empty from a server that predates
  /// sending it — then the request sheet shows, as it always did.
  final String conversationId;
}

class CallRinging extends RealtimeEvent {
  const CallRinging({
    required this.consultationId,
    required this.channel,
    this.agoraChannel,
  });
  final String consultationId;
  final String channel;
  final String? agoraChannel;
}

class RequestRemoved extends RealtimeEvent {
  const RequestRemoved({required this.consultationId, required this.reason});
  final String consultationId;
  final String reason; // cancelled | expired | no_show
}

class ConsultationEvent extends RealtimeEvent {
  const ConsultationEvent({required this.kind, this.consultationId});
  final String kind; // accepted | started | ended | rejected
  final String? consultationId;
}

/// A call about a booked pooja rang, was answered or ended.
class BookingCallEvent extends RealtimeEvent {
  const BookingCallEvent(this.call);
  final BookingCall call;
}

/// A message in the chat of a booked pooja.
class BookingMessage extends RealtimeEvent {
  const BookingMessage({
    required this.bookingId,
    required this.threadId,
    required this.title,
    required this.preview,
    this.seq = 0,
  });
  final String bookingId;
  final String threadId;

  /// The pooja.
  final String title;
  final String preview;
  final int seq;
}

class NewChatMessage extends RealtimeEvent {
  const NewChatMessage({
    required this.consultationId,
    required this.preview,
    this.seq = 0,
  });
  final String consultationId;
  final String preview;

  /// The message's number in its thread — what "delivered" is reported up to.
  final int seq;
}

class BillingTick extends RealtimeEvent {
  const BillingTick({
    required this.minutesBilled,
    required this.amountCharged,
    required this.runwaySeconds,
  });
  final int minutesBilled;
  final String amountCharged;
  final int runwaySeconds;
}

class LowBalance extends RealtimeEvent {
  const LowBalance({required this.runwaySeconds});
  final int runwaySeconds;
}

class GiftReceived extends RealtimeEvent {
  const GiftReceived({this.senderName, this.giftName, this.animationKey});
  final String? senderName;
  final String? giftName;
  final String? animationKey;
}

class InboxPing extends RealtimeEvent {
  const InboxPing();
}

/// A message in an assistant chat (the free, text-only line from a customer).
/// [data] is `{thread, message}`; the room parses it.
class AssistantFrame extends RealtimeEvent {
  const AssistantFrame(this.data);
  final Map<String, dynamic> data;
}

/// A reviewer did something to this astrologer's application: a document
/// verified or sent back, an interview set, a decision made.
class OnboardingUpdated extends RealtimeEvent {
  const OnboardingUpdated();
}

class ReconnectHint extends RealtimeEvent {
  const ReconnectHint();
}
