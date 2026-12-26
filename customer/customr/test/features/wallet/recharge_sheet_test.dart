import 'package:bloc_test/bloc_test.dart';
import 'package:customr/src/core/di/service_locator.dart';
import 'package:customr/src/core/l10n/l10n.dart';
import 'package:customr/src/core/network/api_exception.dart';
import 'package:customr/src/core/payments/razorpay_service.dart';
import 'package:customr/src/core/theme/app_theme.dart';
import 'package:customr/src/core/util/async_value.dart';
import 'package:customr/src/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:customr/src/features/wallet/data/models/recharge_pack.dart';
import 'package:customr/src/features/wallet/data/models/wallet_balance.dart';
import 'package:customr/src/features/wallet/data/wallet_repository.dart';
import 'package:customr/src/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:customr/src/features/wallet/presentation/view/recharge_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements WalletRepository {}

class _MockRazorpay extends Mock implements RazorpayService {}

class _MockWallet extends MockCubit<WalletState> implements WalletCubit {}

class _MockAuth extends MockBloc<AuthEvent, AuthState> implements AuthBloc {}

const _plain = [
  RechargePack(amount: 100, currency: 'INR'),
  RechargePack(
    amount: 500,
    currency: 'INR',
    bonus: 100,
    bonusPercent: 20,
    recommended: true,
    offerCode: 'X20',
  ),
  RechargePack(amount: 1000, currency: 'INR'),
];

const _forRate = [
  RechargePack(amount: 150, currency: 'INR', minutes: 6),
  RechargePack(amount: 300, currency: 'INR', minutes: 12, recommended: true),
];

/// The add-money sheet: what it offers, what it promises, what it asks for.
void main() {
  late _MockRepo repo;
  late _MockWallet wallet;
  late _MockAuth auth;

  setUp(() {
    repo = _MockRepo();
    wallet = _MockWallet();
    auth = _MockAuth();
    getIt
      ..registerSingleton<WalletRepository>(repo)
      ..registerSingleton<RazorpayService>(_MockRazorpay());
    when(() => auth.state).thenReturn(const AuthState.unknown());
    when(() => wallet.state).thenReturn(
      const WalletState(
        balances: AsyncValue.data([
          WalletBalance(currency: 'INR', available: 40),
        ]),
        packs: AsyncValue.data(
          WalletPacks(currency: 'INR', minRecharge: 50, packs: _plain),
        ),
      ),
    );
    when(() => repo.minRecharge).thenReturn(50);
    when(() => repo.gstPercent).thenReturn(18);
    when(
      () => repo.gstOn(any()),
    ).thenAnswer((i) => (i.positionalArguments.first as num) * 0.18);
    when(() => repo.packs(perMinute: any(named: 'perMinute'))).thenAnswer(
      (i) async => WalletPacks(
        currency: 'INR',
        minRecharge: 50,
        packs: i.namedArguments[#perMinute] == null ? _plain : _forRate,
      ),
    );
    when(
      () => repo.createRecharge(
        amount: any(named: 'amount'),
        currency: any(named: 'currency'),
        offerCode: any(named: 'offerCode'),
      ),
    ).thenThrow(ApiException(message: 'stop here'));
  });

  tearDown(getIt.reset);

  Future<void> open(
    WidgetTester tester, {
    RechargeFor? forAstrologer,
    String? code,
    Locale locale = const Locale('en'),
    Size size = const Size(390, 844),
    double textScale = 1,
  }) async {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<WalletCubit>.value(value: wallet),
          BlocProvider<AuthBloc>.value(value: auth),
        ],
        child: MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppTheme.light,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => showRechargeSheet(
                  context,
                  forAstrologer: forAstrologer,
                  offerCode: code,
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Future<void> tapInSheet(WidgetTester t, Finder f) async {
    await t.ensureVisible(f);
    await t.pumpAndSettle();
    await t.tap(f);
    await t.pumpAndSettle();
  }

  VerificationResult ordered(int amount, String? code) => verify(
    () => repo.createRecharge(amount: amount, currency: 'INR', offerCode: code),
  );

  testWidgets('starts on the recommended pack with its extra', (t) async {
    await open(t);
    expect(find.text('Recommended'), findsOneWidget);
    expect(find.text('₹100 extra added'), findsOneWidget);
    expect(find.text('+₹100'), findsOneWidget);
    // on the card's total in the summary
    expect(find.text('₹600'), findsOneWidget);
    // GST is on what is paid, not on the extra
    expect(find.text('GST (18%)'), findsOneWidget);
    expect(find.text('+₹90'), findsOneWidget);
    await t.tap(find.text('Pay ₹590'));
    await t.pump();
    ordered(500, null).called(1);
  });

  testWidgets('the offer can be taken off and put back', (t) async {
    await open(t);
    await tapInSheet(t, find.byTooltip('Remove offer'));
    expect(find.text('+₹100'), findsNothing);
    await tapInSheet(t, find.text('Use the best offer'));
    expect(find.text('+₹100'), findsOneWidget);
    await tapInSheet(t, find.byTooltip('Remove offer'));
    await t.tap(find.text('Pay ₹590'));
    await t.pump();
    ordered(500, '').called(1);
  });

  testWidgets('for an astrologer, the amounts are their minutes', (t) async {
    await open(
      t,
      forAstrologer: const RechargeFor(name: 'Asha', perMinute: 25),
    );
    verify(() => repo.packs(perMinute: 25)).called(1);
    expect(find.text('Talking to Asha · ₹25/min'), findsOneWidget);
    expect(find.text('≈ 6 min'), findsOneWidget);
    expect(find.text('Pay ₹354'), findsOneWidget);
  });

  testWidgets('a typed amount is quoted by the server', (t) async {
    when(
      () => repo.quoteRecharge(amount: 700, offerCode: null),
    ).thenAnswer((_) async => const RechargeQuote(amount: 700, bonus: 140));
    await open(t);
    await t.ensureVisible(find.byType(TextField));
    await t.enterText(find.byType(TextField), '700');
    await t.pump(const Duration(milliseconds: 400));
    await t.pumpAndSettle();
    expect(find.text('₹840'), findsOneWidget);
  });

  testWidgets('a code that does not work says why', (t) async {
    when(() => repo.quoteRecharge(amount: 500, offerCode: 'NOPE')).thenThrow(
      ApiException(
        message: 'You have already used this code.',
        statusCode: 400,
        fromServer: true,
      ),
    );
    await open(t, code: 'NOPE');
    await t.pump(const Duration(milliseconds: 400));
    await t.pumpAndSettle();
    // falls back to the running offer rather than to nothing
    expect(find.text('₹100 extra added'), findsOneWidget);
  });

  testWidgets('fits a small phone, large text and Hindi', (t) async {
    await open(
      t,
      locale: const Locale('hi'),
      size: const Size(320, 568),
      textScale: 1.4,
      forAstrologer: const RechargeFor(name: 'Asha', perMinute: 25),
    );
    expect(t.takeException(), isNull);
    expect(find.textContaining('मिनट'), findsWidgets);
  });
}
