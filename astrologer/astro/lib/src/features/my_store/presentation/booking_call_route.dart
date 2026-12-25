import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:talkacharya_call/talkacharya_call.dart';

import '../../../core/di/service_locator.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/realtime/realtime_client.dart';
import '../../../core/realtime/realtime_event.dart';
import '../../../core/sounds/app_sound_adapters.dart';
import 'package:talkacharya_ui/talkacharya_ui.dart';
import '../../../shared/widgets/settings_widgets.dart' show showToast;
import '../../consultations/data/call_adapters.dart';
import '../../consultations/presentation/view/consultation_room_page.dart'
    show astroCallStrings;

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

/// A call to the customer of a booked pooja: ringing, then the call.
class BookingCallRoute extends StatelessWidget {
  const BookingCallRoute({required this.callId, this.placed, super.key});

  final String callId;

  /// The call as placing it answered.
  final BookingCall? placed;

  @override
  Widget build(BuildContext context) => BookingCallPage(
    callId: callId,
    placed: placed,
    accent: context.brand.glowAccent,
    onOver: (call) {
      final hindi = Localizations.localeOf(context).languageCode == 'hi';
      showToast(
        context,
        call.status == 'declined'
            ? (hindi
                  ? 'ग्राहक ने कॉल मना की'
                  : 'The customer declined the call')
            : (hindi ? 'कॉल नहीं उठी' : 'The call was not answered'),
      );
    },
    api: bookingCallApi(),
    hub: getIt<CallHub>(),
    changes: getIt<RealtimeClient>().events
        .where((e) => e is BookingCallEvent)
        .map((e) => (e as BookingCallEvent).call),
    strings: astroCallStrings(context.l10n),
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
          keepAliveTitle: 'TalkAcharya Astrologer',
          sounds: const AppCallSounds(),
          ringback: ringback,
        ),
  );
}
