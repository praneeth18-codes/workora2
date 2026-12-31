/// Tracks the user's offline learning progress across topics and quizzes.
class LearningProgress {
  const LearningProgress({
    this.completedTopicIds = const <String>{},
    this.quizBestScores = const <String, int>{},
    this.lastOpenedTopicId,
  });

  final Set<String> completedTopicIds;
  final Map<String, int> quizBestScores;
  final String? lastOpenedTopicId;

  LearningProgress copyWith({
    Set<String>? completedTopicIds,
    Map<String, int>? quizBestScores,
    String? lastOpenedTopicId,
  }) {
    return LearningProgress(
      completedTopicIds: completedTopicIds ?? this.completedTopicIds,
      quizBestScores: quizBestScores ?? this.quizBestScores,
      lastOpenedTopicId: lastOpenedTopicId ?? this.lastOpenedTopicId,
    );
  }

  Map<String, dynamic> toJson() => {
        'completedTopicIds': (completedTopicIds.toList()..sort()),
        'quizBestScores': quizBestScores,
        'lastOpenedTopicId': lastOpenedTopicId,
      };

  factory LearningProgress.fromJson(Map<String, dynamic> json) {
    final rawTopics = json['completedTopicIds'];
    final completed = rawTopics is List
        ? rawTopics.whereType<String>().toSet()
        : <String>{};

    final rawScores = json['quizBestScores'];
    final scores = <String, int>{};
    if (rawScores is Map) {
      rawScores.forEach((key, value) {
        if (key is String && value is num) {
          scores[key] = value.toInt();
        }
      });
    }

    final rawLast = json['lastOpenedTopicId'];
    final lastOpened = rawLast is String ? rawLast : null;

    return LearningProgress(
      completedTopicIds: completed,
      quizBestScores: scores,
      lastOpenedTopicId: lastOpened,
    );
  }
}
