import 'package:astro/src/core/l10n/l10n.dart';
import 'package:astro/src/features/my_store/data/my_store_api.dart';
import 'package:astro/src/features/my_store/data/my_store_models.dart';
import 'package:astro/src/features/my_store/presentation/close_booking.dart';
import 'package:astro/src/features/remedies/presentation/view/instant_remedies.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:talkacharya_ui/talkacharya_ui.dart';

class _Api extends Mock implements MyStoreApi {}

Widget _app(Widget home) => MaterialApp(
  theme: ThemeData(extensions: const [BrandColors.light]),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: home,
);

void main() {
  testWidgets('saved private service can be edited and sent from the session', (
    t,
  ) async {
    final api = _Api();
    when(() => api.instantLibrary()).thenAnswer(
      (_) async => <String, dynamic>{
        'items': [
          <String, dynamic>{
            'id': 'r1',
            'title': 'Test pooja',
            'category': 'poojas',
            'product_type': 'pooja',
            'actual_price': '900',
            'offer_price': '800',
            'image': 'https://example.test/p.png',
          },
        ],
        'suggestions': [],
        'kinds': [
          {
            'key': 'service',
            'categories': [
              {
                'slug': 'poojas',
                'name': 'Poojas',
                'types': ['pooja'],
              },
            ],
          },
        ],
        'types': [
          {'slug': 'pooja', 'name': 'Pooja', 'fulfilment': 'service'},
        ],
      },
    );
    when(() => api.saveInstant(any(), null)).thenAnswer((_) async {});
    await t.pumpWidget(
      _app(
        InstantRemedies(
          api: api,
          consultationId: 'session1',
          customerName: 'Asha',
        ),
      ),
    );
    await t.pumpAndSettle();
    await t.tap(find.text('Test pooja'));
    await t.pumpAndSettle();
    await t.enterText(find.byKey(const ValueKey('title')), 'New pooja');
    FocusManager.instance.primaryFocus?.unfocus();
    await t.pumpAndSettle();
    final button = find.text('Save & send remedy');
    await t.ensureVisible(button);
    await t.pumpAndSettle();
    await t.tap(button);
    await t.pumpAndSettle();
    final payload =
        verify(() => api.saveInstant(captureAny(), null)).captured.single
            as Map;
    expect(payload['title'], 'New pooja');
    expect(payload['consultation_id'], 'session1');
    expect(payload['send_key'], isNotEmpty);
    verifyNever(() => api.setup());
  });
  testWidgets(
    'closure requires two ratings and attendance, photo is optional',
    (t) async {
      final api = _Api();
      when(() => api.closeBooking('b', any(), null)).thenAnswer((_) async {});
      await t.pumpWidget(
        _app(
          CloseBooking(
            api: api,
            booking: const SellerBooking(
              id: 'b',
              title: 'Pooja',
              status: 'confirmed',
            ),
          ),
        ),
      );
      await t.enterText(find.byType(TextFormField).first, '120');
      await t.enterText(
        find.byType(TextFormField).last,
        'Completed the session',
      );
      final submit = find.text('Submit & close order');
      await t.ensureVisible(submit);
      await t.tap(submit);
      await t.pumpAndSettle();
      verifyNever(() => api.closeBooking('b', any(), null));
      for (final target in [
        find.byTooltip('Rate your experience * \u00b7 5/5'),
        find.byTooltip('Rate customer experience * \u00b7 4/5'),
        find.text('Yes'),
        submit,
      ]) {
        await t.ensureVisible(target);
        await t.pumpAndSettle();
        await t.tap(target);
        await t.pumpAndSettle();
      }
      final fields =
          verify(
                () => api.closeBooking('b', captureAny(), null),
              ).captured.single
              as Map;
      expect(fields['experience'], 5);
      expect(fields['customer_experience'], 4);
      expect(fields['available'], 'yes');
    },
  );
}
