import 'package:flutter/material.dart';
import 'models/learning_progress.dart';
import 'screens/home_screen.dart';
import 'screens/learn_screen.dart';
import 'screens/quiz_screen.dart';
import 'services/offline_storage_repository.dart';
import 'theme/app_theme.dart';
import 'widgets/workora_components.dart';

class WorkoraApp extends StatelessWidget {
  const WorkoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Workora',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const _WorkoraShell(),
    );
  }
}

class _WorkoraShell extends StatefulWidget {
  const _WorkoraShell();

  @override
  State<_WorkoraShell> createState() => _WorkoraShellState();
}

class _WorkoraShellState extends State<_WorkoraShell> {
  final OfflineStorageRepository _storage = OfflineStorageRepository();
  int _selectedIndex = 0;
  Set<String> _savedTopicIds = <String>{};
  LearningProgress _progress = const LearningProgress();

  @override
  void initState() {
    super.initState();
    _loadOfflineState();
  }

  Future<void> _loadOfflineState() async {
    final ids = await _storage.loadBookmarks();
    final progress = await _storage.loadLearningProgress();
    if (!mounted) return;
    setState(() {
      _savedTopicIds = ids;
      _progress = progress;
    });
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

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        key: const PageStorageKey('home_tab'),
        onNavigateTab: (index) => setState(() => _selectedIndex = index),
        completedTopicsCount: _progress.completedTopicIds.length,
        progress: _progress,
        savedTopicIds: _savedTopicIds,
        onToggleBookmark: _toggleBookmark,
      ),
      LearnScreen(
        key: const PageStorageKey('learn_tab'),
        savedTopicIds: _savedTopicIds,
        onToggleBookmark: _toggleBookmark,
      ),
      QuizScreen(
        key: const PageStorageKey('quiz_tab'),
        quizBestScores: _progress.quizBestScores,
        onQuizCompleted: _recordQuizScore,
      ),
      const _TabPlaceholder(
        key: PageStorageKey('reference_tab'),
        title: 'Legal & Policy References',
        subtitle: 'Quick offline access to labor law summaries and key terms.',
        icon: Icons.gavel_rounded,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(_titles[_selectedIndex])),
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: _destinations,
      ),
    );
  }
}

class _TabPlaceholder extends StatelessWidget {
  const _TabPlaceholder({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return WorkoraPageLayout(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          WorkoraCard(
            child: Row(
              children: [
                Icon(icon, size: 36, color: theme.colorScheme.primary),
                const SizedBox(width: 16),
                Expanded(
                  child: WorkoraSectionHeader(
                    title: title,
                    subtitle: subtitle,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
