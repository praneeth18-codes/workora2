import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workora/models/learning_progress.dart';
import 'package:workora/screens/home_screen.dart';
import 'package:workora/services/offline_storage_repository.dart';
import 'package:workora/theme/app_theme.dart';

void main() {
  group('XP, streaks, and achievement badges', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('awards XP and unlocks first_topic badge on topic completion', () async {
      final repo = OfflineStorageRepository();
      final day1 = DateTime(2026, 12, 1);

      final updated = await repo.markTopicCompleted('topic_safety', now: day1);

      expect(updated.completedTopicIds, contains('topic_safety'));
      expect(updated.currentStreak, 1);
      expect(updated.longestStreak, 1);
      expect(updated.earnedBadgeIds, contains('first_topic'));
      // 20 topic XP + 25 first_topic badge XP = 45
      expect(updated.xpPoints, 45);
    });

    test('increments daily streak across consecutive days and unlocks 3-day badge',
        () async {
      final repo = OfflineStorageRepository();

      await repo.markTopicCompleted('topic_safety', now: DateTime(2026, 12, 1));
      await repo.markTopicCompleted('topic_wages', now: DateTime(2026, 12, 2));
      final day3 =
          await repo.markTopicCompleted('topic_hours', now: DateTime(2026, 12, 3));

      expect(day3.currentStreak, 3);
      expect(day3.longestStreak, 3);
      expect(day3.earnedBadgeIds, contains('streak_3'));
    });

    test('resets current streak after missed day while keeping longestStreak',
        () async {
      final repo = OfflineStorageRepository();

      await repo.markTopicCompleted('topic_safety', now: DateTime(2026, 12, 1));
      await repo.markTopicCompleted('topic_wages', now: DateTime(2026, 12, 2));
      final afterGap =
          await repo.markTopicCompleted('topic_leave', now: DateTime(2026, 12, 5));

      expect(afterGap.currentStreak, 1);
      expect(afterGap.longestStreak, 2);
    });

    test('HomeScreen displays XP, level, streak, progress, and badges',
        (WidgetTester tester) async {
      const progress = LearningProgress(
        completedTopicIds: {'topic_safety', 'topic_wages'},
        quizBestScores: {'topic_safety': 2},
        xpPoints: 120,
        currentStreak: 4,
        longestStreak: 6,
        earnedBadgeIds: {'first_topic', 'first_quiz', 'streak_3'},
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: Scaffold(
            body: HomeScreen(
              onNavigateTab: (_) {},
              progress: progress,
            ),
          ),
        ),
      );

      expect(find.text('120 XP'), findsOneWidget);
      expect(find.text('Level 2'), findsOneWidget);
      expect(find.text('4 days'), findsOneWidget);
      expect(find.text('Best: 6 days'), findsOneWidget);
      expect(find.text('2 / 6 topics'), findsOneWidget);
      expect(find.text('First Step'), findsOneWidget);
      expect(find.text('Quiz Starter'), findsOneWidget);
      expect(find.text('3-Day Streak'), findsOneWidget);
    });
  });
}
