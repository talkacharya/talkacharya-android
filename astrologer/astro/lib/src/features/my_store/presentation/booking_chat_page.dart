import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:talkacharya_chat/talkacharya_chat.dart';
import 'package:talkacharya_ui/talkacharya_ui.dart';

import '../../../core/di/service_locator.dart';
import '../../../core/network/friendly_error.dart';
import '../../../core/realtime/realtime_client.dart';
import '../../../core/router/routes.dart';
import '../../../core/sounds/app_sound_adapters.dart';
import '../../../shared/widgets/settings_widgets.dart' show showToast;
import 'booking_call_route.dart' show bookingCallApi;
import '../../auth/presentation/bloc/auth/auth_bloc.dart';
import '../../consultations/data/chat_adapters.dart';
import '../../consultations/data/consultation_api.dart';
import '../../consultations/presentation/room_presence.dart';
import '../../consultations/presentation/view/consultation_room_page.dart'
    show ChatWallpaper;

/// The free chat that comes with a booked pooja: opened from the booking, or
/// from a push about a message in it.
class BookingChatPage extends StatefulWidget {
  const BookingChatPage({required this.bookingId, super.key});

  final String bookingId;

  @override
  State<BookingChatPage> createState() => _BookingChatPageState();
}

class _BookingChatPageState extends State<BookingChatPage> {
  late Future<BookingThread> _thread = _load();

  Future<BookingThread> _load() async => BookingThread.fromMap(
    await getIt<ConsultationApi>().conversationJson(widget.bookingId),
  );

  @override
  Widget build(BuildContext context) => FutureBuilder<BookingThread>(
    future: _thread,
    builder: (context, snap) {
      if (snap.connectionState != ConnectionState.done) {
        return const ChatSkeleton.page();
      }
      final thread = snap.data;
      if (thread == null) {
        return Scaffold(
          appBar: AppBar(),
          body: ErrorView(
            message: friendlyError(snap.error ?? ''),
            onRetry: () => setState(() => _thread = _load()),
          ),
        );
      }
      return _Room(thread: thread);
    },
  );
}

class _Room extends StatefulWidget {
  const _Room({required this.thread});

  final BookingThread thread;

  @override
  State<_Room> createState() => _RoomState();
}

class _RoomState extends State<_Room> {
  final _presence = getIt<RoomPresence>();

  // After the frame: both notify listeners above this page, and both of these
  // run inside a build phase.
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _presence.opened(widget.thread.id, isCall: false);
    });
  }

  @override
  void dispose() {
    final id = widget.thread.id;
    final presence = _presence;
    WidgetsBinding.instance.addPostFrameCallback((_) => presence.closed(id));
    super.dispose();
  }

  bool _calling = false;

  Future<void> _call({required bool video}) async {
    if (_calling) return;
    _calling = true;
    try {
      final call = await bookingCallApi().start(
        widget.thread.bookingId,
        video: video,
      );
      if (!mounted) return;
      // Back on the call that is already running, when it was minimized.
      unawaited(context.push(Routes.bookingCall(call.id), extra: call));
    } catch (e) {
      if (mounted) showToast(context, friendlyError(e));
    } finally {
      _calling = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = getIt<AuthBloc>().state.user;
    return BlocProvider(
      create: (_) => ChatController(
        threadId: widget.thread.id,
        transport: DioChatTransport(getIt(), widget.thread.id),
        realtime: RealtimeChatAdapter(getIt<RealtimeClient>()),
        identity: AstrologerChatIdentity(
          userId: user?.id ?? '',
          language: user?.preferredLanguage ?? 'en',
        ),
        pickImages: pickChatImages,
        outbox: SecureStorageChatOutbox(getIt()),
        sounds: const AppChatSounds(),
        recorder: DeviceVoiceRecorder(),
        voicePlayer: DeviceVoicePlayer(),
        media: getIt<ChatMediaStore>(),
      )..start(),
      child: BookingChatRoom(
        thread: widget.thread,
        onCall: _call,
        wallpaper: const ChatWallpaper(),
      ),
    );
  }
}
