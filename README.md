# Train Tail

**Train Tail** is an offline-first dog-training companion built with Flutter from the `Common-Template` scaffold (repository `World-Record-29`). It helps dog owners using positive reinforcement plan training-treat budgets, run short daily sessions, and review training progress without an account or network connection.

## Folder structure

| Folder | Purpose |
|---|---|
| `Source-Code/` | The Flutter app (`train_tail`, Android package `com.example.train_tail`). All `flutter` commands run from here. |
| `apk/` | Release `.apk` / `.aab` artifacts copied after release builds (not committed by default; see `apk/README.md`). |
| `assets/` | Documentation screenshots in `assets/screenshots/`. |
| `setup/` | Commit-progression agent (`.agents/`), `AGENTS.md`, `COMMIT_COMMAND.md`, and the Windows keylogger. |

## App configuration

- **App name:** Train Tail
- **Dart package:** `train_tail`
- **Android namespace / applicationId:** `com.example.train_tail`
- **Framework & dependencies:** Flutter, Material 3 via `material_ui` (`^1.14.0`), offline storage via `shared_preferences` (`^2.5.3`).
- **Design system:** Material 3 light + dark themes built in `Source-Code/lib/theme/app_theme.dart` with a warm caramel/leather seed (`#8A5A2B`), warm neutral backgrounds (`#F7F2EC` light / `#161210` dark), a tuned offline sans-serif `TextTheme`, 20-radius bordered cards (`elevation: 0`), 14-radius filled/outlined buttons, and 72px `NavigationBar` theming.
- **Reusable & responsive UI:** Shared components in `Source-Code/lib/widgets/common_widgets.dart` (`TrainTailPage`, `TrainTailCard`, `IconBadge`, `TagPill`, `PageHeader`, `SectionHeader`, `InfoCard`, `StatCard`, `ResponsiveGrid`, `ActionButtonBar`, `BulletPoint`). Layouts cap content width at `1060px`, adapt horizontal padding (20/28/32px), stack on phones (`<600px`), form multi-column grids on tablets/desktop, switch button bars between wrapped and full-width stacked at `<460px`, and use `Wrap` + `ListView` so text scaling never clips inside fixed-height cards.
- **Bottom navigation:** Home (`DashboardScreen`), Treats (`CalculatorScreen` — live training treat calculator), History (`HistoryScreen`), Guide (`GuideScreen`). `IndexedStack` preserves tab state, and every button navigates or updates state (no dead buttons).
- **Current scope:** Train Tail shell, design system, responsive layouts, live training-treat calculator (`lib/utils/treat_calculator.dart`), Login page (`lib/screens/login_screen.dart`, opened from **Sign in** in the Home header), and Registration page (`lib/screens/register_screen.dart`, opened from **Create account** on the Login page) are implemented. Offline saving (`SharedPreferences` history persistence, M3) and Settings (M6) are not implemented yet.
- **Login & Registration pages and authentication status:**
  - **Login features:** email field, password field with show/hide visibility toggle, inline **Forgot password?** view (email entry + reset action + back to sign-in), and **Create account** button that opens `RegisterScreen` with the same `AuthService` instance.
  - **Registration features:** name, email, password (show/hide toggle), and confirm password (independent show/hide toggle), cross-field confirmation that re-checks a non-empty confirm password when the password changes, and a **Back to sign in** button that pops back to Login.
  - **Validation:** `Form` + `TextFormField` validators in `lib/utils/auth_validators.dart` (`validateName` 2–80 trimmed chars, `validateEmail` format/length, `validatePassword` 8–128 chars, `validateConfirmPassword` non-empty and exact match) block `AuthService` calls until valid, then use `AutovalidateMode.onUserInteraction`.
  - **Shared UI & input styling:** `StatusBanner` in `lib/widgets/common_widgets.dart` renders error/success banners for both pages; `inputDecorationTheme` in `lib/theme/app_theme.dart` gives rounded 14px bordered inputs matching cards and buttons in light and dark themes; both screens center content at `maxWidth: 460` inside a `SingleChildScrollView` to adapt to phones, tablets, and on-screen keyboards.
  - **Existing authentication check:** No authentication backend exists in this repo — `pubspec.yaml` has no `firebase_auth`, `supabase`, or HTTP auth dependency.
  - **Service boundary (`lib/services/auth_service.dart`):** `LoginScreen` and `RegisterScreen` call an injectable `AuthService` (`signInWithEmail`, `signUpWithEmail`, `sendPasswordResetEmail`). Registration passes `name`, `email`, and `password` to `signUpWithEmail` and receives an `AuthUser` (`uid`, `email`, optional `displayName`). The default `OfflineAuthService` never fakes a login, registration, or sent reset email; it throws an `AuthException` explaining that no provider is connected and that training works offline. To connect a real backend, implement `AuthService` and pass it as `LoginScreen(authService: myAuthService)` (it automatically flows into `RegisterScreen` via **Create account**).

## Run locally

Requires Flutter `>=3.47.0` / Dart `^3.14.3` (see `Source-Code/pubspec.lock`).

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter run -d chrome --web-port=8080   # quick web preview
flutter run                             # Android device / emulator (requires adb)
```

> **Environment note:** `flutter` and `adb` were not available on `PATH` on this machine when Train Tail was configured, so `flutter analyze` and `flutter test` have not been run yet. `assets/screenshots/01-app-shell.png` is still the previous RainWater shell capture and must be re-captured from Train Tail once Flutter is available.

## Commit workflow

Every commit follows `setup/AGENTS.md` and the `commit-progression-changelog-builder` skill (wired in `opencode.json`):

1. Commit the already-staged files with your chosen commit message.
2. Prepend a progression entry to `CHANGELOG.md` and commit it separately as `docs(changelog): record progression for <hash>`.
3. Push both commits to `origin`. Never force-push, and never commit secrets or `android/local.properties`.
