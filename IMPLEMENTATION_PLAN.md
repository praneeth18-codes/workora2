# Implementation Plan — Workora

## 1. Goal
Workora is an offline-first Flutter mobile application that teaches employee rights through clear explanations, real-world workplace examples, interactive quizzes, and legal/policy references. When opened, the user sees a structured learning dashboard with quick access to topics, examples, quizzes, and references, and can track their quiz progress locally without requiring an account or internet connection.

## 2. Screens & Bottom Navigation

### Bottom Navigation Items (4 tabs)
1. **Learn** (`TopicsScreen`): Browse employee rights modules (e.g., Wages & Overtime, Leave & Time Off, Workplace Safety, Anti-Discrimination, Termination & Notice) with search/filter and completion indicators.
2. **Examples** (`ExamplesScreen`): Real-world workplace scenarios showing "What happened", "Your right", and "Recommended action".
3. **Quiz** (`QuizScreen`): Interactive multiple-choice quizzes per topic with instant feedback, explanations, and score tracking.
4. **References** (`ReferencesScreen`): Offline catalog of labor law summaries, statutory/agency references, and a glossary of key terms.

### Secondary / Detail Screens
- `TopicDetailScreen`: Full explanation of a right, key takeaways, linked examples, and a "Take Quiz" CTA.
- `QuizPlayScreen`: Question-by-question quiz runner with progress bar, answer validation, and results summary.

## 3. Data Models & Offline Storage

### Data Models (`lib/models/`)
- `RightTopic`: `id`, `title`, `category`, `summary`, `explanationSections`, `keyTakeaways`, `exampleIds`, `referenceIds`
- `WorkplaceExample`: `id`, `topicId`, `title`, `scenario`, `rightApplied`, `actionSteps`
- `QuizQuestion`: `id`, `topicId`, `question`, `options`, `correctIndex`, `explanation`
- `ReferenceItem`: `id`, `title`, `jurisdictionOrScope`, `summary`, `citation`
- `QuizProgress`: `topicId`, `bestScore`, `totalQuestions`, `completedAt`

### Offline-First Persistence (`lib/services/`)
- **Static Content**: Bundled locally in Dart/JSON assets (`lib/data/` or `assets/data/`) so all explanations, examples, quizzes, and references work 100% offline.
- **User Progress**: Stored locally using `shared_preferences` (or local JSON file via `path_provider`) to persist completed topics and best quiz scores across app restarts.

## 4. Theme & Folder Structure

### Theme (`lib/theme/app_theme.dart`)
- **Material 3** (`useMaterial3: true`) with `ColorScheme.fromSeed` (seed color: deep civic blue/teal, e.g., `#1565C0`).
- **Light & Dark Themes**: `lightTheme` and `darkTheme` configured in `MaterialApp` with `ThemeMode.system` (plus optional in-app toggle).

### Folder-by-Folder `lib/` Structure
```text
Source-Code/lib/
├── main.dart
├── app.dart
├── theme/
│   └── app_theme.dart
├── models/
│   ├── right_topic.dart
│   ├── workplace_example.dart
│   ├── quiz_question.dart
│   ├── reference_item.dart
│   └── quiz_progress.dart
├── data/
│   └── workora_seed_data.dart
├── services/
│   └── progress_storage_service.dart
├── providers/
│   └── workora_provider.dart
├── screens/
│   ├── topics_screen.dart
│   ├── topic_detail_screen.dart
│   ├── examples_screen.dart
│   ├── quiz_screen.dart
│   ├── quiz_play_screen.dart
│   └── references_screen.dart
└── widgets/
    ├── topic_card.dart
    ├── example_card.dart
    └── progress_banner.dart
```

## 5. Milestones & Screenshots

| Milestone | Scope | Screenshot |
|---|---|---|
| **M1** | App shell, Material 3 light/dark theme, 4-tab bottom navigation | `assets/screenshots/01-app-shell.png` |
| **M2** | Data models, offline seed content, and `TopicsScreen` + `TopicDetailScreen` | `assets/screenshots/02-topics-detail.png` |
| **M3** | `ExamplesScreen` with scenario cards and topic filtering | `assets/screenshots/03-examples.png` |
| **M4** | `QuizScreen` and `QuizPlayScreen` with instant feedback & scoring | `assets/screenshots/04-quiz.png` |
| **M5** | `ReferencesScreen` with searchable legal/policy references & glossary | `assets/screenshots/05-references.png` |
| **M6** | Local progress persistence (`ProgressStorageService`), polish, and widget tests | `assets/screenshots/06-progress-complete.png` |

## 6. Verification per Milestone
At each milestone M1–M6:
1. Run `flutter analyze` (must report 0 errors).
2. Run `flutter test` (all unit/widget tests must pass).
3. Run `flutter run -d chrome --web-port=8080` and capture the milestone screenshot to `assets/screenshots/NN-short-name.png`.

## 7. Risks / Open Questions
- **Tooling on current machine**: `flutter`, `python`, and `adb` were not found on `PATH` during the initial audit (`AUDIT.md`); they must be available on `PATH` before running `flutter analyze`, `flutter test`, or building release APKs/AABs.
- **Existing template files**: `Source-Code/` currently contains a starter `rainwater_calculator` skeleton; Step 3 will align `Source-Code/` with Workora's structure.
