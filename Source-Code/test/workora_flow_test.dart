import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workora/app.dart';
import 'package:workora/data/workora_quiz_bank.dart';
import 'package:workora/screens/quiz_play_screen.dart';
import 'package:workora/services/offline_storage_repository.dart';
import 'package:workora/theme/app_theme.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('Workora core user flow tests', () {
    testWidgets('navigates across Home, Learn, Quiz, and Reference tabs',
        (WidgetTester tester) async {
      await tester.pumpWidget(const WorkoraApp());
      await tester.pumpAndSettle();

      // Switch to Learn
      await tester.tap(find.text('Learn').last);
      await tester.pumpAndSettle();
      expect(find.text('Employee Rights Topics'), findsOneWidget);

      // Switch to Quiz
      await tester.tap(find.text('Quiz').last);
      await tester.pumpAndSettle();
      expect(find.text('Knowledge Quizzes'), findsOneWidget);

      // Switch to Reference
      await tester.tap(find.text('Reference').last);
      await tester.pumpAndSettle();
      expect(find.text('Legal & Official References'), findsOneWidget);

      // Switch back to Home
      await tester.tap(find.text('Home').last);
      await tester.pumpAndSettle();
      expect(find.text('Welcome to Workora'), findsOneWidget);
    });

    testWidgets('prevents quiz submission until an answer is selected',
        (WidgetTester tester) async {
      final questions = WorkoraQuizBank.questionsForTopic('topic_safety');

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: QuizPlayScreen(
            title: 'Safety Quiz',
            topicId: 'topic_safety',
            questions: questions,
          ),
        ),
      );
      await tester.pumpAndSettle();

      final submitFinder = find.byKey(const Key('submit_answer_button'));
      final submitBefore = tester.widget<FilledButton>(submitFinder);
      expect(submitBefore.onPressed, isNull);
      expect(find.text('Select an answer before submitting.'), findsOneWidget);

      // Select an option
      await tester.tap(find.byKey(const Key('quiz_option_0')));
      await tester.pumpAndSettle();

      final submitAfter = tester.widget<FilledButton>(submitFinder);
      expect(submitAfter.onPressed, isNotNull);

      // Submit and verify feedback card appears
      await tester.tap(submitFinder);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('quiz_feedback_card')), findsOneWidget);
    });

    testWidgets('bookmarks persist locally from Learn tab toggle',
        (WidgetTester tester) async {
      await tester.pumpWidget(const WorkoraApp());
      await tester.pumpAndSettle();

      // Open Learn tab
      await tester.tap(find.text('Learn').last);
      await tester.pumpAndSettle();

      final bookmarkBtn = find.byKey(const Key('bookmark_topic_topic_safety'));
      await tester.ensureVisible(bookmarkBtn);
      await tester.tap(bookmarkBtn);
      await tester.pumpAndSettle();

      expect(find.text('Saved (1)'), findsOneWidget);

      final repo = OfflineStorageRepository();
      expect(await repo.loadBookmarks(), contains('topic_safety'));
    });
  });

  group('Workora offline storage stability tests', () {
    test('tracks completed topics, quiz scores, XP, and streaks offline',
        () async {
      final repo = OfflineStorageRepository();

      await repo.markTopicCompleted('topic_wages', now: DateTime(2026, 12, 10));
      final updated = await repo.recordQuizScore(
        'topic_wages',
        2,
        now: DateTime(2026, 12, 11),
      );

      expect(updated.completedTopicIds, contains('topic_wages'));
      expect(updated.quizBestScores['topic_wages'], 2);
      expect(updated.currentStreak, 2);
      expect(updated.earnedBadgeIds, containsAll(['first_topic', 'first_quiz']));
      expect(updated.xpPoints, greaterThan(0));
      expect(repo.lastError, isNull);
    });
  });
}
