import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../engine/chat_controller.dart';
import '../models/chat_message.dart';
import 'chat_view.dart';

/// The thread behind a booked pooja, as `GET /conversations/{booking id}` says.
class BookingThread {
  const BookingThread({
    required this.id,
    required this.bookingId,
    required this.title,
    required this.peerName,
    required this.isOpen,
  });

  factory BookingThread.fromMap(Map<String, dynamic> j) {
    Map<String, dynamic> map(String key) =>
        (j[key] as Map?)?.cast<String, dynamic>() ?? const {};
    return BookingThread(
      id: j['id']?.toString() ?? '',
      bookingId: map('booking')['id']?.toString() ?? '',
      title: map('booking')['title']?.toString() ?? '',
      peerName: map('peer')['name']?.toString() ?? '',
      isOpen: map('window')['can_send'] == true,
    );
  }

  final String id;
  final String bookingId;

  /// The pooja that was booked.
  final String title;
  final String peerName;

  /// Whether it took messages when it was loaded.
  final bool isOpen;
}

const _closing = {'booking_completed', 'booking_cancelled'};

/// The free chat that comes with a booked pooja, the same on both sides. There
/// is no session here: nothing is billed, and it closes when the booking does,
/// which arrives as a line in the thread.
///
/// Provide the [ChatController] above it, as for [ChatView].
class BookingChatRoom extends StatelessWidget {
  const BookingChatRoom({
    required this.thread,
    this.wallpaper,
    this.refused = false,
    this.onCall,
    super.key,
  });

  final BookingThread thread;

  /// Drawn behind the messages, as in the app's consultation room.
  final Widget? wallpaper;

  /// The server refused a message: it closed without this phone hearing.
  final bool refused;

  /// Starts a voice or video call. Only the astrologer's app gives one: the
  /// customer is called, and cannot call.
  final void Function({required bool video})? onCall;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hindi = Localizations.localeOf(context).languageCode == 'hi';
    final closed =
        refused ||
        !thread.isOpen ||
        context.select(
          (ChatController c) =>
              c.state.messages.any((m) => _closing.contains(m.systemEvent)),
        );
    final behind = wallpaper;
    final call = closed ? null : onCall;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              thread.peerName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            const ChatHeaderStatus(),
          ],
        ),
        actions: [
          if (call != null) ...[
            IconButton(
              tooltip: hindi ? 'वॉइस कॉल' : 'Voice call',
              icon: const Icon(Icons.call_rounded),
              onPressed: () => call(video: false),
            ),
            IconButton(
              tooltip: hindi ? 'वीडियो कॉल' : 'Video call',
              icon: const Icon(Icons.videocam_rounded),
              onPressed: () => call(video: true),
            ),
          ],
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: scheme.primaryContainer,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
            child: Row(
              children: [
                Icon(
                  Icons.temple_hindu_rounded,
                  size: 17,
                  color: scheme.onPrimaryContainer,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    thread.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: scheme.onPrimaryContainer,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                ?behind,
                ChatView(
                  composerEnabled: !closed,
                  composerHint: hindi ? 'संदेश' : 'Message',
                  systemLabel: (m) => _label(m, hindi: hindi),
                  footer: closed ? _ClosedNote(hindi: hindi) : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String? _label(ChatMessage m, {required bool hindi}) => switch (m.systemEvent) {
  'booking_confirmed' =>
    hindi
        ? 'बुकिंग पक्की हुई। पूजा के बारे में यहाँ बात करें।'
        : 'Booking confirmed. Talk about the pooja here.',
  'booking_performed' => hindi ? 'पूजा संपन्न हुई' : 'Pooja performed',
  'booking_completed' => hindi ? 'बुकिंग पूरी हुई' : 'Booking completed',
  'booking_cancelled' => hindi ? 'बुकिंग रद्द हुई' : 'Booking cancelled',
  final e when e.startsWith('booking_call:') => _callLabel(m, hindi: hindi),
  _ => null,
};

String _callLabel(ChatMessage m, {required bool hindi}) {
  final video = m.meta['channel'] == 'video';
  final call = hindi
      ? (video ? 'वीडियो कॉल' : 'वॉइस कॉल')
      : (video ? 'Video call' : 'Voice call');
  switch (m.meta['result']) {
    case 'declined':
      return hindi ? '$call मना की गई' : '$call declined';
    case 'missed' || 'cancelled':
      return hindi ? '$call छूट गई' : '$call not answered';
  }
  final seconds = (m.meta['seconds'] as num?)?.toInt() ?? 0;
  if (seconds <= 0)
    return hindi ? '$call जुड़ नहीं पाई' : '$call did not connect';
  final minutes = (seconds / 60).ceil();
  return hindi ? '$call · $minutes मिनट' : '$call · $minutes min';
}

class _ClosedNote extends StatelessWidget {
  const _ClosedNote({required this.hindi});
  final bool hindi;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.fromLTRB(8, 10, 8, 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Text(
        hindi
            ? 'यह चैट बंद हो चुकी है। आप पुराने संदेश पढ़ सकते हैं।'
            : 'This chat is closed. You can still read the messages.',
        textAlign: TextAlign.center,
        style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13),
      ),
    );
  }
}
