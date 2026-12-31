/// Represents an unlockable learning achievement badge in Workora.
class AchievementBadge {
  const AchievementBadge({
    required this.id,
    required this.title,
    required this.description,
    required this.xpReward,
  });

  final String id;
  final String title;
  final String description;
  final int xpReward;
}

/// Built-in catalog of Workora achievement badges.
class WorkoraBadges {
  WorkoraBadges._();

  static const List<AchievementBadge> all = [
    AchievementBadge(
      id: 'first_topic',
      title: 'First Step',
      description: 'Read your first employee rights topic.',
      xpReward: 25,
    ),
    AchievementBadge(
      id: 'first_quiz',
      title: 'Quiz Starter',
      description: 'Complete your first rights quiz.',
      xpReward: 25,
    ),
    AchievementBadge(
      id: 'streak_3',
      title: '3-Day Streak',
      description: 'Keep learning for 3 consecutive days.',
      xpReward: 50,
    ),
    AchievementBadge(
      id: 'explorer',
      title: 'Rights Explorer',
      description: 'Complete all 6 employee rights topics.',
      xpReward: 100,
    ),
  ];

  static AchievementBadge? byId(String id) {
    for (final badge in all) {
      if (badge.id == id) return badge;
    }
    return null;
  }
}
