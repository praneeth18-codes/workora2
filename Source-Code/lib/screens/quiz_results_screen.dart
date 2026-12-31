import 'package:flutter/material.dart';
import '../data/workora_seed_data.dart';
import '../models/quiz_question.dart';
import '../models/quiz_result.dart';
import '../models/workora_models.dart';
import '../widgets/workora_components.dart';
import 'topic_detail_screen.dart';

/// Displays quiz score summary, per-question correct answers & explanations,
/// and actions to retry the quiz or review related employee rights topics.
class QuizResultsScreen extends StatelessWidget {
  const QuizResultsScreen({
    super.key,
    required this.title,
    required this.result,
    required this.questions,
    required this.selectedAnswers,
    required this.onRetry,
  });

  final String title;
  final QuizResult result;
  final List<QuizQuestion> questions;
  final List<int?> selectedAnswers;
  final VoidCallback onRetry;

  RightTopic? _findTopic(String topicId) {
    for (final topic in WorkoraSeedData.topics) {
      if (topic.id == topicId) return topic;
    }
    return null;
  }

  String _categoryName(String categoryId) {
    return WorkoraSeedData.categories
        .firstWhere(
          (c) => c.id == categoryId,
          orElse: () => const RightCategory(
            id: '',
            name: 'General',
            description: '',
          ),
        )
        .name;
  }

  /// Calculates the number of correct answers for [questions] and [answers].
  static int calculateScore(
    List<QuizQuestion> questions,
    List<int?> answers,
  ) {
    var score = 0;
    final limit =
        questions.length < answers.length ? questions.length : answers.length;
    for (var i = 0; i < limit; i++) {
      final selected = answers[i];
      if (selected != null && questions[i].isCorrect(selected)) {
        score++;
      }
    }
    return score;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final percentage = result.percentage.round();

    return Scaffold(
      appBar: AppBar(title: Text('$title — Results')),
      body: SingleChildScrollView(
        child: WorkoraPageLayout(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Score summary card
              WorkoraCard(
                key: const Key('quiz_summary_card'),
                child: Column(
                  children: [
                    Icon(
                      result.passed
                          ? Icons.emoji_events_rounded
                          : Icons.menu_book_rounded,
                      size: 56,
                      color: result.passed
                          ? theme.colorScheme.primary
                          : theme.colorScheme.secondary,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      result.passed ? 'Great job!' : 'Keep practicing',
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Score: ${result.correctCount} / ${result.totalQuestions} ($percentage%)',
                      style: theme.textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: result.totalQuestions == 0
                            ? 0
                            : result.correctCount / result.totalQuestions,
                        minHeight: 8,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        OutlinedButton.icon(
                          key: const Key('retake_quiz_button'),
                          onPressed: onRetry,
                          icon: const Icon(Icons.replay_rounded),
                          label: const Text('Retry Quiz'),
                        ),
                        const SizedBox(width: 12),
                        WorkoraPrimaryButton(
                          label: 'Done',
                          icon: Icons.check_rounded,
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Question-by-question review
              const WorkoraSectionHeader(
                title: 'Answer Review',
                subtitle: 'Check correct answers, explanations, and related topics.',
              ),
              const SizedBox(height: 12),
              ...List.generate(questions.length, (index) {
                final question = questions[index];
                final selected = index < selectedAnswers.length
                    ? selectedAnswers[index]
                    : null;
                final isCorrect =
                    selected != null && question.isCorrect(selected);
                final selectedText = (selected != null &&
                        selected >= 0 &&
                        selected < question.options.length)
                    ? question.options[selected]
                    : 'No answer selected';
                final topic = _findTopic(question.topicId);

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: WorkoraCard(
                    key: Key('result_item_$index'),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              isCorrect ? Icons.check_circle : Icons.cancel,
                              color: isCorrect
                                  ? Colors.green
                                  : theme.colorScheme.error,
                              size: 22,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Q${index + 1}. ${question.question}',
                                style: theme.textTheme.titleMedium,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (!isCorrect) ...[
                          Text(
                            'Your answer: $selectedText',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.error,
                            ),
                          ),
                          const SizedBox(height: 4),
                        ],
                        Text(
                          'Correct answer: ${question.correctAnswer}',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.green.shade700,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          question.explanation,
                          style: theme.textTheme.bodyMedium,
                        ),
                        if (topic != null) ...[
                          const SizedBox(height: 8),
                          TextButton.icon(
                            key: Key('review_topic_${topic.id}_$index'),
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => TopicDetailScreen(
                                    topic: topic,
                                    categoryName: _categoryName(topic.categoryId),
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.menu_book_outlined, size: 18),
                            label: Text('Review: ${topic.title}'),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
