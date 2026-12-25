import 'package:flutter/material.dart';

/// "Chat" on a booking card, with what has not been read. Once the booking is
/// over it only opens the old messages.
class BookingChatButton extends StatelessWidget {
  const BookingChatButton({
    required this.isOpen,
    required this.unread,
    required this.onPressed,
    super.key,
  });

  final bool isOpen;
  final int unread;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final hindi = Localizations.localeOf(context).languageCode == 'hi';
    final icon = Badge(
      isLabelVisible: unread > 0,
      label: Text(unread > 99 ? '99+' : '$unread'),
      child: const Icon(Icons.chat_bubble_outline_rounded, size: 18),
    );
    return isOpen
        ? FilledButton.tonalIcon(
            onPressed: onPressed,
            icon: icon,
            label: Text(hindi ? 'चैट करें' : 'Chat'),
          )
        : TextButton.icon(
            onPressed: onPressed,
            icon: icon,
            label: Text(hindi ? 'चैट देखें' : 'View chat'),
          );
  }
}
