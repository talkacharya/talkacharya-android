import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talkacharya_chat/talkacharya_chat.dart';
import 'package:talkacharya_chat_store/talkacharya_chat_store.dart';
import 'package:talkacharya_ui/talkacharya_ui.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/network/friendly_error.dart';
import '../../../../core/realtime/realtime_client.dart';
import '../../../../core/sounds/app_sound_adapters.dart';
import '../../../auth/presentation/bloc/auth/auth_bloc.dart';
import '../../../consultations/data/chat_adapters.dart';
import '../../../consultations/data/consultation_api.dart';
import '../../../consultations/presentation/room_presence.dart';
import '../../../consultations/presentation/view/widgets/chat_shell.dart'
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
  bool _refused = false;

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

  @override
  Widget build(BuildContext context) {
    final user = getIt<AuthBloc>().state.user;
    return BlocProvider(
      create: (_) => ChatController(
        threadId: widget.thread.id,
        transport: DioChatTransport(
          getIt(),
          widget.thread.id,
          onThreadClosed: () {
            if (mounted) setState(() => _refused = true);
          },
        ),
        realtime: RealtimeChatAdapter(getIt<RealtimeClient>()),
        identity: CustomerChatIdentity(
          userId: user?.id ?? '',
          language: user?.preferredLanguage ?? 'en',
        ),
        pickImages: pickChatImages,
        outbox: SecureStorageChatOutbox(getIt()),
        store: getIt<FloorChatStore>(),
        sounds: const AppChatSounds(),
        voicePlayer: DeviceVoicePlayer(),
        media: getIt<ChatMediaStore>(),
      )..start(),
      child: BookingChatRoom(
        thread: widget.thread,
        refused: _refused,
        wallpaper: const ChatWallpaper(),
      ),
    );
  }
}
