import 'package:flutter/material.dart';
import '../models/quiz_question.dart';
import '../models/quiz_result.dart';
import '../widgets/workora_components.dart';

/// Interactive multiple-choice quiz runner with progress indicator,
/// required answer selection before submission, instant feedback, and summary.
class QuizPlayScreen extends StatefulWidget {
  const QuizPlayScreen({
    super.key,
    required this.title,
    required this.topicId,
    required this.questions,
    this.onQuizCompleted,
  });

  final String title;
  final String topicId;
  final List<QuizQuestion> questions;
  final void Function(String topicId, int score)? onQuizCompleted;

  @override
  State<QuizPlayScreen> createState() => _QuizPlayScreenState();
}

class _QuizPlayScreenState extends State<QuizPlayScreen> {
  int _currentIndex = 0;
  int? _selectedOptionIndex;
  bool _submitted = false;
  int _correctCount = 0;
  bool _finished = false;

  void _selectOption(int index) {
    if (_submitted) return;
    setState(() => _selectedOptionIndex = index);
  }

  void _submitAnswer() {
    if (_selectedOptionIndex == null || _submitted) return;
    final question = widget.questions[_currentIndex];
    final isCorrect = question.isCorrect(_selectedOptionIndex!);
    setState(() {
      _submitted = true;
      if (isCorrect) _correctCount++;
    });
  }

  void _nextQuestion() {
    if (_currentIndex + 1 < widget.questions.length) {
      setState(() {
        _currentIndex++;
        _selectedOptionIndex = null;
        _submitted = false;
      });
    } else {
      widget.onQuizCompleted?.call(widget.topicId, _correctCount);
      setState(() => _finished = true);
    }
  }

  void _retakeQuiz() {
    setState(() {
      _currentIndex = 0;
      _selectedOptionIndex = null;
      _submitted = false;
      _correctCount = 0;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_finished) {
      final result = QuizResult(
        topicId: widget.topicId,
        correctCount: _correctCount,
        totalQuestions: widget.questions.length,
        completedAt: DateTime.now(),
      );
      return Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: SingleChildScrollView(
          child: WorkoraPageLayout(
            child: WorkoraCard(
              key: const Key('quiz_summary_card'),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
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
                  const SizedBox(height: 8),
                  Text(
                    'You scored ${result.correctCount} out of ${result.totalQuestions} (${result.percentage.round()}%)',
                    style: theme.textTheme.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      OutlinedButton.icon(
                        key: const Key('retake_quiz_button'),
                        onPressed: _retakeQuiz,
                        icon: const Icon(Icons.replay_rounded),
                        label: const Text('Retake'),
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
          ),
        ),
      );
    }

    final question = widget.questions[_currentIndex];
    final total = widget.questions.length;
    final progress = (_currentIndex + (_submitted ? 1 : 0)) / total;
    final isCorrect =
        _submitted && _selectedOptionIndex != null && question.isCorrect(_selectedOptionIndex!);

    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SingleChildScrollView(
        child: WorkoraPageLayout(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Question ${_currentIndex + 1} of $total',
                    style: theme.textTheme.labelLarge,
                  ),
                  Text(
                    'Score: $_correctCount',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  key: const Key('quiz_progress_indicator'),
                  value: progress,
                  minHeight: 8,
                ),
              ),
              const SizedBox(height: 20),

              // Question card
              WorkoraCard(
                child: Text(
                  question.question,
                  style: theme.textTheme.titleLarge,
                ),
              ),
              const SizedBox(height: 16),

              // Options list
              ...List.generate(question.options.length, (index) {
                final option = question.options[index];
                final isSelected = _selectedOptionIndex == index;
                final isOptionCorrect = index == question.correctIndex;

                Color? borderColor;
                Color? backgroundColor;
                IconData icon = isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked;

                if (_submitted) {
                  if (isOptionCorrect) {
                    borderColor = Colors.green;
                    backgroundColor = Colors.green.withValues(alpha: 0.12);
                    icon = Icons.check_circle;
                  } else if (isSelected && !isOptionCorrect) {
                    borderColor = theme.colorScheme.error;
                    backgroundColor = theme.colorScheme.errorContainer;
                    icon = Icons.cancel;
                  }
                } else if (isSelected) {
                  borderColor = theme.colorScheme.primary;
                  backgroundColor = theme.colorScheme.primaryContainer
                      .withValues(alpha: 0.35);
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Semantics(
                    button: true,
                    selected: isSelected,
                    label: 'Option ${index + 1}: $option',
                    child: Card(
                      key: Key('quiz_option_$index'),
                      clipBehavior: Clip.antiAlias,
                      color: backgroundColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: BorderSide(
                          color: borderColor ?? theme.colorScheme.outlineVariant,
                          width: (isSelected || (_submitted && isOptionCorrect))
                              ? 2
                              : 1,
                        ),
                      ),
                      child: InkWell(
                        onTap: _submitted ? null : () => _selectOption(index),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              Icon(icon),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  option,
                                  style: theme.textTheme.bodyLarge,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),

              // Feedback card after submission
              if (_submitted) ...[
                const SizedBox(height: 8),
                WorkoraCard(
                  key: const Key('quiz_feedback_card'),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            isCorrect ? Icons.check_circle : Icons.info_outline,
                            color: isCorrect
                                ? Colors.green
                                : theme.colorScheme.error,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            isCorrect ? 'Correct!' : 'Not quite right',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: isCorrect
                                  ? Colors.green
                                  : theme.colorScheme.error,
                            ),
                          ),
                        ],
                      ),
                      if (!isCorrect) ...[
                        const SizedBox(height: 6),
                        Text(
                          'Correct answer: ${question.correctAnswer}',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                      const SizedBox(height: 6),
                      Text(
                        question.explanation,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 16),
              if (!_submitted)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    FilledButton(
                      key: const Key('submit_answer_button'),
                      // Disabled until an option is selected
                      onPressed:
                          _selectedOptionIndex == null ? null : _submitAnswer,
                      child: const Text('Submit Answer'),
                    ),
                    if (_selectedOptionIndex == null) ...[
                      const SizedBox(height: 6),
                      Text(
                        'Select an answer before submitting.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ],
                )
              else
                SizedBox(
                  width: double.infinity,
                  child: WorkoraPrimaryButton(
                    label: _currentIndex + 1 < total
                        ? 'Next Question'
                        : 'View Results',
                    icon: Icons.arrow_forward_rounded,
                    onPressed: _nextQuestion,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
