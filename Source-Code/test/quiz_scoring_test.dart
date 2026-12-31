import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:workora/data/workora_quiz_bank.dart';
import 'package:workora/models/quiz_result.dart';
import 'package:workora/screens/quiz_results_screen.dart';
import 'package:workora/theme/app_theme.dart';

void main() {
  group('Quiz scoring calculation tests', () {
    final questions = WorkoraQuizBank.questionsForTopic('topic_safety');

    test('scores 100% when all answers are correct', () {
      final answers = questions.map((q) => q.correctIndex).toList();
      final score = QuizResultsScreen.calculateScore(questions, answers);
      expect(score, equals(questions.length));
    });

    test('scores 0 when all answers are wrong or unanswered', () {
      final wrongAnswers =
          questions.map((q) => (q.correctIndex + 1) % q.options.length).toList();
      expect(QuizResultsScreen.calculateScore(questions, wrongAnswers), 0);

      final unanswered = List<int?>.filled(questions.length, null);
      expect(QuizResultsScreen.calculateScore(questions, unanswered), 0);
    });

    test('scores partial credit accurately', () {
      final mixed = <int?>[
        questions[0].correctIndex,
        (questions[1].correctIndex + 1) % questions[1].options.length,
      ];
      expect(QuizResultsScreen.calculateScore(questions, mixed), 1);
    });
  });

  group('QuizResultsScreen widget tests', () {
    testWidgets('shows score, explanations, retry button, and review topic link',
        (WidgetTester tester) async {
      final questions = WorkoraQuizBank.questionsForTopic('topic_wages');
      final selectedAnswers = <int?>[
        questions[0].correctIndex,
        (questions[1].correctIndex + 1) % questions[1].options.length,
      ];
      var retried = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: QuizResultsScreen(
            title: 'Wages Quiz',
            result: QuizResult(
              topicId: 'topic_wages',
              correctCount: 1,
              totalQuestions: 2,
              completedAt: DateTime(2026, 12, 31),
            ),
            questions: questions,
            selectedAnswers: selectedAnswers,
            onRetry: () => retried = true,
          ),
        ),
      );

      expect(find.text('Score: 1 / 2 (50%)'), findsOneWidget);
      expect(find.text('Keep practicing'), findsOneWidget);
      expect(find.textContaining('Correct answer:'), findsNWidgets(2));
      expect(find.text(questions[0].explanation), findsOneWidget);
      expect(find.text(questions[1].explanation), findsOneWidget);
      expect(find.textContaining('Review: Minimum Wage & Timely Pay'), findsWidgets);

      await tester.tap(find.byKey(const Key('retake_quiz_button')));
      await tester.pump();
      expect(retried, isTrue);
    });
  });
}
