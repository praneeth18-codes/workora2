# Workora

**Know your workplace rights — anytime, offline.**

Workora (`com.example.workora`, version `1.0.0`) is an offline-first Flutter application that teaches employee rights through clear explanations, real-world workplace examples, interactive quizzes, official statutory references, and local progress tracking.

---

## Features

- **Home Dashboard (`HomeScreen`)**: Welcome section, XP & Level tracker, Daily Streak (current & best), Learning Progress bar, unlockable Achievement Badges (`First Step`, `Quiz Starter`, `3-Day Streak`, `Rights Explorer`), Featured Topic, Quick Shortcuts, and Saved Topics card.
- **Learn & Topic Details (`LearnScreen`, `TopicDetailScreen`)**: 6 employee rights categories (**Workplace Safety**, **Fair Treatment**, **Wages**, **Working Hours**, **Leave**, **Workplace Complaints**), search across titles/descriptions/tags, category filter chips, responsive 1-column/2-column layout, practical examples, lawful next steps, statutory references, and an educational disclaimer.
- **Saved Topics (`SavedTopicsScreen`)**: Bookmark and remove topics locally with persistence across app restarts.
- **Interactive Quizzes (`QuizScreen`, `QuizPlayScreen`, `QuizResultsScreen`)**: 12 multiple-choice questions across all 6 topics, progress indicators, submission disabled until an answer is selected, instant feedback with explanations, score summary, answer review, retry option, and links to related topics.
- **Legal & Official References (`ReferenceScreen`)**: Searchable offline statutory citations (`OSH Act`, `Title VII / EEOC`, `FLSA`, `FMLA`, `NLRA`), jurisdiction notes, category filters, practical examples, related topic chips, and educational disclaimer.
- **Settings (`SettingsScreen`)**: Light / Dark / System theme mode, live font size scaling (`80%–140%`), daily learning goal (`1–6 topics`), notification preference toggle, and confirmed local data reset.
- **Responsive & Accessible Design**: Adaptive `NavigationBar` (mobile `< 720px`) / `NavigationRail` (tablet) / extended `NavigationRail` (web `>= 1024px`), smooth `AnimatedSwitcher` and `WorkoraFadeSlideIn` transitions, 48dp minimum touch targets, semantic labels, and narrow-screen overflow guards.
- **Original Branding**: Vector shield-and-`W` logo (`WorkoraLogo`, `assets/branding/workora_logo.svg`), Android vector launcher drawable, branded splash screen (`WorkoraSplashScreen`), and consistent app identity (`AppIdentity`).
- **100% Offline-First**: Zero network calls or HTTP dependencies inside `Source-Code/lib/`.

---

## Technologies

- **Framework**: Flutter & Dart (`>= 3.14.3`)
- **UI**: Material 3 (`useMaterial3: true`), `ColorScheme.fromSeed` (civic blue `#1565C0` & teal `#00897B`)
- **Local Persistence**: `shared_preferences` (`^2.5.3`) via `OfflineStorageRepository`
- **Testing**: `flutter_test` (unit & widget tests)
- **Platforms**: Android (`com.example.workora`) & Web

---

## Architecture

Workora follows a clean, layered offline-first architecture:

- **`core/`**: Single-source app identity constants (`AppIdentity`).
- **`models/`**: Immutable Dart models (`RightCategory`, `RightTopic`, `WorkplaceExample`, `ReferenceItem`, `QuizQuestion`, `QuizResult`, `AchievementBadge`, `AppSettings`, `LearningProgress`).
- **`data/`**: Bundled offline seed content (`WorkoraSeedData`) and question bank (`WorkoraQuizBank`).
- **`services/`**: Unified `OfflineStorageRepository` (with graceful error handling, `lastError` tracking, and safe JSON defaults) and `BookmarkStorageService` wrapper.
- **`screens/`**: Stateful and stateless feature screens wired through `WorkoraApp` (`app.dart`).
- **`widgets/`**: Reusable accessible UI primitives (`WorkoraBreakpoints`, `WorkoraFadeSlideIn`, `WorkoraPageLayout`, `WorkoraCard`, `WorkoraSectionHeader`, `WorkoraPrimaryButton`, `WorkoraLogo`).
- **`theme/`**: Material 3 `AppTheme.lightTheme` and `AppTheme.darkTheme`.

---

## Folder Structure

```text
├── AUDIT.md
├── CHANGELOG.md
├── FINAL_REPORT.md
├── IMPLEMENTATION_PLAN.md
├── PROMPT.md
├── README.md
├── VERIFICATION.md
├── apk/
│   └── README.md
├── assets/
│   ├── README.md
│   ├── branding/
│   │   └── workora_logo.svg
│   └── screenshots/
├── setup/
│   ├── AGENTS.md
│   ├── COMMIT_COMMAND.md
│   └── build_release.ps1
└── Source-Code/
    ├── android/
    ├── web/
    ├── pubspec.yaml
    ├── lib/
    │   ├── main.dart
    │   ├── app.dart
    │   ├── core/
    │   │   └── app_identity.dart
    │   ├── data/
    │   │   ├── workora_seed_data.dart
    │   │   └── workora_quiz_bank.dart
    │   ├── models/
    │   │   ├── achievement_badge.dart
    │   │   ├── app_settings.dart
    │   │   ├── learning_progress.dart
    │   │   ├── quiz_question.dart
    │   │   ├── quiz_result.dart
    │   │   ├── reference_item.dart
    │   │   ├── right_category.dart
    │   │   ├── right_topic.dart
    │   │   ├── workora_models.dart
    │   │   └── workplace_example.dart
    │   ├── screens/
    │   │   ├── home_screen.dart
    │   │   ├── learn_screen.dart
    │   │   ├── quiz_play_screen.dart
    │   │   ├── quiz_results_screen.dart
    │   │   ├── quiz_screen.dart
    │   │   ├── reference_screen.dart
    │   │   ├── saved_topics_screen.dart
    │   │   ├── settings_screen.dart
    │   │   ├── splash_screen.dart
    │   │   └── topic_detail_screen.dart
    │   ├── services/
    │   │   ├── bookmark_storage_service.dart
    │   │   └── offline_storage_repository.dart
    │   ├── theme/
    │   │   └── app_theme.dart
    │   └── widgets/
    │       ├── workora_components.dart
    │       └── workora_logo.dart
    └── test/
        ├── bookmark_storage_test.dart
        ├── branding_identity_test.dart
        ├── gamification_test.dart
        ├── learn_screen_test.dart
        ├── models_test.dart
        ├── offline_storage_repository_test.dart
        ├── quiz_bank_test.dart
        ├── quiz_scoring_test.dart
        ├── reference_screen_test.dart
        ├── responsive_accessibility_test.dart
        ├── settings_screen_test.dart
        ├── widget_test.dart
        └── workora_flow_test.dart
```

---

## Screenshots

Capture instructions and target filenames are documented in [assets/README.md](assets/README.md):

| # | Screen | Target Path | Status |
|---|---|---|---|
| 1 | Home | `assets/screenshots/01-home.png` | screenshot not captured (`flutter` not on `PATH` in build shell) |
| 2 | Learn | `assets/screenshots/02-learn.png` | screenshot not captured (`flutter` not on `PATH` in build shell) |
| 3 | Topic Details | `assets/screenshots/03-topic-details.png` | screenshot not captured (`flutter` not on `PATH` in build shell) |
| 4 | Quiz | `assets/screenshots/04-quiz.png` | screenshot not captured (`flutter` not on `PATH` in build shell) |
| 5 | Reference | `assets/screenshots/05-reference.png` | screenshot not captured (`flutter` not on `PATH` in build shell) |
| 6 | Settings | `assets/screenshots/06-settings.png` | screenshot not captured (`flutter` not on `PATH` in build shell) |

---

## Installation & Build

Requires the Flutter SDK on `PATH`.

```powershell
# Run in Chrome (quick preview)
cd Source-Code
flutter pub get
flutter run -d chrome --web-port=8080

# Run on a connected Android device
flutter run

# Build release APK and AAB (from repository root)
.\setup\build_release.ps1
```

See [apk/README.md](apk/README.md) for ADB install, sideloading, and Google Play Console upload steps.

---

## Testing Results

- **Test Suite**: 13 test files written under `Source-Code/test/` covering models, offline storage & error handling, bookmarks, search & filters, quiz bank validation, quiz scoring & results, XP/streaks/badges, reference screen, settings screen, responsive layouts & accessibility, branding/identity, and end-to-end flows.
- **Static Offline Scan**: **0 network calls** found in `Source-Code/lib/`.
- **Execution Status**: `flutter analyze` and `flutter test` could **not** be executed in this shell because `flutter` is not recognized on `PATH`.
- **Full Checkpoint Verification**: See [FINAL_REPORT.md](FINAL_REPORT.md) and [VERIFICATION.md](VERIFICATION.md).

---

## Disclaimer

Workora is for **general educational purposes only** and does not constitute legal advice. Employment laws vary by jurisdiction; consult a qualified attorney or labor agency for specific guidance.
