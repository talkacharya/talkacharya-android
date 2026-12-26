import 'package:customr/src/core/config/config_repository.dart';
import 'package:customr/src/core/config/remote_config.dart';
import 'package:customr/src/core/l10n/l10n.dart';
import 'package:customr/src/features/auth/data/auth_repository.dart';
import 'package:customr/src/features/auth/data/firebase_phone_auth.dart';
import 'package:customr/src/features/auth/data/models/otp_request_result.dart';
import 'package:customr/src/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:customr/src/features/auth/presentation/bloc/login/login_cubit.dart';
import 'package:customr/src/features/auth/presentation/view/phone_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:talkacharya_ui/talkacharya_ui.dart';

class _MockRepo extends Mock implements AuthRepository {}

class _MockAuthBloc extends Mock implements AuthBloc {}

class _MockConfig extends Mock implements ConfigRepository {}

class _MockFirebase extends Mock implements FirebasePhoneAuth {}

void main() {
  late _MockRepo repo;
  late _MockFirebase firebase;
  late LoginCubit cubit;

  setUp(() {
    repo = _MockRepo();
    firebase = _MockFirebase();
    final config = _MockConfig();
    when(
      () => config.value,
    ).thenReturn(const RemoteConfig(auth: ConfigAuth(firebaseAbroad: true)));
    when(() => repo.requestOtp(any())).thenAnswer(
      (_) async => OtpRequestResult(
        challengeId: 'c1',
        expiresAt: DateTime.now().add(const Duration(minutes: 5)),
      ),
    );
    when(
      () => firebase.sendCode(
        any(),
        resendToken: any(named: 'resendToken'),
        onCodeSent: any(named: 'onCodeSent'),
        onAutoVerified: any(named: 'onAutoVerified'),
        onError: any(named: 'onError'),
      ),
    ).thenAnswer((_) async {});
    cubit = LoginCubit(
      repo: repo,
      authBloc: _MockAuthBloc(),
      config: config,
      firebasePhoneAuth: firebase,
    );
  });

  tearDown(() => cubit.close());

  Future<void> pump(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: const Color(0xFFEA6A1E),
          extensions: const [BrandColors.light],
        ),
        home: BlocProvider<LoginCubit>.value(
          value: cubit,
          child: const PhonePage(),
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> submit(WidgetTester tester) async {
    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    await tester.tap(find.text('Get OTP'));
    await tester.pump();
  }

  void neverFirebase() => verifyNever(
    () => firebase.sendCode(
      any(),
      resendToken: any(named: 'resendToken'),
      onCodeSent: any(named: 'onCodeSent'),
      onAutoVerified: any(named: 'onAutoVerified'),
      onError: any(named: 'onError'),
    ),
  );

  testWidgets('a number abroad goes out with the picked country, by Firebase', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(find.text('+91'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.enterText(find.byType(TextField).last, 'united k');
    await tester.pump();
    await tester.tap(find.text('United Kingdom'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('+44'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '07911123456');
    await tester.pump();
    await submit(tester);

    verify(
      () => firebase.sendCode(
        '+447911123456',
        resendToken: any(named: 'resendToken'),
        onCodeSent: any(named: 'onCodeSent'),
        onAutoVerified: any(named: 'onAutoVerified'),
        onError: any(named: 'onError'),
      ),
    ).called(1);
    verifyNever(() => repo.requestOtp(any()));
  });

  testWidgets('an Indian number uses our own code', (tester) async {
    await pump(tester);
    await tester.enterText(find.byType(TextField), '9876543210');
    await tester.pump();
    await submit(tester);

    verify(() => repo.requestOtp('+919876543210')).called(1);
    neverFirebase();
  });
}
