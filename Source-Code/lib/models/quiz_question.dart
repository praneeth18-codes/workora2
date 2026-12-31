/// Multiple-choice quiz question linked to an employee rights topic.
class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.topicId,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final String topicId;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  /// Returns true when [selectedIndex] matches [correctIndex].
  bool isCorrect(int selectedIndex) => selectedIndex == correctIndex;

  /// Returns the text of the correct option.
  String get correctAnswer => options[correctIndex];
}
