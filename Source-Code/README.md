# Source-Code/

The **Train Tail** Flutter application lives here. All `flutter` commands run from this folder.

- Dart package name: `train_tail`
- Android application ID / namespace: `com.example.train_tail`
- Android app label: `Train Tail`
- Entry point: `lib/main.dart` -> `TrainTailApp` in `lib/app.dart`

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter run -d chrome --web-port=8080
flutter run            # Android device / emulator
flutter build apk --release
```

## Project configuration

| Area | Location |
|---|---|
| App shell & bottom navigation | `lib/app.dart` |
| Material 3 light/dark theme & responsive breakpoints | `lib/theme/app_theme.dart` |
| Reusable cards, badges, buttons & responsive grid | `lib/widgets/common_widgets.dart` |
| Treat-budget math & formatting | `lib/utils/treat_calculator.dart` |
| Home dashboard | `lib/screens/dashboard_screen.dart` |
| Training treat calculator (live) | `lib/screens/calculator_screen.dart` |
| Training history | `lib/screens/history_screen.dart` |
| Training guide | `lib/screens/guide_screen.dart` |
| Login & forgot-password page | `lib/screens/login_screen.dart` |
| Auth interface & default offline service | `lib/services/auth_service.dart` |
| Email & password validators | `lib/utils/auth_validators.dart` |
| Widget tests (nav + 360px phone overflow check) | `test/widget_test.dart` |
| Calculator unit tests | `test/treat_calculator_test.dart` |
| Auth validator unit tests | `test/auth_validators_test.dart` |
| Login widget & flow tests | `test/login_screen_test.dart` |

## Authentication

Train Tail is offline-first and does **not** ship with an authentication backend (`firebase_auth`, `supabase`, etc. are not dependencies). The Home header **Sign in** button opens `LoginScreen`, which validates email/password locally and delegates to an injectable `AuthService` (`lib/services/auth_service.dart`). Until a real provider is connected, `OfflineAuthService` returns a clear "not connected" message instead of faking sign-in. Plug in a provider by implementing `AuthService` and passing it to `LoginScreen(authService: ...)`.

Do not commit `android/local.properties` or build output (`.dart_tool/`, `build/`).
