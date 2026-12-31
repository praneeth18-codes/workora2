import 'package:flutter/material.dart';
import '../data/workora_seed_data.dart';
import '../widgets/workora_components.dart';
import 'saved_topics_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onNavigateTab,
    this.completedTopicsCount = 0,
    this.savedTopicIds = const <String>{},
    this.onToggleBookmark,
  });

  final ValueChanged<int> onNavigateTab;
  final int completedTopicsCount;
  final Set<String> savedTopicIds;
  final ValueChanged<String>? onToggleBookmark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final totalTopics = WorkoraSeedData.topics.length;
    final progress = totalTopics == 0 ? 0.0 : completedTopicsCount / totalTopics;
    final featured = WorkoraSeedData.topics.first;

    return SingleChildScrollView(
      child: WorkoraPageLayout(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome section
            WorkoraCard(
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: theme.colorScheme.primaryContainer,
                    child: Icon(
                      Icons.balance_rounded,
                      color: theme.colorScheme.onPrimaryContainer,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: WorkoraSectionHeader(
                      title: 'Welcome to Workora',
                      subtitle: 'Know your workplace rights—anytime, offline.',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Learning progress
            WorkoraCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Learning Progress', style: theme.textTheme.titleMedium),
                      Text(
                        '$completedTopicsCount / $totalTopics topics',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Featured topic
            const WorkoraSectionHeader(
              title: 'Featured Topic',
              subtitle: 'Start here to build a strong foundation',
            ),
            const SizedBox(height: 8),
            WorkoraCard(
              onTap: () => onNavigateTab(1),
              semanticLabel: 'Open featured topic: ${featured.title}',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(featured.title, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 6),
                  Text(
                    featured.summary,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 12),
                  WorkoraPrimaryButton(
                    label: 'Read Topic',
                    icon: Icons.arrow_forward_rounded,
                    onPressed: () => onNavigateTab(1),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Shortcuts to other screens
            const WorkoraSectionHeader(title: 'Quick Shortcuts'),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _ShortcutCard(
                    icon: Icons.menu_book_rounded,
                    label: 'Learn',
                    onTap: () => onNavigateTab(1),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ShortcutCard(
                    icon: Icons.quiz_rounded,
                    label: 'Quiz',
                    onTap: () => onNavigateTab(2),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ShortcutCard(
                    icon: Icons.gavel_rounded,
                    label: 'Reference',
                    onTap: () => onNavigateTab(3),
                  ),
                ),
              ],
            ),
            if (onToggleBookmark != null) ...[
              const SizedBox(height: 12),
              WorkoraCard(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => SavedTopicsScreen(
                        savedTopicIds: savedTopicIds,
                        onToggleBookmark: onToggleBookmark!,
                      ),
                    ),
                  );
                },
                semanticLabel: 'Open saved topics (${savedTopicIds.length})',
                child: Row(
                  children: [
                    Icon(
                      Icons.bookmarks_rounded,
                      color: theme.colorScheme.primary,
                      size: 28,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: WorkoraSectionHeader(
                        title: 'Saved Topics',
                        subtitle: savedTopicIds.isEmpty
                            ? 'Bookmark topics to access them quickly offline'
                            : '${savedTopicIds.length} bookmarked topic${savedTopicIds.length == 1 ? '' : 's'}',
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ShortcutCard extends StatelessWidget {
  const _ShortcutCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return WorkoraCard(
      onTap: onTap,
      semanticLabel: 'Go to $label',
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      child: Column(
        children: [
          Icon(icon, color: theme.colorScheme.primary, size: 28),
          const SizedBox(height: 8),
          Text(label, style: theme.textTheme.labelLarge),
        ],
      ),
    );
  }
}
