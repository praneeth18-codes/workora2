import 'package:flutter_test/flutter_test.dart';
import 'package:workora/data/workora_quiz_bank.dart';
import 'package:workora/data/workora_seed_data.dart';
import 'package:workora/models/quiz_question.dart';
import 'package:workora/models/quiz_result.dart';

void main() {
  group('WorkoraQuizBank data validation', () {
    test('all question IDs are unique and non-empty', () {
      final seenIds = <String>{};
      for (final q in WorkoraQuizBank.questions) {
        expect(q.id.trim(), isNotEmpty);
        expect(
          seenIds.add(q.id),
          isTrue,
          reason: 'Duplicate question id found: ${q.id}',
        );
      }
    });

    test('every question has valid options, correctIndex, and explanation', () {
      for (final q in WorkoraQuizBank.questions) {
        expect(q.question.trim(), isNotEmpty, reason: q.id);
        expect(q.explanation.trim(), isNotEmpty, reason: q.id);
        expect(q.options.length, greaterThanOrEqualTo(4), reason: q.id);
        expect(
          q.options.every((opt) => opt.trim().isNotEmpty),
          isTrue,
          reason: 'Empty option in ${q.id}',
        );
        expect(
          q.options.toSet().length,
          equals(q.options.length),
          reason: 'Duplicate options in ${q.id}',
        );
        expect(
          q.correctIndex,
          inInclusiveRange(0, q.options.length - 1),
          reason: 'Invalid correctIndex in ${q.id}',
        );
      }
    });

    test('every question links to a valid topic and each topic has >= 2 questions',
        () {
      final validTopicIds = WorkoraSeedData.topics.map((t) => t.id).toSet();

      for (final q in WorkoraQuizBank.questions) {
        expect(
          validTopicIds.contains(q.topicId),
          isTrue,
          reason: 'Unknown topicId "${q.topicId}" on ${q.id}',
        );
      }

      for (final topicId in validTopicIds) {
        final count = WorkoraQuizBank.questionsForTopic(topicId).length;
        expect(
          count,
          greaterThanOrEqualTo(2),
          reason: 'Expected at least 2 questions for $topicId, got $count',
        );
      }
    });
  });

  group('Quiz models helpers', () {
    test('QuizQuestion.isCorrect and correctAnswer work as expected', () {
      final question = WorkoraQuizBank.questions.first;
      expect(question.isCorrect(question.correctIndex), isTrue);
      expect(question.isCorrect(question.correctIndex + 1), isFalse);
      expect(question.correctAnswer, equals(question.options[question.correctIndex]));
    });

    test('QuizResult computes percentage and pass status', () {
      final passing = QuizResult(
        topicId: 'topic_wages',
        correctCount: 2,
        totalQuestions: 2,
        completedAt: DateTime(2026, 12, 31),
      );
      expect(passing.percentage, equals(100.0));
      expect(passing.passed, isTrue);

      final empty = QuizResult(
        topicId: 'topic_wages',
        correctCount: 0,
        totalQuestions: 0,
        completedAt: DateTime(2026, 12, 31),
      );
      expect(empty.percentage, equals(0.0));
      expect(empty.passed, isFalse);
    });
  });
}
