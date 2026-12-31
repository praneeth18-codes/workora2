/// Summary of a completed quiz attempt for a topic.
class QuizResult {
  const QuizResult({
    required this.topicId,
    required this.correctCount,
    required this.totalQuestions,
    required this.completedAt,
  });

  final String topicId;
  final int correctCount;
  final int totalQuestions;
  final DateTime completedAt;

  /// Score percentage from 0 to 100.
  double get percentage =>
      totalQuestions == 0 ? 0.0 : (correctCount / totalQuestions) * 100.0;

  /// Whether the learner achieved a passing score (>= 70%).
  bool get passed => percentage >= 70.0;
}
