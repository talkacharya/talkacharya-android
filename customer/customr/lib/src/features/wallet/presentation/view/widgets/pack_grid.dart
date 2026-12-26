import 'package:flutter/material.dart';

import '../../../../../core/l10n/l10n.dart';
import '../../../../../core/util/money.dart';
import '../../../data/models/recharge_pack.dart';

import 'package:talkacharya_ui/talkacharya_ui.dart';

/// Amounts to add, three across: what customers add most first when the server
/// knows it, then the rest. Each card says what extra comes with it, and — when
/// the packs are for an astrologer — how long it lasts.
class PackGrid extends StatelessWidget {
  const PackGrid({
    required this.packs,
    required this.onPick,
    this.selected,
    super.key,
  });

  final List<RechargePack> packs;
  final ValueChanged<RechargePack> onPick;
  final int? selected;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final popular = packs.where((p) => p.popular).toList();
    final rest = packs.where((p) => !p.popular).toList();
    if (popular.isEmpty || rest.isEmpty) return _cards(packs);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Heading(l.rechargePopularTitle),
        _cards(popular),
        const SizedBox(height: 18),
        _Heading(l.rechargeMoreAmounts),
        _cards(rest),
      ],
    );
  }

  Widget _cards(List<RechargePack> items) => LayoutBuilder(
    builder: (context, box) {
      const gap = 10.0;
      final width = (box.maxWidth - gap * 2) / 3;
      return Wrap(
        spacing: gap,
        runSpacing: 14,
        children: [
          for (final p in items)
            SizedBox(
              width: width,
              child: _PackCard(
                pack: p,
                selected: p.amount == selected,
                // cards in one grid stay the same height
                extraRow: items.any((i) => i.hasBonus),
                onTap: () => onPick(p),
              ),
            ),
        ],
      );
    },
  );
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Text(
      text,
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
        color: context.brand.inkMuted,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

class _PackCard extends StatelessWidget {
  const _PackCard({
    required this.pack,
    required this.selected,
    required this.extraRow,
    required this.onTap,
  });

  final RechargePack pack;
  final bool selected;
  final bool extraRow;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final brand = context.brand;
    final accent = theme.colorScheme.primary;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final p = pack;
    const radius = BorderRadius.all(Radius.circular(16));

    final card = Material(
      color: selected ? brand.tint : theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(
          color: selected
              ? accent
              : p.recommended
              ? accent.withValues(alpha: 0.45)
              : brand.hairline,
          width: selected ? 1.8 : 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(6, 16, 6, 12),
              child: Column(
                children: [
                  FittedBox(
                    child: Text(
                      Money.format(p.amount, p.currency, locale: locale),
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  if (p.minutes != null)
                    FittedBox(
                      child: Text(
                        l.rechargeMinutes(p.minutes!),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: brand.inkMuted,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            if (extraRow)
              Container(
                color: p.hasBonus ? brand.online.withValues(alpha: 0.12) : null,
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 5),
                alignment: Alignment.center,
                child: FittedBox(
                  child: Text(
                    !p.hasBonus
                        ? ' '
                        : p.recommended
                        ? l.rechargeYouGet(
                            Money.format(p.total, p.currency, locale: locale),
                          )
                        : l.rechargeExtraPercent(p.bonusPercent),
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: brand.online,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );

    return Semantics(
      button: true,
      selected: selected,
      child: Pressable(
        child: p.recommended
            ? Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  SizedBox(width: double.infinity, child: card),
                  Positioned(
                    top: -9,
                    left: 4,
                    right: 4,
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: accent,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: FittedBox(
                          child: Text(
                            l.rechargeRecommended,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onPrimary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              )
            : card,
      ),
    );
  }
}
