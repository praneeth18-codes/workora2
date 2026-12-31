/// Tracks the user's offline learning progress, XP, streaks, and badges.
class LearningProgress {
  const LearningProgress({
    this.completedTopicIds = const <String>{},
    this.quizBestScores = const <String, int>{},
    this.lastOpenedTopicId,
    this.xpPoints = 0,
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.lastActiveDate,
    this.earnedBadgeIds = const <String>{},
  });

  final Set<String> completedTopicIds;
  final Map<String, int> quizBestScores;
  final String? lastOpenedTopicId;
  final int xpPoints;
  final int currentStreak;
  final int longestStreak;

  /// ISO calendar date string (`YYYY-MM-DD`) of the user's most recent activity.
  final String? lastActiveDate;
  final Set<String> earnedBadgeIds;

  /// Current learner level derived from XP (100 XP per level).
  int get level => (xpPoints ~/ 100) + 1;

  /// Progress fraction (0.0–1.0) toward the next level.
  double get levelProgress => (xpPoints % 100) / 100.0;

  LearningProgress copyWith({
    Set<String>? completedTopicIds,
    Map<String, int>? quizBestScores,
    String? lastOpenedTopicId,
    int? xpPoints,
    int? currentStreak,
    int? longestStreak,
    String? lastActiveDate,
    Set<String>? earnedBadgeIds,
  }) {
    return LearningProgress(
      completedTopicIds: completedTopicIds ?? this.completedTopicIds,
      quizBestScores: quizBestScores ?? this.quizBestScores,
      lastOpenedTopicId: lastOpenedTopicId ?? this.lastOpenedTopicId,
      xpPoints: xpPoints ?? this.xpPoints,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      lastActiveDate: lastActiveDate ?? this.lastActiveDate,
      earnedBadgeIds: earnedBadgeIds ?? this.earnedBadgeIds,
    );
  }

  Map<String, dynamic> toJson() => {
        'completedTopicIds': (completedTopicIds.toList()..sort()),
        'quizBestScores': quizBestScores,
        'lastOpenedTopicId': lastOpenedTopicId,
        'xpPoints': xpPoints,
        'currentStreak': currentStreak,
        'longestStreak': longestStreak,
        'lastActiveDate': lastActiveDate,
        'earnedBadgeIds': (earnedBadgeIds.toList()..sort()),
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

    final rawXp = json['xpPoints'];
    final xp = rawXp is num && rawXp >= 0 ? rawXp.toInt() : 0;

    final rawStreak = json['currentStreak'];
    final streak = rawStreak is num && rawStreak >= 0 ? rawStreak.toInt() : 0;

    final rawLongest = json['longestStreak'];
    final longest =
        rawLongest is num && rawLongest >= 0 ? rawLongest.toInt() : streak;

    final rawDate = json['lastActiveDate'];
    final activeDate = rawDate is String ? rawDate : null;

    final rawBadges = json['earnedBadgeIds'];
    final badges = rawBadges is List
        ? rawBadges.whereType<String>().toSet()
        : <String>{};

    return LearningProgress(
      completedTopicIds: completed,
      quizBestScores: scores,
      lastOpenedTopicId: lastOpened,
      xpPoints: xp,
      currentStreak: streak,
      longestStreak: longest,
      lastActiveDate: activeDate,
      earnedBadgeIds: badges,
    );
  }
}
