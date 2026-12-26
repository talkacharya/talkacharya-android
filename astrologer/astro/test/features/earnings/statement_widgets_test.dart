import 'package:astro/src/core/l10n/gen/app_localizations.dart';
import 'package:astro/src/features/earnings/data/earnings_models.dart';
import 'package:astro/src/features/earnings/presentation/widgets/statement_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talkacharya_ui/talkacharya_ui.dart';

void main() {
  final statement = EarningsStatement.fromJson({
    'status': 'upcoming',
    'currency': 'INR',
    'services': [
      {
        'key': 'consultation',
        'count': 2,
        'earned': '2000.00',
        'share': '1300.00',
        'take_home': '1200.00',
        'channels': {'chat': '2000.00'},
        'channels_take_home': {'chat': '1200.00'},
      },
      {
        'key': 'fine',
        'count': 1,
        'earned': '0.00',
        'share': '-10.00',
        'take_home': '-10.00',
      },
    ],
    'totals': {
      'earned': '2000.00',
      'platform_fee': '600.00',
      'payout': '1190.00',
      'clearing': '300.00',
    },
  });

  for (final lang in ['en', 'hi']) {
    testWidgets('services show only what is earned ($lang)', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: Locale(lang),
          theme: ThemeData(extensions: const [BrandColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ListView(
              children: [
                StatementServicesCard(statement: statement),
                StatementNotes(statement: statement),
              ],
            ),
          ),
        ),
      );
      expect(find.text('₹1,200'), findsOneWidget);
      expect(find.textContaining('10'), findsOneWidget, reason: 'the fine');
      expect(find.textContaining('2,000'), findsNothing);
      expect(find.textContaining('600'), findsNothing);
      expect(find.textContaining('₹300'), findsOneWidget, reason: 'clearing');
    });
  }
}
