# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [2faec0b] - 2026-12-31 12:43:00 IST

- **Progression**: `a014019` --> `46d4724` --> `2faec0b`
- **Old Commit Hash**: `a014019`
- **New Commit Hash**: `2faec0b`
- **Timestamp (IST)**: `2026-12-31 12:43:00 IST`
- **Commit Message**: `fix(android): reference @color/workora_primary in launch_background.xml`

### Progression Summary
Fixed the Android resource linking failure in `processReleaseResources` where raw hex `#FF1565C0` was used directly in `android:drawable`.
Added `Source-Code/android/app/src/main/res/values/colors.xml` defining `workora_primary` (`#FF1565C0`) and updated both `launch_background.xml` and `drawable-v21/launch_background.xml` to reference `@color/workora_primary`.
Tagged `v1.0.1` and pushed to re-trigger the GitHub Actions APK/AAB release build.

### Keylogger Report
The newest session log in `setup/keylogger/Windows/logs/` is `2026-12-31__12-00-00.log`.
Raw `.log` files remain untracked and excluded from the commit.
Dart compilation and icon tree-shaking already passed in the previous GitHub Actions run (`8492 bytes`).

---

## [a014019] - 2026-12-31 12:35:00 IST

- **Progression**: `199fdd5` --> `931286a` --> `a014019`
- **Old Commit Hash**: `199fdd5`
- **New Commit Hash**: `a014019`
- **Timestamp (IST)**: `2026-12-31 12:35:00 IST`
- **Commit Message**: `ci(release): add GitHub Actions workflow to build and release Workora APK and AAB`

### Progression Summary
Added `.github/workflows/release-apk.yml` using Java 17, `subosito/flutter-action@v2`, and `softprops/action-gh-release@v2` to build `workora-1.0.0.apk` and `workora-1.0.0.aab` on GitHub Actions and publish them as a GitHub Release on `v*` tags (or via manual `workflow_dispatch`).
Tagged `v1.0.0` and pushed both `main` and `v1.0.0` to trigger the cloud release build because `flutter` is not available locally on PATH in this shell.

### Keylogger Report
The newest session log in `setup/keylogger/Windows/logs/` is `2026-12-31__12-00-00.log`.
Raw `.log` files remain untracked and excluded from the commit.
Check GitHub Actions and Releases on `praneeth18-codes/workora2` for the generated APK and AAB binaries.

---

## [199fdd5] - 2026-12-31 12:33:00 IST

- **Progression**: `659ab2e` --> `b52ac77` --> `eb0f55c` --> `199fdd5`
- **Old Commit Hash**: `659ab2e`
- **New Commit Hash**: `199fdd5`
- **Timestamp (IST)**: `2026-12-31 12:33:00 IST`
- **Commit Message**: `docs(verify): add FINAL_REPORT.md verifying all 25 checkpoints and commit hashes`

### Progression Summary
Commit `eb0f55c` replaced the template `README.md` with a comprehensive Workora README covering features, technologies, offline-first architecture, full folder structure, screenshot status, installation/build steps, testing results, and educational disclaimer.
Commit `199fdd5` added `FINAL_REPORT.md` mapping all 25 checkpoints to their actual git commit hashes and honest tool/build/screenshot status.
This final changelog commit completes the 44-commit repository progression pushed to `origin/main`.

### Keylogger Report
The newest session log in `setup/keylogger/Windows/logs/` is `2026-12-31__12-00-00.log` (2,805 bytes, updated at 12:31:31 IST).
It grew from 2,307 bytes to 2,805 bytes while requesting the final README, 25-checkpoint verification, and final push.
Raw `.log` files remain untracked and excluded from the commit.
`flutter`, `adb`, and `python` remained unavailable on PATH; all limitations are documented plainly in `FINAL_REPORT.md`.

---

## [659ab2e] - 2026-12-31 12:28:00 IST

- **Progression**: `9e2fa71` --> `128ead8` --> `89f5467` --> `659ab2e`
- **Old Commit Hash**: `9e2fa71`
- **New Commit Hash**: `659ab2e`
- **Timestamp (IST)**: `2026-12-31 12:28:00 IST`
- **Commit Message**: `chore(release): add PowerShell helper script for Workora APK and AAB builds`

### Progression Summary
Commit `89f5467` updated `apk/README.md` with Workora `1.0.0` (`com.example.workora`) APK/AAB build commands, ADB installation instructions, sideloading steps, and Play Console upload guidance.
Commit `659ab2e` added `setup/build_release.ps1` to automate `flutter analyze`, `flutter test`, `flutter build apk --release`, `flutter build appbundle --release`, copy artifacts to `apk/workora-1.0.0.apk` and `apk/workora-1.0.0.aab`, and print actual sizes.
No `.apk` or `.aab` binaries were generated or fabricated because `flutter` is not recognized on PATH in this shell.

### Keylogger Report
The newest session log in `setup/keylogger/Windows/logs/` is `2026-12-31__12-00-00.log` (2,307 bytes, updated at 12:26:47 IST).
It grew from 1,987 bytes to 2,307 bytes while requesting the release APK/AAB build and installation instructions.
Raw `.log` files remain untracked and excluded from the commit.
Both `apk/workora-1.0.0.apk` and `apk/workora-1.0.0.aab` remain pending a local machine shell with `flutter` on PATH.

---

## [9e2fa71] - 2026-12-31 12:23:00 IST

- **Progression**: `1e3c7c5` --> `d6c9ba7` --> `f701521` --> `9e2fa71`
- **Old Commit Hash**: `1e3c7c5`
- **New Commit Hash**: `9e2fa71`
- **Timestamp (IST)**: `2026-12-31 12:23:00 IST`
- **Commit Message**: `docs(screenshots): document 6 Workora screenshot targets and capture commands`

### Progression Summary
Commit `f701521` added `VERIFICATION.md` confirming zero network/HTTP calls exist in `Source-Code/lib/` and honestly recording that all 6 Chrome screenshots could not be captured (`screenshot not captured`) because `flutter` is not recognized on PATH in this shell.
Commit `9e2fa71` updated `assets/README.md` with the 6 target Workora screenshot filenames (`01-home.png` through `06-settings.png`), branding asset reference, and PowerShell Chrome capture commands.
No screenshots were fabricated or copied from older template images.

### Keylogger Report
The newest session log in `setup/keylogger/Windows/logs/` is `2026-12-31__12-00-00.log` (1,987 bytes, updated at 12:22:04 IST).
It grew from 1,610 bytes to 1,987 bytes while requesting the Chrome run, offline verification, and 6 screenshots.
Raw `.log` files remain untracked and excluded from the commit.
`flutter run -d chrome --web-port=8080` could not be executed because `flutter` is unavailable on PATH.

---

## [1e3c7c5] - 2026-12-31 12:19:00 IST

- **Progression**: `98f3670` --> `1b6c076` --> `b933183` --> `6e654d5` --> `1e3c7c5`
- **Old Commit Hash**: `98f3670`
- **New Commit Hash**: `1e3c7c5`
- **Timestamp (IST)**: `2026-12-31 12:19:00 IST`
- **Commit Message**: `refactor(quality): delegate BookmarkStorageService to OfflineStorageRepository and guard empty quizzes`

### Progression Summary
Commit `b933183` fixed the broken `test/widget_test.dart` (which still referenced `rainwater_calculator`/`RainWaterApp`) and added `test/workora_flow_test.dart` testing 4-tab navigation, quiz answer-selection guards, bookmark persistence, and offline progress/XP/streak tracking.
Commit `6e654d5` removed stale template screens (`calculator_screen.dart`, `dashboard_screen.dart`, `guide_screen.dart`, `history_screen.dart`) and the duplicate `com/example/rainwater_calculator/MainActivity.kt`.
Commit `1e3c7c5` refactored `BookmarkStorageService` to delegate to `OfflineStorageRepository` for unified error handling and added an empty-questions guard in `QuizPlayScreen`.
`flutter analyze` and `flutter test` could not be executed because `flutter` is not recognized on PATH in this shell.

### Keylogger Report
The newest session log in `setup/keylogger/Windows/logs/` is `2026-12-31__12-00-00.log` (1,610 bytes, updated at 12:17:35 IST).
It grew from 1,105 bytes to 1,610 bytes while requesting testing, bug fixes, and quality improvements.
Raw `.log` files remain untracked and excluded from the commit.
Stale template files were caught and fixed via static source inspection while `flutter` remains unavailable on PATH.

---

## [98f3670] - 2026-12-31 12:15:00 IST

- **Progression**: `409a16a` --> `1da2b56` --> `d39d32b` --> `07993cf` --> `98f3670`
- **Old Commit Hash**: `409a16a`
- **New Commit Hash**: `98f3670`
- **Timestamp (IST)**: `2026-12-31 12:15:00 IST`
- **Commit Message**: `test(branding): add AppIdentity, WorkoraLogo, and WorkoraSplashScreen tests`

### Progression Summary
Commit `d39d32b` created the original Workora emblem (`assets/branding/workora_logo.svg`), in-app vector `WorkoraLogo` widget, animated `WorkoraSplashScreen`, and Android vector launcher drawable (`workora_launcher_foreground.xml`).
Commit `07993cf` added `AppIdentity` (`Workora`, `com.example.workora`, `1.0.0`), fixed `main.dart` to launch `WorkoraApp()`, and updated `AndroidManifest.xml`, Android launch splash drawables (`launch_background.xml` / `v21`), `web/manifest.json`, and `web/index.html`.
Commit `98f3670` added unit and widget tests in `branding_identity_test.dart` covering `AppIdentity`, `WorkoraLogo`, and `WorkoraSplashScreen`.

### Keylogger Report
The newest session log in `setup/keylogger/Windows/logs/` is `2026-12-31__12-00-00.log` (1,105 bytes, updated at 12:13:08 IST).
It grew from 736 bytes to 1,105 bytes while requesting the 3-commit Workora branding, icon, splash, and identity update.
Raw `.log` files remain untracked and excluded from the commit.
`flutter test` was not run because `flutter` is unavailable on PATH in this shell.

---

## [409a16a] - 2026-12-31 12:11:00 IST

- **Progression**: `6056cd9` --> `c63ab98` --> `b97775c` --> `a6cede5` --> `409a16a`
- **Old Commit Hash**: `6056cd9`
- **New Commit Hash**: `409a16a`
- **Timestamp (IST)**: `2026-12-31 12:11:00 IST`
- **Commit Message**: `test(ui): add responsive layout, accessibility, and overflow widget tests`

### Progression Summary
Commit `b97775c` added `WorkoraBreakpoints`, `WorkoraFadeSlideIn`, adaptive `NavigationBar` (mobile) / `NavigationRail` (tablet & web) with `AnimatedSwitcher`, and narrow-screen stacking overflow fixes on `HomeScreen`.
Commit `a6cede5` refined readable typography (`height`, `letterSpacing`, `fontSize`), enforced 48dp minimum touch targets on buttons and icon buttons, added `NavigationRailThemeData`, and added `Semantics` labels/overflow guards across `LearnScreen`, `QuizScreen`, and `ReferenceScreen`.
Commit `409a16a` added `responsive_accessibility_test.dart` covering mobile/tablet/web breakpoints, adaptive navigation switching, `1.4x` text scale overflow resilience, semantic labels, and 48dp touch targets.

### Keylogger Report
The newest session log in `setup/keylogger/Windows/logs/` is `2026-12-31__12-00-00.log` (736 bytes, updated at 12:09:06 IST).
It grew from 417 bytes to 736 bytes while requesting the 3-commit responsive UI, accessibility, and testing upgrade.
Raw `.log` files remain untracked and excluded from the commit.
`flutter test` was not run because `flutter` is unavailable on PATH in this shell.

---

## [6056cd9] - 2026-12-31 12:06:00 IST

- **Progression**: `b266220` --> `10b724f` --> `4f984e7` --> `2d11143` --> `6056cd9`
- **Old Commit Hash**: `b266220`
- **New Commit Hash**: `6056cd9`
- **Timestamp (IST)**: `2026-12-31 12:06:00 IST`
- **Commit Message**: `test(settings): add widget and persistence tests for SettingsScreen`

### Progression Summary
Commit `4f984e7` extended `AppSettings` with `dailyGoalTopics` and `notificationsEnabled` and created `SettingsScreen` with Light/Dark/System theme selector, font size slider, daily learning goal chips, notifications toggle, and local data reset confirmation.
Commit `2d11143` lifted offline state into `WorkoraApp` (`app.dart`) so theme mode and font scaling apply live across the app, added a Settings button to the AppBar, and wired local data reset.
Commit `6056cd9` added widget and offline persistence tests in `settings_screen_test.dart`.

### Keylogger Report
The newest session log in `setup/keylogger/Windows/logs/` is `2026-12-31__12-00-00.log` (417 bytes, updated at 12:04:28 IST).
It grew from 104 bytes to 417 bytes while requesting the 3-commit Workora Settings upgrade.
Raw `.log` files remain untracked and excluded from the commit.
`flutter test` was not run because `flutter` is unavailable on PATH in this shell.

---

## [b266220] - 2026-12-31 12:02:00 IST

- **Progression**: `0e1bc5e` --> `bdf6d7b` --> `a1429d5` --> `065a43d` --> `b266220`
- **Old Commit Hash**: `0e1bc5e`
- **New Commit Hash**: `b266220`
- **Timestamp (IST)**: `2026-12-31 12:02:00 IST`
- **Commit Message**: `test(reference): add widget tests for search, filters, examples, and topic navigation`

### Progression Summary
Commit `a1429d5` implemented the offline-accessible searchable `ReferenceScreen` with official government citations and wired it into `app.dart`.
Commit `065a43d` enhanced `ReferenceScreen` with category filter chips, practical workplace examples, related topic `ActionChip` links opening `TopicDetailScreen`, a no-results card with clear controls, and an educational disclaimer.
Commit `b266220` added widget tests in `reference_screen_test.dart` covering offline indicators, search, category filtering, empty states, and related topic navigation.

### Keylogger Report
The newest session logs in `setup/keylogger/Windows/logs/` are `2026-12-31__11-00-15.log` (2,973 bytes, updated at 11:59:59 IST) and `2026-12-31__12-00-00.log` (104 bytes, started at 12:00:44 IST).
They cover the transition from the previous gamification push to requesting the 3-commit Reference screen upgrade.
Raw `.log` files remain untracked and excluded from the commit.
`flutter test` was not run because `flutter` is unavailable on PATH in this shell.

---

## [0e1bc5e] - 2026-12-31 11:53:30 IST

- **Progression**: `905e2e7` --> `0db61a6` --> `0e1bc5e`
- **Old Commit Hash**: `905e2e7`
- **New Commit Hash**: `0e1bc5e`
- **Timestamp (IST)**: `2026-12-31 11:53:30 IST`
- **Commit Message**: `feat(progress): add XP points, achievement badges, daily streaks, and Home dashboard stats`

### Progression Summary
Added `AchievementBadge` and `WorkoraBadges` catalog (`First Step`, `Quiz Starter`, `3-Day Streak`, `Rights Explorer`).
Extended `LearningProgress` with `xpPoints`, `currentStreak`, `longestStreak`, `lastActiveDate`, `earnedBadgeIds`, `level`, and `levelProgress`.
Updated `OfflineStorageRepository` to award XP, maintain daily streaks, and unlock achievement badges automatically on topic completion and quiz completion.
Updated `HomeScreen` to display XP/level, daily streaks, learning progress, and badges, and added unit/widget tests in `gamification_test.dart`.

### Keylogger Report
The newest session log in `setup/keylogger/Windows/logs/` is `2026-12-31__11-00-15.log` (2,750 bytes, updated at 11:52:57 IST).
It grew from 2,545 bytes to 2,750 bytes while requesting and committing the XP, badges, and daily streak features.
Raw `.log` files remain untracked and excluded from the commit.
`flutter test` was not run because `flutter` is unavailable on PATH in this shell.

---

## [905e2e7] - 2026-12-31 11:42:00 IST

- **Progression**: `04878f0` --> `94f9d5d` --> `905e2e7`
- **Old Commit Hash**: `04878f0`
- **New Commit Hash**: `905e2e7`
- **Timestamp (IST)**: `2026-12-31 11:42:00 IST`
- **Commit Message**: `feat(quiz): add QuizResultsScreen with answer review, topic links, retry, and scoring tests`

### Progression Summary
Created `QuizResultsScreen` displaying the score summary, percentage, progress bar, retry/done actions, and a question-by-question answer review.
Each reviewed item shows the user's answer (when wrong), the correct answer, the explanation, and a button to open the related `TopicDetailScreen`.
Updated `QuizPlayScreen` to track `_selectedAnswers`, compute the score with `QuizResultsScreen.calculateScore`, and render `QuizResultsScreen` on completion.
Added unit and widget tests in `quiz_scoring_test.dart` covering full, zero, and partial scoring plus results screen rendering and retry callbacks.

### Keylogger Report
The newest session log in `setup/keylogger/Windows/logs/` is `2026-12-31__11-00-15.log` (2,545 bytes, updated at 11:41:29 IST).
It grew from 2,306 bytes to 2,545 bytes during the request to build, test, commit, and push the quiz results screen.
Raw `.log` files remain untracked and excluded from the commit.
`flutter test` was not run because `flutter` is unavailable on PATH in this shell.

---

## [04878f0] - 2026-12-31 11:38:30 IST

- **Progression**: `e2b055b` --> `2e3982b` --> `04878f0`
- **Old Commit Hash**: `e2b055b`
- **New Commit Hash**: `04878f0`
- **Timestamp (IST)**: `2026-12-31 11:38:30 IST`
- **Commit Message**: `feat(quiz): build QuizScreen and QuizPlayScreen with progress, validation, and feedback`

### Progression Summary
Added `QuizScreen` listing an all-topics review quiz and individual topic quizzes with question counts and saved best scores.
Added `QuizPlayScreen` with progress indicators, accessible option selection, disabled submission until an answer is chosen, instant feedback with explanations, and a results summary with retake support.
Wired `QuizScreen` into `app.dart` so completed quiz scores persist offline via `OfflineStorageRepository.recordQuizScore`.
Screenshot not captured because `flutter` is not recognized on PATH in this shell.

### Keylogger Report
The newest session log in `setup/keylogger/Windows/logs/` is `2026-12-31__11-00-15.log` (2,306 bytes, updated at 11:37:46 IST).
It grew from 2,014 bytes to 2,306 bytes during the request to build, commit, and push the quiz screen.
Raw `.log` files remain untracked and excluded from the commit.
`flutter analyze` and screenshot capture could not be run because `flutter` is unavailable on PATH.

---

## [e2b055b] - 2026-12-31 11:34:30 IST

- **Progression**: `8efaa8b` --> `6fdeefd` --> `e2b055b`
- **Old Commit Hash**: `8efaa8b`
- **New Commit Hash**: `e2b055b`
- **Timestamp (IST)**: `2026-12-31 11:34:30 IST`
- **Commit Message**: `feat(quiz): add quiz models, local question bank, and data validation tests`

### Progression Summary
Created `QuizQuestion` and `QuizResult` models with helper methods (`isCorrect`, `correctAnswer`, `percentage`, `passed`) and exported them from `workora_models.dart`.
Built the offline `WorkoraQuizBank` with 12 multiple-choice questions (2 per employee rights topic across all 6 topics), each with 4 options, valid `correctIndex`, and an explanation.
Added `quiz_bank_test.dart` to validate unique IDs, non-empty prompts/options/explanations, bounds-checked answers, valid topic links, and model helper behavior.

### Keylogger Report
The newest session log in `setup/keylogger/Windows/logs/` is `2026-12-31__11-00-15.log` (2,014 bytes, updated at 11:34:15 IST).
It grew from 1,735 bytes to 2,014 bytes while requesting and approving the quiz models and question bank step.
Raw `.log` files remain untracked and excluded from the commit.
`flutter test` was not run because `flutter` is not available on PATH in this shell.

---

## [8efaa8b] - 2026-12-31 11:30:00 IST

- **Progression**: `ce20ac3` --> `c4d6ebd` --> `8efaa8b`
- **Old Commit Hash**: `ce20ac3`
- **New Commit Hash**: `8efaa8b`
- **Timestamp (IST)**: `2026-12-31 11:30:00 IST`
- **Commit Message**: `feat(storage): add offline storage repository for bookmarks, settings, and learning progress with error handling and tests`

### Progression Summary
Added `AppSettings` and `LearningProgress` models with safe JSON serialization and exported them in `workora_models.dart`.
Implemented `OfflineStorageRepository` using `shared_preferences` to manage bookmarks, settings, and learning progress completely offline.
Added graceful error handling with `lastError` tracking, safe defaults on corrupt/failing storage, and helper methods (`toggleBookmark`, `markTopicCompleted`, `recordQuizScore`, `clearAll`).
Wired the repository into `app.dart` and added read/write and error-handling unit tests in `offline_storage_repository_test.dart`.

### Keylogger Report
The newest session log in `setup/keylogger/Windows/logs/` is `2026-12-31__11-00-15.log` (1,735 bytes, updated at 11:29:48 IST).
It grew from 1,103 bytes during the previous commit to 1,735 bytes while requesting and approving the offline storage repository step.
Raw `.log` files remain untracked and excluded from the commit.
`flutter test` was not run because `flutter` is not available on PATH in this shell.

---

## [ce20ac3] - 2026-12-31 11:24:00 IST

- **Progression**: `a95a8d8` --> `ce20ac3`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `ce20ac3`
- **Timestamp (IST)**: `2026-12-31 11:24:00 IST`
- **Commit Message**: `feat(workora): complete audit, plan, init, theme, nav, models, content, home, learn, search, and bookmarks`

### Progression Summary
Completed the repository audit (`AUDIT.md`), Workora `IMPLEMENTATION_PLAN.md`, and project initialization (`workora`, `com.example.workora`).
Implemented Material 3 light/dark themes, reusable accessible components, stateful 4-tab bottom navigation (`IndexedStack`), and the Home dashboard.
Added Dart models with tags, offline educational seed data across 6 core employee rights areas, responsive `LearnScreen` with search and category filters, and `TopicDetailScreen` with lawful next steps and disclaimer.
Implemented Saved Topics (`BookmarkStorageService` with `shared_preferences` and `SavedTopicsScreen`) along with model, widget, and persistence tests.

### Keylogger Report
Two session logs exist in `setup/keylogger/Windows/logs/`: `2026-12-31__10-26-32.log` (4,330 bytes) and `2026-12-31__11-00-15.log` (1,103 bytes).
They cover the active session timestamped between 10:26 AM and 11:23 AM IST on 2026-12-31 during which the Workora features were requested and reviewed.
Raw `.log` files were intentionally left untracked and excluded from the commit.
`flutter`, `python`, and `adb` were unavailable on PATH in the sandboxed shell, so screenshots and test execution were noted plainly rather than fabricated.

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
