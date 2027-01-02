import 'dart:ui' show Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:train_tail/app.dart';
import 'package:train_tail/screens/login_screen.dart';
import 'package:train_tail/screens/register_screen.dart';
import 'package:train_tail/services/auth_service.dart';
import 'package:train_tail/theme/app_theme.dart';

class _FakeAuthService implements AuthService {
  int signUpCalls = 0;
  String? lastName;
  String? lastEmail;
  String? lastPassword;
  Object? signUpError;

  @override
  Future<AuthUser> signInWithEmail({
    required String email,
    required String password,
  }) async {
    return AuthUser(uid: 'fake-uid', email: email);
  }

  @override
  Future<AuthUser> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  }) async {
    signUpCalls++;
    lastName = name;
    lastEmail = email;
    lastPassword = password;
    final error = signUpError;
    if (error != null) throw error;
    return AuthUser(uid: 'fake-new-uid', email: email, displayName: name);
  }

  @override
  Future<void> sendPasswordResetEmail({required String email}) async {}
}

Widget _wrap(Widget child) {
  return MaterialApp(theme: AppTheme.light, home: child);
}

Future<void> _enterTextVisible(WidgetTester tester, Finder field, String text) async {
  await tester.ensureVisible(field);
  await tester.pumpAndSettle();
  await tester.enterText(field, text);
  await tester.pumpAndSettle();
}

Future<void> _tapVisible(WidgetTester tester, Finder target) async {
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
  await tester.tap(target);
  await tester.pumpAndSettle();
}

Finder get _createAccountButton => find.widgetWithText(FilledButton, 'Create account');

Future<void> _fillValidForm(
  WidgetTester tester, {
  String name = 'Alex Rivera',
  String email = 'owner@example.com',
  String password = 'paws2026!',
  String confirm = 'paws2026!',
}) async {
  await _enterTextVisible(tester, find.widgetWithText(TextFormField, 'Name'), name);
  await _enterTextVisible(tester, find.widgetWithText(TextFormField, 'Email'), email);
  await _enterTextVisible(tester, find.widgetWithText(TextFormField, 'Password'), password);
  await _enterTextVisible(
    tester,
    find.widgetWithText(TextFormField, 'Confirm password'),
    confirm,
  );
}

void main() {
  testWidgets('renders name, email, password and confirm password fields', (tester) async {
    await tester.pumpWidget(_wrap(RegisterScreen(authService: _FakeAuthService())));

    expect(find.widgetWithText(TextFormField, 'Name'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, 'Email'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, 'Password'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, 'Confirm password'), findsOneWidget);
  });

  testWidgets('password and confirm password visibility toggle independently', (tester) async {
    await tester.pumpWidget(_wrap(RegisterScreen(authService: _FakeAuthService())));

    final passwordField = find.widgetWithText(TextFormField, 'Password');
    final confirmField = find.widgetWithText(TextFormField, 'Confirm password');
    final passwordInner = find.descendant(of: passwordField, matching: find.byType(TextField));
    final confirmInner = find.descendant(of: confirmField, matching: find.byType(TextField));

    expect(tester.widget<TextField>(passwordInner).obscureText, isTrue);
    expect(tester.widget<TextField>(confirmInner).obscureText, isTrue);

    await _tapVisible(tester, find.byTooltip('Show password'));
    expect(tester.widget<TextField>(passwordInner).obscureText, isFalse);
    expect(tester.widget<TextField>(confirmInner).obscureText, isTrue);

    await _tapVisible(tester, find.byTooltip('Show confirm password'));
    expect(tester.widget<TextField>(passwordInner).obscureText, isFalse);
    expect(tester.widget<TextField>(confirmInner).obscureText, isFalse);

    await _tapVisible(tester, find.byTooltip('Hide password'));
    await _tapVisible(tester, find.byTooltip('Hide confirm password'));
    expect(tester.widget<TextField>(passwordInner).obscureText, isTrue);
    expect(tester.widget<TextField>(confirmInner).obscureText, isTrue);
  });

  testWidgets('empty fields show validation errors without calling signUpWithEmail', (tester) async {
    final fake = _FakeAuthService();
    await tester.pumpWidget(_wrap(RegisterScreen(authService: fake)));

    await _tapVisible(tester, _createAccountButton);

    expect(find.text('Enter your name'), findsOneWidget);
    expect(find.text('Enter your email address'), findsOneWidget);
    expect(find.text('Enter your password'), findsOneWidget);
    expect(find.text('Confirm your password'), findsOneWidget);
    expect(fake.signUpCalls, 0);
  });

  testWidgets('invalid name, email, short password and mismatch are rejected', (tester) async {
    final fake = _FakeAuthService();
    await tester.pumpWidget(_wrap(RegisterScreen(authService: fake)));

    await _fillValidForm(tester, name: 'A', email: 'bad-email', password: 'short', confirm: 'other');
    await _tapVisible(tester, _createAccountButton);

    expect(find.text('Name must be at least 2 characters'), findsOneWidget);
    expect(find.text('Enter a valid email address'), findsOneWidget);
    expect(find.text('Password must be at least 8 characters'), findsOneWidget);
    expect(find.text('Passwords do not match'), findsOneWidget);
    expect(fake.signUpCalls, 0);
  });

  testWidgets('mismatching confirm password blocks signUpWithEmail', (tester) async {
    final fake = _FakeAuthService();
    await tester.pumpWidget(_wrap(RegisterScreen(authService: fake)));

    await _fillValidForm(tester, password: 'password123', confirm: 'password124');
    await _tapVisible(tester, _createAccountButton);

    expect(find.text('Passwords do not match'), findsOneWidget);
    expect(fake.signUpCalls, 0);
  });

  testWidgets('changing password revalidates a non-empty confirm password field', (tester) async {
    final fake = _FakeAuthService();
    await tester.pumpWidget(_wrap(RegisterScreen(authService: fake)));

    await _fillValidForm(tester, password: 'password123', confirm: 'password123');
    await _tapVisible(tester, _createAccountButton);
    expect(fake.signUpCalls, 1);
    expect(find.text('Account created for owner@example.com.'), findsOneWidget);

    await _enterTextVisible(
      tester,
      find.widgetWithText(TextFormField, 'Password'),
      'password999',
    );

    expect(find.text('Passwords do not match'), findsOneWidget);
  });

  testWidgets('valid input calls signUpWithEmail and notifies onRegistered', (tester) async {
    final fake = _FakeAuthService();
    AuthUser? registeredUser;
    await tester.pumpWidget(
      _wrap(
        RegisterScreen(
          authService: fake,
          onRegistered: (user) => registeredUser = user,
        ),
      ),
    );

    await _fillValidForm(tester, name: '  Alex Rivera  ', email: '  owner@example.com  ');
    await _tapVisible(tester, _createAccountButton);

    expect(fake.signUpCalls, 1);
    expect(fake.lastName, 'Alex Rivera');
    expect(fake.lastEmail, 'owner@example.com');
    expect(fake.lastPassword, 'paws2026!');
    expect(registeredUser, isNotNull);
    expect(registeredUser!.displayName, 'Alex Rivera');
    expect(registeredUser!.email, 'owner@example.com');
    expect(find.text('Account created for owner@example.com.'), findsOneWidget);
  });

  testWidgets('AuthException shows error banner and never shows success', (tester) async {
    final fake = _FakeAuthService()
      ..signUpError = const AuthException('An account already exists for this email.');
    await tester.pumpWidget(_wrap(RegisterScreen(authService: fake)));

    await _fillValidForm(tester);
    await _tapVisible(tester, _createAccountButton);

    expect(fake.signUpCalls, 1);
    expect(find.text('An account already exists for this email.'), findsOneWidget);
    expect(find.text('Account created for owner@example.com.'), findsNothing);
  });

  testWidgets('default OfflineAuthService reports registration is not connected honestly', (tester) async {
    await tester.pumpWidget(_wrap(const RegisterScreen()));

    await _fillValidForm(tester);
    await _tapVisible(tester, _createAccountButton);

    expect(
      find.text(
        'Account registration is not connected in this offline build. All training tools work offline without an account.',
      ),
      findsOneWidget,
    );
    expect(find.text('Account created for owner@example.com.'), findsNothing);
  });

  testWidgets('Login Create account opens RegisterScreen with same authService and returns', (tester) async {
    final fake = _FakeAuthService();
    await tester.pumpWidget(_wrap(LoginScreen(authService: fake)));

    await _tapVisible(tester, find.widgetWithText(OutlinedButton, 'Create account'));

    expect(find.text('Create your account'), findsOneWidget);
    expect(find.text('Registration'), findsOneWidget);
    final registerWidget = tester.widget<RegisterScreen>(find.byType(RegisterScreen));
    expect(identical(registerWidget.authService, fake), isTrue);

    await _tapVisible(tester, find.widgetWithText(OutlinedButton, 'Back to sign in'));

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.byType(RegisterScreen), findsNothing);
  });

  testWidgets('Home to Login to Registration works at 360px without overflow and pops back', (tester) async {
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const TrainTailApp());
    expect(tester.takeException(), isNull);

    await _tapVisible(tester, find.widgetWithText(OutlinedButton, 'Sign in'));
    expect(find.text('Welcome back'), findsOneWidget);

    await _tapVisible(tester, find.widgetWithText(OutlinedButton, 'Create account'));
    expect(find.text('Create your account'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await _tapVisible(tester, _createAccountButton);
    expect(find.text('Enter your name'), findsOneWidget);
    expect(find.text('Confirm your password'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await _tapVisible(tester, find.widgetWithText(OutlinedButton, 'Back to sign in'));
    expect(find.text('Welcome back'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Training essentials'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
