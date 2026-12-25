import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:talkacharya_call/talkacharya_call.dart';
import 'package:talkacharya_sounds/talkacharya_sounds.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/notifications/local_notifications.dart';
import '../../../../core/realtime/realtime_client.dart';
import '../../../../core/realtime/realtime_event.dart';
import '../../../../core/sounds/app_sound_adapters.dart';
import '../../../consultations/data/call_adapters.dart';
import '../../../consultations/presentation/view/widgets/call_room.dart'
    show callStrings;

/// The app's side of a booking's calls: the shared Dio client.
BookingCallApi bookingCallApi() => BookingCallApi((method, path, [data]) async {
  try {
    final res = await getIt<Dio>().request<dynamic>(
      path,
      data: data,
      options: Options(method: method),
    );
    if ((res.statusCode ?? 0) >= 400) {
      throw DioException(
        requestOptions: res.requestOptions,
        response: res,
        type: DioExceptionType.badResponse,
      );
    }
    return (res.data as Map?)?.cast<String, dynamic>() ?? const {};
  } on DioException catch (e) {
    throw ApiException.fromDio(e);
  }
});

/// An astrologer calling about a booked pooja: answer or decline, then the call.
/// There is no way in this app to place one.
class BookingCallRoute extends StatelessWidget {
  const BookingCallRoute({
    required this.callId,
    this.answer = false,
    super.key,
  });

  final String callId;

  /// Answered already, from a headset or a watch.
  final bool answer;

  @override
  Widget build(BuildContext context) => BookingCallPage(
    callId: callId,
    answer: answer,
    onRinging: () {
      // This screen is ringing now: not the tray as well.
      getIt<LocalNotifications>().cancelIncomingCall();
      AppSounds.startRinging();
    },
    onSettled: () {
      AppSounds.stop();
      getIt<LocalNotifications>().cancelIncomingCall();
    },
    onOver: (call) => CallTelecom.declineIncoming(call.ringId),
    api: bookingCallApi(),
    hub: getIt<CallHub>(),
    changes: getIt<RealtimeClient>().events
        .where((e) => e is BookingCallEvent)
        .map((e) => (e as BookingCallEvent).call),
    strings: callStrings(context.l10n),
    engine: (backend, {required telecomId, required ringback}) =>
        CallController(
          backend: backend,
          signaling: RealtimeCallSignaling(getIt<RealtimeClient>()),
          engine: FlutterWebRtcEngine(maxAudioBitrate: 32000),
          telecomCallId: telecomId,
          permissions: const PermissionHandlerCallPermissions(),
          keepAlive: ForegroundServiceCallKeepAlive(),
          connectivity: const ConnectivityPlusCallConnectivity(),
          diagnostics: const CrashlyticsCallDiagnostics(),
          keepAliveTitle: 'TalkAcharya',
          sounds: const AppCallSounds(),
          ringback: ringback,
        ),
  );
}
