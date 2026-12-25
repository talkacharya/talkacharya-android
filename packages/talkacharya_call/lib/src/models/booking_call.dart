import '../ports/call_ports.dart';
import 'call_join.dart';
import 'call_state.dart';

/// A free call about a booked pooja, as the server describes it. The
/// astrologer places it; the customer answers or declines.
class BookingCall {
  const BookingCall({
    required this.id,
    required this.bookingId,
    required this.title,
    required this.video,
    required this.status,
    required this.isCustomer,
    required this.peerName,
  });

  factory BookingCall.fromMap(Map<String, dynamic> j) => BookingCall(
    id: '${j['id'] ?? ''}',
    bookingId: '${j['booking'] ?? ''}',
    title: '${j['title'] ?? ''}',
    video: j['channel'] == 'video',
    status: '${j['status'] ?? ''}',
    isCustomer: j['role'] == 'customer',
    peerName: '${(j['peer'] as Map?)?['name'] ?? ''}',
  );

  final String id;
  final String bookingId;

  /// The pooja.
  final String title;
  final bool video;

  /// ringing | accepted | active | ended | declined | missed | cancelled
  final String status;

  /// Whether this phone is the customer's.
  final bool isCustomer;
  final String peerName;

  bool get isRinging => status == 'ringing';
  bool get isAnswered => status == 'accepted' || status == 'active';
  bool get isOver => !isRinging && !isAnswered;

  /// The id a phone rings, and Android's call runs, under. Marked so it is
  /// never taken for a consultation's.
  String get ringId => ringIdOf(id);

  static const _mark = 'booking-';
  static String ringIdOf(String id) => '$_mark$id';

  /// The call a ring is for, or null when it is a consultation's.
  static String? idFromRing(String ringId) =>
      ringId.startsWith(_mark) ? ringId.substring(_mark.length) : null;
}

/// The app's authenticated request: throws on anything but success.
typedef BookingCallRequest =
    Future<Map<String, dynamic>> Function(
      String method,
      String path, [
      Map<String, dynamic>? data,
    ]);

class BookingCallApi {
  const BookingCallApi(this._send);
  final BookingCallRequest _send;

  /// Rings the customer of [bookingId]. The server refuses anyone but the
  /// astrologer who performs it.
  Future<BookingCall> start(String bookingId, {required bool video}) async =>
      BookingCall.fromMap(
        await _send('POST', '/bookings/$bookingId/call', {
          'channel': video ? 'video' : 'voice',
        }),
      );

  Future<BookingCall> get(String id) async =>
      BookingCall.fromMap(await _send('GET', '/booking-calls/$id'));

  /// Answers it, and says how to join.
  Future<CallJoin> accept(String id) async =>
      CallJoin.fromJson(await _send('POST', '/booking-calls/$id/accept'));

  Future<CallJoin> join(String id) async =>
      CallJoin.fromJson(await _send('POST', '/booking-calls/$id/join'));

  /// Hangs up — or declines, or gives up, while it still rings.
  Future<void> end(String id) => _send('POST', '/booking-calls/$id/end');

  Future<Map<String, dynamic>> state(String id, CallNetState state) =>
      _send('POST', '/booking-calls/$id/state', {'state': state.name});
}

/// [CallBackend] for a booking's call.
class BookingCallBackend implements CallBackend {
  BookingCallBackend(this._api, this.callId, {CallJoin? joined})
    : _joined = joined;

  final BookingCallApi _api;
  final String callId;

  /// What answering it returned: no second round trip to join.
  CallJoin? _joined;

  @override
  Future<CallJoin> join() async {
    final ready = _joined;
    _joined = null;
    return ready ?? await _api.join(callId);
  }

  @override
  Future<Map<String, dynamic>?> reportState(
    CallNetState state, {
    bool? relayed,
    int? quality,
    int? rttMs,
    int? lossPct,
  }) => _api.state(callId, state);

  @override
  Future<void> endConsultation() => _api.end(callId);
}
