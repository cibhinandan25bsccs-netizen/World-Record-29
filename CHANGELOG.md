# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [a3cb2b5] - 2027-01-02 11:45:06 IST

- **Progression**: `5a7126d` --> `046c6b8` --> `a3cb2b5`
- **Old Commit Hash**: `5a7126d` (changelog commit: `046c6b8`)
- **New Commit Hash**: `a3cb2b5`
- **Timestamp (IST)**: `2027-01-02 11:45:06 IST`
- **Commit Message**: `feat(auth): add registration page with validation and sign-up service`

### Progression Summary
Added a Train Tail registration screen with name, email, password, and confirm password fields with independent visibility toggles and a back-to-sign-in flow.
Added name and confirm-password Form validation (including mismatch and password-change revalidation) that blocks auth calls until inputs are valid.
Connected registration to an injectable AuthService.signUpWithEmail interface; the default OfflineAuthService still reports honestly that no auth backend is connected.
Updated LoginScreen to open registration with the same AuthService, reused a shared StatusBanner, refreshed docs/tests, and Flutter tests could not be run because no SDK is installed.

### Keylogger Report
Checked setup/keylogger/Windows/logs/ for the latest session log; only .gitkeep is present and no .log files exist.
Because no keylogger log file was recorded, keystrokes could not be replayed or compared against this commit.
The commit contents were verified directly from git and contain only the registration screen, validators, AuthService updates, shared status banner, tests, and docs.
No secrets and no android/local.properties files were included in the staged commit.

---

## [5a7126d] - 2026-12-30 13:21:38 IST

- **Progression**: `0d4bb80` --> `daadc42` --> `5a7126d`
- **Old Commit Hash**: `0d4bb80` (changelog commit: `daadc42`)
- **New Commit Hash**: `5a7126d`
- **Timestamp (IST)**: `2026-12-30 13:21:38 IST`
- **Commit Message**: `feat(auth): add login page with validation and password reset flow`

### Progression Summary
Added a Train Tail login screen with email input, password show/hide toggle, and a forgot-password reset view.
Added email and password Form validation that blocks authentication calls until inputs pass validation.
Connected the form to an injectable AuthService interface; the default OfflineAuthService reports honestly that no auth backend is connected rather than faking sign-in.
Added Home header Sign in navigation, rounded input borders in the theme, validator and widget tests, and updated docs; Flutter tests could not be run locally because no SDK is installed.

### Keylogger Report
Checked setup/keylogger/Windows/logs/ for the latest session log; only .gitkeep is present and no .log files exist.
Because no keylogger log file was recorded, keystrokes could not be replayed or compared against this commit.
The commit contents were verified directly from git and contain only the login screen, validators, AuthService, tests, and docs updates.
No secrets and no android/local.properties files were included in the staged commit.

---

## [0d4bb80] - 2026-12-29 15:49:47 IST

- **Progression**: `c4aced2` --> `0d4bb80`
- **Old Commit Hash**: `c4aced2`
- **New Commit Hash**: `0d4bb80`
- **Timestamp (IST)**: `2026-12-29 15:49:47 IST`
- **Commit Message**: `chore(template): configure Common Template for Train Tail`

### Progression Summary
Configured the template for Train Tail with package train_tail, Android ID com.example.train_tail, and updated app labels and docs.
Built a warm caramel Material 3 light and dark theme with shared cards, buttons, badges, and typography helpers.
Made all four tabs responsive with adaptive grids, max-width containers, and flexible button bars, plus a live treat calculator.
Updated widget and calculator unit tests, but Flutter is not installed here so analyze and test could not be run locally.

### Keylogger Report
No .log file is present in setup/keylogger/Windows/logs/ (only .gitkeep is there).
Keylogger activity could not be compared against the staged changes in this commit.
No keystroke capture or active keylogger session is claimed for this checkpoint.

---

## [e30188f] - 2026-12-29 12:09:10 IST

- **Progression**: `66c7859` --> `d0e0a08` --> `e30188f`
- **Old Commit Hash**: `d0e0a08`
- **New Commit Hash**: `e30188f`
- **Timestamp (IST)**: `2026-12-29 12:09:10 IST`
- **Commit Message**: `feat(ui): add app shell and navigation`

### Progression Summary
Created the Flutter Android and web scaffold for the RainWater Calculator.
Added a Material 3 app shell with bottom navigation and light/dark theme foundations.
Captured the first working dashboard state and added a navigation widget test.

### Keylogger Report
No keylogger log file is currently available in setup/keylogger/Windows/logs/.
No keylogger activity could be compared with this M1 app-shell checkpoint.
The keylogger remains source-only and is not being reported as running or logging.

---

## [66c7859] - 2026-12-29 12:09:10 IST

- **Progression**: `050b375` --> `66c7859`
- **Old Commit Hash**: `050b375`
- **New Commit Hash**: `66c7859`
- **Timestamp (IST)**: `2026-12-29 12:09:10 IST`
- **Commit Message**: `docs: add RainWater Calculator implementation plan`

### Progression Summary
Defined the RainWater Calculator goal, screens, navigation, and offline persistence model.
Added milestones for the app shell, calculator, history, dashboard, guide, settings, and verification.
Recorded the target six screenshots and identified Flutter SDK and Android toolchain as setup risks.

### Keylogger Report
No keylogger log file is currently available in setup/keylogger/Windows/logs/.
No keylogger activity could be compared with this documentation-only checkpoint.
The keylogger remains source-only and is not being reported as running or logging.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
