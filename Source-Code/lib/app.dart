import 'package:flutter/material.dart';
import 'models/app_settings.dart';
import 'models/learning_progress.dart';
import 'screens/home_screen.dart';
import 'screens/learn_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/reference_screen.dart';
import 'screens/settings_screen.dart';
import 'services/offline_storage_repository.dart';
import 'theme/app_theme.dart';
import 'widgets/workora_components.dart';

class WorkoraApp extends StatefulWidget {
  const WorkoraApp({super.key});

  @override
  State<WorkoraApp> createState() => _WorkoraAppState();
}

class _WorkoraAppState extends State<WorkoraApp> {
  final OfflineStorageRepository _storage = OfflineStorageRepository();
  AppSettings _settings = const AppSettings();
  Set<String> _savedTopicIds = <String>{};
  LearningProgress _progress = const LearningProgress();

  @override
  void initState() {
    super.initState();
    _loadOfflineState();
  }

  Future<void> _loadOfflineState() async {
    final settings = await _storage.loadSettings();
    final ids = await _storage.loadBookmarks();
    final progress = await _storage.loadLearningProgress();
    if (!mounted) return;
    setState(() {
      _settings = settings;
      _savedTopicIds = ids;
      _progress = progress;
    });
  }

  Future<void> _updateSettings(AppSettings updated) async {
    setState(() => _settings = updated);
    await _storage.saveSettings(updated);
  }

  Future<void> _toggleBookmark(String topicId) async {
    final updated = Set<String>.from(_savedTopicIds);
    if (updated.contains(topicId)) {
      updated.remove(topicId);
    } else {
      updated.add(topicId);
    }
    setState(() => _savedTopicIds = updated);
    await _storage.saveBookmarks(updated);
  }

  Future<void> _recordQuizScore(String topicId, int score) async {
    final updated = await _storage.recordQuizScore(topicId, score);
    if (!mounted) return;
    setState(() => _progress = updated);
  }

  Future<void> _resetLocalData() async {
    await _storage.clearAll();
    if (!mounted) return;
    setState(() {
      _settings = const AppSettings();
      _savedTopicIds = <String>{};
      _progress = const LearningProgress();
    });
  }

  ThemeMode get _themeMode {
    switch (_settings.themeMode) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Workora',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      builder: (context, child) {
        final media = MediaQuery.of(context);
        return MediaQuery(
          data: media.copyWith(
            textScaler: TextScaler.linear(_settings.textScale),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: _WorkoraShell(
        settings: _settings,
        savedTopicIds: _savedTopicIds,
        progress: _progress,
        onSettingsChanged: _updateSettings,
        onToggleBookmark: _toggleBookmark,
        onQuizCompleted: _recordQuizScore,
        onResetLocalData: _resetLocalData,
      ),
    );
  }
}

class _WorkoraShell extends StatefulWidget {
  const _WorkoraShell({
    required this.settings,
    required this.savedTopicIds,
    required this.progress,
    required this.onSettingsChanged,
    required this.onToggleBookmark,
    required this.onQuizCompleted,
    required this.onResetLocalData,
  });

  final AppSettings settings;
  final Set<String> savedTopicIds;
  final LearningProgress progress;
  final ValueChanged<AppSettings> onSettingsChanged;
  final ValueChanged<String> onToggleBookmark;
  final void Function(String topicId, int score) onQuizCompleted;
  final Future<void> Function() onResetLocalData;

  @override
  State<_WorkoraShell> createState() => _WorkoraShellState();
}

class _WorkoraShellState extends State<_WorkoraShell> {
  int _selectedIndex = 0;

  static const _titles = <String>[
    'Home',
    'Learn',
    'Quiz',
    'Reference',
  ];

  static const _destinations = <NavigationDestination>[
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home),
      label: 'Home',
    ),
    NavigationDestination(
      icon: Icon(Icons.menu_book_outlined),
      selectedIcon: Icon(Icons.menu_book),
      label: 'Learn',
    ),
    NavigationDestination(
      icon: Icon(Icons.quiz_outlined),
      selectedIcon: Icon(Icons.quiz),
      label: 'Quiz',
    ),
    NavigationDestination(
      icon: Icon(Icons.gavel_outlined),
      selectedIcon: Icon(Icons.gavel),
      label: 'Reference',
    ),
  ];

  static const _railDestinations = <NavigationRailDestination>[
    NavigationRailDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home),
      label: Text('Home'),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.menu_book_outlined),
      selectedIcon: Icon(Icons.menu_book),
      label: Text('Learn'),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.quiz_outlined),
      selectedIcon: Icon(Icons.quiz),
      label: Text('Quiz'),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.gavel_outlined),
      selectedIcon: Icon(Icons.gavel),
      label: Text('Reference'),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        key: const PageStorageKey('home_tab'),
        onNavigateTab: (index) => setState(() => _selectedIndex = index),
        completedTopicsCount: widget.progress.completedTopicIds.length,
        progress: widget.progress,
        savedTopicIds: widget.savedTopicIds,
        onToggleBookmark: widget.onToggleBookmark,
      ),
      LearnScreen(
        key: const PageStorageKey('learn_tab'),
        savedTopicIds: widget.savedTopicIds,
        onToggleBookmark: widget.onToggleBookmark,
      ),
      QuizScreen(
        key: const PageStorageKey('quiz_tab'),
        quizBestScores: widget.progress.quizBestScores,
        onQuizCompleted: widget.onQuizCompleted,
      ),
      const ReferenceScreen(
        key: PageStorageKey('reference_tab'),
      ),
    ];

    final indexedBody = AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      switchInCurve: Curves.easeOutCubic,
      child: IndexedStack(
        key: ValueKey<int>(_selectedIndex),
        index: _selectedIndex,
        children: pages,
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final useRail =
            constraints.maxWidth >= WorkoraBreakpoints.navigationRailMin;
        final extendedRail = constraints.maxWidth >= WorkoraBreakpoints.webMin;

        return Scaffold(
          appBar: AppBar(
            title: Text(_titles[_selectedIndex]),
            actions: [
              IconButton(
                key: const Key('open_settings_button'),
                tooltip: 'Settings',
                icon: const Icon(Icons.settings_outlined),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => SettingsScreen(
                        settings: widget.settings,
                        onSettingsChanged: widget.onSettingsChanged,
                        onResetLocalData: widget.onResetLocalData,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          body: useRail
              ? Row(
                  children: [
                    NavigationRail(
                      key: const Key('adaptive_navigation_rail'),
                      selectedIndex: _selectedIndex,
                      extended: extendedRail,
                      onDestinationSelected: (index) =>
                          setState(() => _selectedIndex = index),
                      labelType: extendedRail
                          ? NavigationRailLabelType.none
                          : NavigationRailLabelType.all,
                      destinations: _railDestinations,
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(child: indexedBody),
                  ],
                )
              : indexedBody,
          bottomNavigationBar: useRail
              ? null
              : NavigationBar(
                  key: const Key('adaptive_navigation_bar'),
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) =>
                      setState(() => _selectedIndex = index),
                  destinations: _destinations,
                ),
        );
      },
    );
  }
}
