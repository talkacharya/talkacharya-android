import 'package:talkacharya_call/talkacharya_call.dart' show BookingCall;

/// Typed view of the Centrifugo frames the customer shell reacts to on the
/// personal `user:{id}` channel. See backend/docs/realtime.md.
///
/// Raw frame shape: `{ "v": 1, "type": "...", "ts": "<iso>", "data": {...} }`.
sealed class RealtimeEvent {
  const RealtimeEvent();

  /// Parse a decoded frame. Returns `null` for frame types the shell ignores.
  static RealtimeEvent? fromFrame(Map<String, dynamic> frame) {
    final type = frame['type'] as String? ?? '';
    final data = (frame['data'] as Map?)?.cast<String, dynamic>() ?? const {};
    switch (type) {
      case 'wallet.updated':
        return WalletUpdated(
          currency: data['currency'] as String? ?? 'INR',
          availableBalance: '${data['available_balance'] ?? ''}',
        );
      case 'billing.low_balance':
        return LowBalance(
          runwaySeconds: (data['runway_seconds'] as num?)?.toInt() ?? 0,
          rechargeDeeplink: data['recharge_deeplink'] as String?,
        );
      case 'queue.offer':
        return QueueOffer(
          astrologerId: _nested(data, 'astrologer', 'id'),
          astrologerName: _nested(data, 'astrologer', 'display_name'),
          offerExpiresAt: data['offer_expires_at'] as String?,
          channel: data['channel'] as String?,
        );
      case 'queue.removed':
        return QueueRemoved(
          astrologerName: _nested(data, 'astrologer', 'display_name'),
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
          senderRole: data['sender_role'] as String? ?? '',
          seq: (data['seq'] as num?)?.toInt() ?? 0,
        );
      case 'consultation.requested':
      case 'consultation.accepted':
      case 'consultation.started':
      case 'consultation.ended':
      // A request that ends without a call: the app has to stop ringing back
      // even with the room closed (minimized while waiting).
      case 'consultation.rejected':
      case 'consultation.expired':
      case 'consultation.cancelled':
      case 'consultation.no_show':
        return ConsultationEvent(
          kind: type.split('.').last,
          consultationId:
              _nested(data, 'consultation', 'id') ??
              data['consultation']?.toString(),
        );
      case 'system.reconnect_hint':
        return const ReconnectHint();
      case 'store.order.updated':
        return StoreOrderUpdated(
          orderId: data['order_id']?.toString() ?? '',
          status: data['status']?.toString() ?? '',
        );
      case 'store.consult.verdict':
        return StoreConsultVerdict(
          consultId: data['consult']?.toString() ?? '',
          consultationId: data['consultation']?.toString() ?? '',
          verdict: data['verdict']?.toString() ?? '',
          recommendationId: data['recommendation']?.toString(),
        );
      case 'assistant.message':
        return AssistantFrame(data);
      default:
        // Anything else on `user:` (notifications, activity) → just nudge the inbox.
        return const InboxPing();
    }
  }

  static String? _nested(Map<String, dynamic> data, String key, String inner) {
    final obj = data[key];
    if (obj is Map) return obj[inner]?.toString();
    return data['${key}_$inner']?.toString();
  }
}

class WalletUpdated extends RealtimeEvent {
  const WalletUpdated({required this.currency, required this.availableBalance});
  final String currency;
  final String availableBalance;
}

class LowBalance extends RealtimeEvent {
  const LowBalance({required this.runwaySeconds, this.rechargeDeeplink});
  final int runwaySeconds;
  final String? rechargeDeeplink;
}

class QueueOffer extends RealtimeEvent {
  const QueueOffer({
    this.astrologerId,
    this.astrologerName,
    this.offerExpiresAt,
    this.channel,
  });
  final String? astrologerId;
  final String? astrologerName;
  final String? offerExpiresAt;

  /// chat | voice | video — what they queued for.
  final String? channel;
}

/// The astrologer took this customer off their waitlist.
class QueueRemoved extends RealtimeEvent {
  const QueueRemoved({this.astrologerName});
  final String? astrologerName;
}

class ConsultationEvent extends RealtimeEvent {
  const ConsultationEvent({required this.kind, this.consultationId});

  /// requested | accepted | started | ended | rejected | expired | cancelled | no_show
  final String kind;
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
    required this.senderRole,
    this.seq = 0,
  });
  final String consultationId;
  final String preview;
  final String senderRole;

  /// The message's number in its thread — what "delivered" is reported up to.
  final int seq;
}

class InboxPing extends RealtimeEvent {
  const InboxPing();
}

/// A message in an assistant chat (the free, text-only line to an
/// astrologer). [data] is `{thread, message}`; the room parses it.
class AssistantFrame extends RealtimeEvent {
  const AssistantFrame(this.data);
  final Map<String, dynamic> data;
}

/// A store order changed (paid, shipped, delivered, refunded …) — refetch it.
class StoreOrderUpdated extends RealtimeEvent {
  const StoreOrderUpdated({required this.orderId, required this.status});
  final String orderId;
  final String status;
}

/// An astrologer gave (or revised) their verdict on a product consult.
class StoreConsultVerdict extends RealtimeEvent {
  const StoreConsultVerdict({
    required this.consultId,
    required this.consultationId,
    required this.verdict,
    this.recommendationId,
  });
  final String consultId;
  final String consultationId;
  final String verdict;
  final String? recommendationId;
}

class ReconnectHint extends RealtimeEvent {
  const ReconnectHint();
}
