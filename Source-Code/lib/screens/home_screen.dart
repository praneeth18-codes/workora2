import 'package:flutter/material.dart';
import '../data/workora_seed_data.dart';
import '../models/achievement_badge.dart';
import '../models/learning_progress.dart';
import '../widgets/workora_components.dart';
import 'saved_topics_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onNavigateTab,
    this.completedTopicsCount = 0,
    this.progress = const LearningProgress(),
    this.savedTopicIds = const <String>{},
    this.onToggleBookmark,
  });

  final ValueChanged<int> onNavigateTab;
  final int completedTopicsCount;
  final LearningProgress progress;
  final Set<String> savedTopicIds;
  final ValueChanged<String>? onToggleBookmark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final totalTopics = WorkoraSeedData.topics.length;
    final completed = progress.completedTopicIds.isNotEmpty
        ? progress.completedTopicIds.length
        : completedTopicsCount;
    final progressRatio = totalTopics == 0 ? 0.0 : completed / totalTopics;
    final featured = WorkoraSeedData.topics.first;
    final quizzesCompleted = progress.quizBestScores.length;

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

            // XP Points & Daily Streak row (stacks on narrow mobile screens to avoid overflow)
            LayoutBuilder(
              builder: (context, constraints) {
                final xpCard = WorkoraCard(
                  key: const Key('home_xp_card'),
                  semanticLabel:
                      'Level ${progress.level}, ${progress.xpPoints} XP',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.bolt_rounded,
                            color: theme.colorScheme.primary,
                            size: 22,
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              'Level ${progress.level}',
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: theme.colorScheme.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${progress.xpPoints} XP',
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: progress.levelProgress,
                          minHeight: 6,
                          semanticsLabel: 'Level progress',
                        ),
                      ),
                    ],
                  ),
                );

                final streakCard = WorkoraCard(
                  key: const Key('home_streak_card'),
                  semanticLabel:
                      'Daily streak ${progress.currentStreak} days, best ${progress.longestStreak} days',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.local_fire_department_rounded,
                            color: Colors.deepOrange,
                            size: 22,
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              'Daily Streak',
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: Colors.deepOrange,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${progress.currentStreak} day${progress.currentStreak == 1 ? '' : 's'}',
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Best: ${progress.longestStreak} day${progress.longestStreak == 1 ? '' : 's'}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                );

                if (constraints.maxWidth < 360) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      xpCard,
                      const SizedBox(height: 12),
                      streakCard,
                    ],
                  );
                }

                return Row(
                  children: [
                    Expanded(child: xpCard),
                    const SizedBox(width: 12),
                    Expanded(child: streakCard),
                  ],
                );
              },
            ),
            const SizedBox(height: 16),

            // Learning progress
            WorkoraCard(
              key: const Key('home_progress_card'),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          'Learning Progress',
                          style: theme.textTheme.titleMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '$completed / $totalTopics topics',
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
                      value: progressRatio,
                      minHeight: 8,
                      semanticsLabel: 'Learning progress',
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Quizzes completed: $quizzesCompleted • Badges earned: ${progress.earnedBadgeIds.length}/${WorkoraBadges.all.length}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Achievement Badges
            const WorkoraSectionHeader(
              title: 'Achievement Badges',
              subtitle: 'Complete topics, quizzes, and streaks to unlock badges.',
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: WorkoraBadges.all.map((badge) {
                final unlocked = progress.earnedBadgeIds.contains(badge.id);
                return _BadgeChip(badge: badge, unlocked: unlocked);
              }).toList(),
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

class _BadgeChip extends StatelessWidget {
  const _BadgeChip({required this.badge, required this.unlocked});

  final AchievementBadge badge;
  final bool unlocked;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      label: '${badge.title}: ${unlocked ? 'Unlocked' : 'Locked'}. ${badge.description}',
      child: Container(
        key: Key('badge_${badge.id}'),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: unlocked
              ? theme.colorScheme.primaryContainer
              : theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: unlocked
                ? theme.colorScheme.primary
                : theme.colorScheme.outlineVariant,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              unlocked
                  ? Icons.workspace_premium_rounded
                  : Icons.lock_outline_rounded,
              size: 18,
              color: unlocked
                  ? theme.colorScheme.onPrimaryContainer
                  : theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 6),
            Text(
              badge.title,
              style: theme.textTheme.labelLarge?.copyWith(
                color: unlocked
                    ? theme.colorScheme.onPrimaryContainer
                    : theme.colorScheme.onSurfaceVariant,
              ),
            ),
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
