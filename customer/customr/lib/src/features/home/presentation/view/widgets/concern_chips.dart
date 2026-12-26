import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/router/routes.dart';
import 'home_shared.dart';
import 'package:customr/src/core/l10n/l10n.dart';

import 'package:talkacharya_ui/talkacharya_ui.dart';

/// Intent routing: tap a life area, land in discovery searched for it. Backend
/// skills are disciplines (Vedic, Tarot…), so concerns route via the `q=` text
/// search which matches astrologer headlines/bios.
class ConcernChips extends StatelessWidget {
  const ConcernChips({super.key});

  static const _group = 'home_concern';

  /// How the ones the app was built with look: English name, icon, colour.
  static const _builtin = <String, (String, IconData, AstroHue)>{
    'love': ('Love', Icons.favorite_rounded, AstroPalette.love),
    'marriage': (
      'Marriage',
      Icons.diversity_1_rounded,
      AstroHue(Color(0xFFF472B6), Color(0xFFA21CAF)),
    ),
    'career': ('Career', Icons.work_rounded, AstroPalette.career),
    'finance': ('Finance', Icons.savings_rounded, AstroPalette.money),
    'health': ('Health', Icons.health_and_safety_rounded, AstroPalette.health),
    'education': ('Education', Icons.school_rounded, AstroPalette.water),
    'business': ('Business', Icons.storefront_rounded, AstroPalette.fire),
    'legal': (
      'Legal',
      Icons.gavel_rounded,
      AstroHue(Color(0xFFA78BFA), Color(0xFF6D28D9)),
    ),
  };

  /// Colours for the ones the team added.
  static const _hues = [
    AstroPalette.earth,
    AstroPalette.air,
    AstroPalette.water,
    AstroPalette.fire,
  ];

  static String _name(String key, String language) => Masters.label(
    _group,
    key,
    language: language,
    // Hindi comes with the list.
    builtin: language == 'hi' ? '' : (_builtin[key]?.$1 ?? ''),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final language = Localizations.localeOf(context).languageCode;
    final keys = Masters.keys(_group, _builtin.keys.toList());
    final concerns = [
      for (final (i, key) in keys.indexed)
        (
          label: _name(key, language),
          // Headlines and bios are searched in English.
          search: _name(key, 'en').toLowerCase(),
          icon: _builtin[key]?.$2 ?? Icons.auto_awesome_rounded,
          hue: _builtin[key]?.$3 ?? _hues[i % _hues.length],
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: context.l10n.homeWhatsOnYourMind,
          hue: AstroPalette.love,
        ),
        const SizedBox(height: 14),
        Padding(
          padding: HomeGaps.sidePad,
          child: GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 10,
            childAspectRatio: 0.76,
            padding: EdgeInsets.zero,
            children: [
              for (final (:label, :search, :icon, :hue) in concerns)
                Pressable(
                  child: HueTile(
                    hue: hue,
                    radius: 20,
                    padding: const EdgeInsets.fromLTRB(2, 8, 2, 6),
                    onTap: () =>
                        context.go(Routes.astrologersWith(query: search)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        HueIcon(hue: hue, icon: icon, size: 38, iconSize: 19),
                        const SizedBox(height: 7),
                        Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
