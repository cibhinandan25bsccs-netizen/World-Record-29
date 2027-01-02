# Train Tail Implementation Plan

## Goal

**Statement:** Train Tail is an offline-first dog-training companion for dog owners using positive reinforcement. It helps plan short training sessions, estimate daily training-treat budgets, and track command practice without an account or network connection.

**Outcome:** When opened, Train Tail presents a warm Material 3 dashboard with the dog's daily training focus, quick access to the training-treat calculator, recent saved history, and a practical positive-reinforcement guide, with consistent light and dark themes.

## Screens

- **Dashboard** (`DashboardScreen`, `dashboard_screen.dart`): daily training focus, latest saved treat plan summary, quick action to open the calculator, and helpful empty state.
- **Training Treat Calculator** (`CalculatorScreen`, `calculator_screen.dart`): dog weight or daily calories, treat share (default 10%), kcal per treat, and sessions per day with validation and formatted per-day / per-session treat counts.
- **History** (`HistoryScreen`, `history_screen.dart`): saved treat plans and training session logs with date, summary, and delete support.
- **Guide** (`GuideScreen`, `guide_screen.dart`): positive-reinforcement tips, session-length guidance, and the 10% treat-budget reference.
- **Settings** (planned `SettingsScreen`, `settings_screen.dart` in M6): theme mode selection, units preference (kg/lb), default treat-share preference, data reset, and app information.
- **Login / Account** (`LoginScreen`, `login_screen.dart`, added): opened from the Home header **Sign in** action without gating offline usage. Includes email and password fields, show/hide password toggle, inline forgot-password reset view, a **Create account** button opening registration, `Form` validation (`lib/utils/auth_validators.dart`), and an injectable `AuthService` (`lib/services/auth_service.dart`). No auth provider is configured in this repo yet; `OfflineAuthService` reports that honestly instead of simulating a login.
- **Registration** (`RegisterScreen`, `register_screen.dart`, added): reached from **Create account** on `LoginScreen` (sharing its `AuthService`). Collects name, email, password, and confirm password with independent password visibility toggles, live confirm-password revalidation on password changes, `Form` validation (`validateName`, `validateEmail`, `validatePassword`, `validateConfirmPassword`), and delegates to `AuthService.signUpWithEmail`. `OfflineAuthService` reports that registration is not connected offline rather than creating a fake account.

## Bottom Navigation

- Home (`Icons.home`) -> Dashboard
- Treats (`Icons.calculate`) -> Training Treat Calculator
- History (`Icons.history`) -> History
- Guide (`Icons.menu_book`) -> Guide

Settings is reached from the Dashboard/AppBar in M6 so the existing four-destination bottom navigation stays unchanged.

## Data Model and Offline Persistence

- `TreatPlan` stores id, label (plan or dog name), dogWeightKg, dailyCalories, treatSharePercent (default 10.0), kcalPerTreat, sessionsPerDay, computed dailyTreatKcal, treatsPerDay, treatsPerSession, and createdAt.
- `TrainingSession` (optional session log, M3+) stores id, commandCue, durationMinutes, treatsGiven, successPercent, notes, and createdAt.
- `AppPreferences` stores theme mode, weight unit preference (kg/lb), and default treat-share percentage.
- Persist records and preferences locally with `shared_preferences` (`^2.5.3`, already in `pubspec.yaml`) using JSON encoding via `dart:convert`; no login, backend, or network dependency.

## Theme and Folder Structure

- Material 3 via `package:material_ui/material_ui.dart` (`^1.14.0`), light + dark `ThemeData` from a warm caramel/leather seed `Color(0xFF8A5A2B)` with warm neutral scaffolds (`#F7F2EC` / `#161210`), 20-radius bordered cards (`elevation: 0`), 14-radius filled/outlined buttons, and a tuned platform sans-serif `TextTheme` (fully offline, no font downloads). (Implemented in `lib/theme/app_theme.dart`.)
- Shared design components live in `lib/widgets/common_widgets.dart`; responsive grids use `LayoutBuilder` + `Wrap` (no fixed-height grid tiles to overflow under text scaling) and content is capped at `1060px` with adaptive horizontal padding.
- Existing folder layout under `Source-Code/` and `lib/` is preserved:
  - `lib/main.dart` (exists): app startup and `TrainTailApp` binding.
  - `lib/app.dart` (exists): root `MaterialApp`, theme binding, and bottom navigation shell.
  - `lib/screens/` (exists): `dashboard_screen.dart`, `calculator_screen.dart`, `history_screen.dart`, `guide_screen.dart` (plus `settings_screen.dart` added inside `lib/screens/` in M6).
  - `lib/theme/` (exists): `app_theme.dart` light/dark themes and seed color.
  - `lib/models/` (planned M3): `TreatPlan`, `TrainingSession`, and `AppPreferences` JSON models.
  - `lib/services/` (`auth_service.dart` exists; `SharedPreferences` persistence service planned in M3).
  - `lib/providers/` (planned M3/M4): `ChangeNotifier` controllers exposed with Flutter's built-in `ListenableBuilder` (no extra state-management dependency).
  - `lib/widgets/` (planned M2+): reusable result cards and numeric input fields.
  - `lib/utils/` (planned M2): treat-budget calculation and kg/lb formatting helpers.
- `test/` (exists): widget tests and unit tests for calculation, formatting, and persistence logic.

## Milestones

| Milestone | Deliverable |
|---|---|
| M1 | Train Tail app shell, bottom navigation, warm Material 3 light/dark design system, responsive shared widgets, package IDs, and navigation/responsive widget tests. (Implemented in code; awaiting Flutter SDK to analyze/test/capture.) |
| M2 | Training-treat calculation helpers (`lib/utils/treat_calculator.dart`: 10% calorie budget, treats per day and per session) and interactive responsive `CalculatorScreen` (sliders, treat-size and session chips, reset, guide link) with unit tests. (Implemented in code; awaiting Flutter SDK to analyze/test/capture. Persistence/save actions arrive in M3.) |
| M3 | Offline `SharedPreferences` persistence, `TreatPlan` model/service, save and delete actions, and populated `HistoryScreen`. |
| M4 | `DashboardScreen` wired to latest saved plan, daily focus summary, quick action, and useful empty state. |
| M5 | `GuideScreen` with positive-reinforcement tips, session-length guidance, and treat-budget reference cards. |
| M6 | `SettingsScreen` (theme mode, kg/lb units, default treat share, reset data, app info), polish, and release verification. |

## Screenshots

- M1 -> `assets/screenshots/01-app-shell.png` (re-capture required: current file is the previous RainWater shell, captured before reconfiguration)
- M2 -> `assets/screenshots/02-treat-calculator.png`
- M3 -> `assets/screenshots/03-history.png`
- M4 -> `assets/screenshots/04-dashboard.png`
- M5 -> `assets/screenshots/05-guide.png`
- M6 -> `assets/screenshots/06-settings.png`

## Verification

- Run `flutter pub get`, `flutter analyze` (target 0 errors), and `flutter test` (all passing) after every milestone and paste real output.
- Add focused unit/widget tests for treat-budget math, unit formatting, `SharedPreferences` JSON persistence, and navigation behavior.
- Capture real Chrome screenshots via `flutter run -d chrome --web-port=8080` per milestone; never fabricate screenshots or reuse old app images.
- At the end, run `flutter build apk --release` and `flutter build appbundle --release` and copy artifacts to `apk/train-tail-1.0.0.apk` and `apk/train-tail-1.0.0.aab` (report sizes; do not commit binaries unless asked).

## Risks and Open Questions

- `flutter` and `adb` were not on `PATH` during configuration (Step 1 audit), and no SDK installs were found in common locations. `flutter pub get`, `flutter analyze`, `flutter test`, Chrome runs, screenshots, and APK/AAB builds must wait until Flutter `>=3.47.0` and Android platform-tools are installed and on `PATH`.
- `pubspec.lock` requires Dart `>=3.14.3 <4.0.0` and Flutter `>=3.47.0` (because of `material_ui ^1.14.0`); older Flutter SDKs will not satisfy the lockfile.
- Android release builds currently use debug signing (`android/app/build.gradle.kts`); a production keystore is needed before store distribution.
- Treat-share percentages and calorie estimates are general guidelines, not veterinary prescriptions; the UI will label results as planning estimates and suggest consulting a veterinarian for specific diets.
- `LoginScreen` and `RegisterScreen` are ready for real credentials, but there is no authentication backend in the project today. Choosing and wiring a provider (e.g., Firebase Auth or Supabase Auth, including `pubspec` dependencies and platform setup, and implementing `signUpWithEmail` plus any display-name profile update) requires an explicit product decision; passwords must never be stored in plain `shared_preferences`.
