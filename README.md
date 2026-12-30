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
- **Current scope:** Train Tail shell, design system, responsive layouts, live training-treat calculator (`lib/utils/treat_calculator.dart`), and a Login page (`lib/screens/login_screen.dart`, opened from the **Sign in** button in the Home header) are implemented. Offline saving (`SharedPreferences` history persistence, M3) and Settings (M6) are not implemented yet.
- **Login page & authentication status:**
  - Features: email field, password field with show/hide visibility toggle, inline **Forgot password?** view (email entry + reset action + back to sign-in), and `Form` validation (`lib/utils/auth_validators.dart`: email format/length and password length checks that block service calls until valid).
  - Input styling: `inputDecorationTheme` in `lib/theme/app_theme.dart` gives rounded 14px bordered inputs matching cards and buttons in light and dark themes; the login layout centers content at `maxWidth: 460` inside a `SingleChildScrollView` so it adapts to phones, tablets, and on-screen keyboards.
  - **Existing authentication check:** No authentication backend exists in this repo — `pubspec.yaml` has no `firebase_auth`, `supabase`, or HTTP auth dependency, and `lib/` had no auth code before this page.
  - **Service boundary (`lib/services/auth_service.dart`):** `LoginScreen` calls an injectable `AuthService` (`signInWithEmail`, `sendPasswordResetEmail`). The default `OfflineAuthService` never fakes a login or a sent reset email; it throws an `AuthException` explaining that no provider is connected and that training works offline. To connect a real backend, implement `AuthService` and pass it as `LoginScreen(authService: myAuthService)`.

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
