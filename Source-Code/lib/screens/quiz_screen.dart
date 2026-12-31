import 'package:flutter/material.dart';
import '../data/workora_quiz_bank.dart';
import '../data/workora_seed_data.dart';
import '../models/quiz_question.dart';
import '../widgets/workora_components.dart';
import 'quiz_play_screen.dart';

/// Displays available quizzes by topic and an all-topics review quiz.
class QuizScreen extends StatelessWidget {
  const QuizScreen({
    super.key,
    this.quizBestScores = const <String, int>{},
    this.onQuizCompleted,
  });

  final Map<String, int> quizBestScores;
  final void Function(String topicId, int score)? onQuizCompleted;

  void _startQuiz(
    BuildContext context, {
    required String title,
    required String topicId,
    required List<QuizQuestion> questions,
  }) {
    if (questions.isEmpty) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => QuizPlayScreen(
          title: title,
          topicId: topicId,
          questions: questions,
          onQuizCompleted: onQuizCompleted,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final allQuestions = WorkoraQuizBank.questions;
    final allBest = quizBestScores['all_topics'];

    return SingleChildScrollView(
      child: WorkoraPageLayout(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const WorkoraSectionHeader(
              title: 'Knowledge Quizzes',
              subtitle: 'Test your understanding with instant feedback and explanations.',
            ),
            const SizedBox(height: 16),

            // All-topics quiz card
            WorkoraCard(
              onTap: () => _startQuiz(
                context,
                title: 'All Topics Quiz',
                topicId: 'all_topics',
                questions: allQuestions,
              ),
              semanticLabel: 'Start All Topics Quiz (${allQuestions.length} questions)',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          'Full Rights Review',
                          style: theme.textTheme.titleMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (allBest != null) ...[
                        const SizedBox(width: 8),
                        Text(
                          'Best: $allBest/${allQuestions.length}',
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Practice all ${allQuestions.length} questions across every employee rights topic.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 12),
                  WorkoraPrimaryButton(
                    label: 'Start Full Quiz',
                    icon: Icons.play_arrow_rounded,
                    onPressed: () => _startQuiz(
                      context,
                      title: 'All Topics Quiz',
                      topicId: 'all_topics',
                      questions: allQuestions,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            const WorkoraSectionHeader(title: 'Quizzes by Topic'),
            const SizedBox(height: 10),
            ...WorkoraSeedData.topics.map((topic) {
              final questions = WorkoraQuizBank.questionsForTopic(topic.id);
              final bestScore = quizBestScores[topic.id];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: WorkoraCard(
                  onTap: () => _startQuiz(
                    context,
                    title: topic.title,
                    topicId: topic.id,
                    questions: questions,
                  ),
                  semanticLabel: 'Start quiz for ${topic.title}',
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: theme.colorScheme.primaryContainer,
                        child: Icon(
                          Icons.quiz_outlined,
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(topic.title, style: theme.textTheme.titleMedium),
                            const SizedBox(height: 2),
                            Text(
                              '${questions.length} question${questions.length == 1 ? '' : 's'}'
                              '${bestScore != null ? ' • Best: $bestScore/${questions.length}' : ''}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
