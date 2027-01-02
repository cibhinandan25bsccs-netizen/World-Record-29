import 'dart:ui' show Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:train_tail/app.dart';
import 'package:train_tail/screens/login_screen.dart';
import 'package:train_tail/services/auth_service.dart';
import 'package:train_tail/theme/app_theme.dart';

class _FakeAuthService implements AuthService {
  int signInCalls = 0;
  int resetCalls = 0;
  String? lastEmail;
  String? lastPassword;
  String? lastResetEmail;
  Object? signInError;
  Object? signUpError;
  Object? resetError;

  @override
  Future<AuthUser> signInWithEmail({
    required String email,
    required String password,
  }) async {
    signInCalls++;
    lastEmail = email;
    lastPassword = password;
    final error = signInError;
    if (error != null) throw error;
    return AuthUser(uid: 'fake-uid', email: email);
  }

  @override
  Future<AuthUser> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  }) async {
    final error = signUpError;
    if (error != null) throw error;
    return AuthUser(uid: 'fake-uid', email: email, displayName: name);
  }

  @override
  Future<void> sendPasswordResetEmail({required String email}) async {
    resetCalls++;
    lastResetEmail = email;
    final error = resetError;
    if (error != null) throw error;
  }
}

Widget _wrapLogin(Widget child) {
  return MaterialApp(theme: AppTheme.light, home: child);
}

Future<void> _enterTextVisible(WidgetTester tester, Finder field, String text) async {
  await tester.ensureVisible(field);
  await tester.pumpAndSettle();
  await tester.enterText(field, text);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('password is obscured by default and show/hide toggles it', (tester) async {
    await tester.pumpWidget(_wrapLogin(LoginScreen(authService: _FakeAuthService())));

    final passwordField = find.widgetWithText(TextFormField, 'Password');
    final innerTextField = find.descendant(of: passwordField, matching: find.byType(TextField));
    expect(tester.widget<TextField>(innerTextField).obscureText, isTrue);

    await tester.tap(find.byTooltip('Show password'));
    await tester.pump();
    expect(tester.widget<TextField>(innerTextField).obscureText, isFalse);

    await tester.tap(find.byTooltip('Hide password'));
    await tester.pump();
    expect(tester.widget<TextField>(innerTextField).obscureText, isTrue);
  });

  testWidgets('empty and malformed inputs show errors without calling auth service', (tester) async {
    final fake = _FakeAuthService();
    await tester.pumpWidget(_wrapLogin(LoginScreen(authService: fake)));

    final signInButton = find.widgetWithText(FilledButton, 'Sign in');
    await tester.ensureVisible(signInButton);
    await tester.pumpAndSettle();
    await tester.tap(signInButton);
    await tester.pumpAndSettle();

    expect(find.text('Enter your email address'), findsOneWidget);
    expect(find.text('Enter your password'), findsOneWidget);
    expect(fake.signInCalls, 0);

    await _enterTextVisible(
      tester,
      find.widgetWithText(TextFormField, 'Email'),
      'not-an-email',
    );
    await _enterTextVisible(
      tester,
      find.widgetWithText(TextFormField, 'Password'),
      '123',
    );
    await tester.ensureVisible(signInButton);
    await tester.pumpAndSettle();
    await tester.tap(signInButton);
    await tester.pumpAndSettle();

    expect(find.text('Enter a valid email address'), findsOneWidget);
    expect(find.text('Password must be at least 8 characters'), findsOneWidget);
    expect(fake.signInCalls, 0);
  });

  testWidgets('valid input calls AuthService and displays AuthException message', (tester) async {
    final fake = _FakeAuthService()
      ..signInError = const AuthException('Incorrect email or password.');
    await tester.pumpWidget(_wrapLogin(LoginScreen(authService: fake)));

    await _enterTextVisible(
      tester,
      find.widgetWithText(TextFormField, 'Email'),
      '  owner@example.com  ',
    );
    await _enterTextVisible(
      tester,
      find.widgetWithText(TextFormField, 'Password'),
      'paws2026!',
    );

    final signInButton = find.widgetWithText(FilledButton, 'Sign in');
    await tester.ensureVisible(signInButton);
    await tester.pumpAndSettle();
    await tester.tap(signInButton);
    await tester.pumpAndSettle();

    expect(fake.signInCalls, 1);
    expect(fake.lastEmail, 'owner@example.com');
    expect(fake.lastPassword, 'paws2026!');
    expect(find.text('Incorrect email or password.'), findsOneWidget);
    expect(find.text('Signed in as owner@example.com.'), findsNothing);
  });

  testWidgets('default OfflineAuthService reports no connected provider honestly', (tester) async {
    await tester.pumpWidget(_wrapLogin(const LoginScreen()));

    await _enterTextVisible(
      tester,
      find.widgetWithText(TextFormField, 'Email'),
      'owner@example.com',
    );
    await _enterTextVisible(
      tester,
      find.widgetWithText(TextFormField, 'Password'),
      'paws2026!',
    );

    final signInButton = find.widgetWithText(FilledButton, 'Sign in');
    await tester.ensureVisible(signInButton);
    await tester.pumpAndSettle();
    await tester.tap(signInButton);
    await tester.pumpAndSettle();

    expect(
      find.text(
        'Account sign-in is not connected in this offline build. All training tools work offline without an account.',
      ),
      findsOneWidget,
    );
    expect(find.text('Signed in as owner@example.com.'), findsNothing);
  });

  testWidgets('forgot password validates email and calls reset endpoint', (tester) async {
    final fake = _FakeAuthService();
    await tester.pumpWidget(_wrapLogin(LoginScreen(authService: fake)));

    final forgotButton = find.text('Forgot password?');
    await tester.ensureVisible(forgotButton);
    await tester.pumpAndSettle();
    await tester.tap(forgotButton);
    await tester.pumpAndSettle();

    expect(find.text('Forgot your password?'), findsOneWidget);

    final sendButton = find.widgetWithText(FilledButton, 'Send reset link');
    await tester.ensureVisible(sendButton);
    await tester.pumpAndSettle();
    await tester.tap(sendButton);
    await tester.pumpAndSettle();

    expect(find.text('Enter your email address'), findsOneWidget);
    expect(fake.resetCalls, 0);

    await _enterTextVisible(
      tester,
      find.widgetWithText(TextFormField, 'Account email'),
      'owner@example.com',
    );
    await tester.ensureVisible(sendButton);
    await tester.pumpAndSettle();
    await tester.tap(sendButton);
    await tester.pumpAndSettle();

    expect(fake.resetCalls, 1);
    expect(fake.lastResetEmail, 'owner@example.com');
    expect(
      find.text('If an account exists for owner@example.com, a password reset link will be sent.'),
      findsOneWidget,
    );

    final backToLogin = find.text('Back to sign in');
    await tester.ensureVisible(backToLogin);
    await tester.pumpAndSettle();
    await tester.tap(backToLogin);
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets('Home Sign in opens login and back returns at 360px without overflow', (tester) async {
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const TrainTailApp());
    expect(tester.takeException(), isNull);

    final entryButton = find.widgetWithText(OutlinedButton, 'Sign in');
    await tester.ensureVisible(entryButton);
    await tester.pumpAndSettle();
    await tester.tap(entryButton);
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(tester.takeException(), isNull);

    final forgotButton = find.text('Forgot password?');
    await tester.ensureVisible(forgotButton);
    await tester.pumpAndSettle();
    await tester.tap(forgotButton);
    await tester.pumpAndSettle();

    expect(find.text('Forgot your password?'), findsOneWidget);
    expect(tester.takeException(), isNull);

    final backToLogin = find.text('Back to sign in');
    await tester.ensureVisible(backToLogin);
    await tester.pumpAndSettle();
    await tester.tap(backToLogin);
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.text('Training essentials'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
