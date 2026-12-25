import 'package:flutter/material.dart';

import '../models/chat_message.dart';

/// The first message of a booking's chat, from TalkAcharya to both sides. One
/// message in the thread; each reader is told what it means for them.
class BookingWelcomeCard extends StatelessWidget {
  const BookingWelcomeCard({
    required this.message,
    required this.forAstrologer,
    super.key,
  });

  final ChatMessage message;
  final bool forAstrologer;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hindi = Localizations.localeOf(context).languageCode == 'hi';
    String of(String key) => message.meta[key]?.toString() ?? '';
    final product = of('product');
    final String text;
    if (forAstrologer) {
      final who = of('customer_name');
      text = hindi
          ? '$who ने $product बुक की है। समय और तैयारी के लिए यहाँ संदेश भेजें, '
                'या ऊपर से वॉइस / वीडियो कॉल करें। पूजा पूरी होने पर बुकिंग बंद करें।'
          : '$who has booked $product. Message them here about the time and '
                'preparation, or use the voice and video buttons above. Close '
                'the booking once the pooja is done.';
    } else {
      final who = of('astrologer_name');
      // A temple or the store answers in writing; only an astrologer calls.
      final calls = message.meta['calls'] != false;
      text = hindi
          ? [
              'आपकी $product बुक हो गई है। $who से यहाँ मुफ़्त चैट करें।',
              if (calls) 'ज़रूरत होने पर वे आपको यहीं से कॉल करेंगे।',
              'पूजा पूरी होते ही यह चैट बंद हो जाएगी।',
            ].join(' ')
          : [
              'Your $product is booked. Chat here with $who for free.',
              if (calls) 'They will call you from here when needed.',
              'This chat closes when the pooja is complete.',
            ].join(' ');
    }
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(Icons.verified_rounded, size: 16, color: scheme.primary),
              const SizedBox(width: 6),
              Text(
                'TalkAcharya',
                style: TextStyle(
                  color: scheme.primary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            text,
            style: TextStyle(
              color: scheme.onSurface,
              fontSize: 13.5,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
