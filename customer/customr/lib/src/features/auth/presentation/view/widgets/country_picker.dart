import 'package:flutter/material.dart';
import 'package:talkacharya_ui/talkacharya_ui.dart';

import '../../../../../core/l10n/l10n.dart';
import '../../../../../core/utils/countries.dart';

/// Opens the country list; returns the one picked, or null when dismissed.
Future<Country?> showCountryPicker(BuildContext context, Country selected) =>
    showAppSheet<Country>(
      context: context,
      title: context.l10n.authCountryTitle,
      builder: (_) => _CountryPicker(selected: selected),
    );

class _CountryPicker extends StatefulWidget {
  const _CountryPicker({required this.selected});

  final Country selected;

  @override
  State<_CountryPicker> createState() => _CountryPickerState();
}

class _CountryPickerState extends State<_CountryPicker> {
  String _query = '';

  List<Country> get _shown {
    if (_query.trim().isNotEmpty) {
      return kCountries.where((c) => c.matches(_query)).toList();
    }
    final popular = [
      for (final iso in kPopularCountries)
        kCountries.firstWhere((c) => c.iso == iso),
    ];
    return [...popular, ...kCountries.where((c) => !popular.contains(c))];
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final brand = context.brand;
    final language = Localizations.localeOf(context).languageCode;
    final shown = _shown;
    OutlineInputBorder border(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: color),
    );

    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.6,
      child: Column(
        children: [
          TextField(
            onChanged: (v) => setState(() => _query = v),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: l.authCountrySearch,
              prefixIcon: const Icon(Icons.search_rounded),
              filled: true,
              fillColor: scheme.surfaceContainerHighest.withValues(alpha: 0.45),
              contentPadding: const EdgeInsets.symmetric(vertical: 14),
              enabledBorder: border(brand.hairline),
              focusedBorder: border(scheme.primary),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: shown.isEmpty
                ? Center(
                    child: Text(
                      l.authCountryNone,
                      style: TextStyle(color: brand.inkMuted),
                    ),
                  )
                : Material(
                    type: MaterialType.transparency,
                    child: ListView.builder(
                      itemCount: shown.length,
                      itemBuilder: (context, i) {
                        final c = shown[i];
                        final picked = c == widget.selected;
                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          selected: picked,
                          selectedTileColor: scheme.primary.withValues(
                            alpha: 0.08,
                          ),
                          leading: Text(
                            c.flag,
                            style: const TextStyle(fontSize: 22),
                          ),
                          title: Text(
                            c.name(language),
                            style: TextStyle(
                              color: brand.ink,
                              fontWeight: picked
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                          ),
                          trailing: Text(
                            '+${c.dial}',
                            style: TextStyle(
                              color: brand.inkMuted,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          onTap: () => Navigator.of(context).pop(c),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
