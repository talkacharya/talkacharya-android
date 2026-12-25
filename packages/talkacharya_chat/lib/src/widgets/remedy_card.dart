import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../engine/chat_controller.dart';
import '../models/chat_enums.dart';
import '../models/chat_message.dart';
import '../models/remedy_offer.dart';
import 'quoted_and_share.dart';

/// A remedy suggested during the conversation, where it was suggested: what it
/// is, what it costs, and how far it has got. The customer books or buys from
/// it; for the astrologer it shows the outcome.
class RemedyCard extends StatelessWidget {
  const RemedyCard({
    required this.message,
    required this.controller,
    this.onOpen,
    super.key,
  });

  final ChatMessage message;
  final ChatController controller;

  /// Opens the remedy (or the order it became). Without it, as on the
  /// astrologer's side, the card is information only.
  final void Function(RemedyOffer remedy)? onOpen;

  @override
  Widget build(BuildContext context) {
    final r = message.remedy;
    if (r == null) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    final hindi = Localizations.localeOf(context).languageCode == 'hi';
    final mine = controller.identity.role == ParticipantRole.astrologer;
    final status = _statusText(r, hindi: hindi);
    final action = _actionText(r, hindi: hindi);
    final open = onOpen;
    final canOpen = open != null && action != null;
    final money = NumberFormat.simpleCurrency(
      locale: 'en_IN',
      name: r.currency,
      decimalDigits: (r.price ?? 0) % 1 == 0 ? 0 : 2,
    );

    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: GestureDetector(
        onTap: canOpen ? () => open(r) : null,
        onLongPress: () => showCardMenu(context, controller, message),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
          padding: const EdgeInsets.all(12),
          width: MediaQuery.sizeOf(context).width * 0.8,
          constraints: const BoxConstraints(maxWidth: 380),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: scheme.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Icon(Icons.spa_rounded, size: 15, color: scheme.primary),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      hindi ? 'सुझाया गया उपाय' : 'Suggested remedy',
                      style: TextStyle(
                        color: scheme.primary,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (status != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: scheme.primaryContainer,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                          color: scheme.onPrimaryContainer,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: SizedBox.square(
                      dimension: 64,
                      child: r.image.isEmpty
                          ? _NoImage(service: r.isService)
                          : Image.network(
                              r.image,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) =>
                                  _NoImage(service: r.isService),
                            ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          r.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: scheme.onSurface,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        if (r.price != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Wrap(
                              spacing: 6,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  money.format(r.price),
                                  style: TextStyle(
                                    color: scheme.onSurface,
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                if ((r.compareAt ?? 0) > r.price!)
                                  Text(
                                    money.format(r.compareAt),
                                    style: TextStyle(
                                      color: scheme.onSurfaceVariant,
                                      fontSize: 12,
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              if (r.note.trim().isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    r.note.trim(),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: scheme.onSurfaceVariant,
                      fontSize: 13,
                    ),
                  ),
                ),
              if (canOpen)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: r.isOpen
                      ? FilledButton(
                          onPressed: () => open(r),
                          child: Text(action),
                        )
                      : OutlinedButton(
                          onPressed: () => open(r),
                          child: Text(action),
                        ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NoImage extends StatelessWidget {
  const _NoImage({required this.service});
  final bool service;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ColoredBox(
      color: scheme.primaryContainer,
      child: Icon(
        service ? Icons.temple_hindu_rounded : Icons.spa_rounded,
        color: scheme.onPrimaryContainer,
      ),
    );
  }
}

/// Null while it is simply waiting: the button already says what to do.
String? _statusText(RemedyOffer r, {required bool hindi}) => switch (r.status) {
  'booked' => hindi ? 'बुक हो गया' : 'Booked',
  'performed' => hindi ? 'संपन्न' : 'Performed',
  'completed' => hindi ? 'पूर्ण' : 'Completed',
  'ordered' || 'purchased' => hindi ? 'ऑर्डर हो गया' : 'Ordered',
  'on_the_way' => hindi ? 'रास्ते में' : 'On the way',
  'delivered' => hindi ? 'डिलीवर हुआ' : 'Delivered',
  'cancelled' => hindi ? 'रद्द' : 'Cancelled',
  'returned' => hindi ? 'वापस किया' : 'Returned',
  'expired' => hindi ? 'समय समाप्त' : 'Expired',
  _ => null,
};

String? _actionText(RemedyOffer r, {required bool hindi}) {
  if (r.isOrdered) {
    return r.isService
        ? (hindi ? 'बुकिंग देखें' : 'View booking')
        : (hindi ? 'ऑर्डर देखें' : 'View order');
  }
  if (!r.isOpen) return null;
  return r.isService
      ? (hindi ? 'अभी बुक करें' : 'Book now')
      : (hindi ? 'अभी खरीदें' : 'Buy now');
}
