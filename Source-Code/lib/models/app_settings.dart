/// User preferences stored locally for offline use.
class AppSettings {
  const AppSettings({
    this.themeMode = 'system',
    this.textScale = 1.0,
    this.disclaimerAccepted = false,
    this.dailyGoalTopics = 2,
    this.notificationsEnabled = true,
  });

  final String themeMode;
  final double textScale;
  final bool disclaimerAccepted;
  final int dailyGoalTopics;
  final bool notificationsEnabled;

  AppSettings copyWith({
    String? themeMode,
    double? textScale,
    bool? disclaimerAccepted,
    int? dailyGoalTopics,
    bool? notificationsEnabled,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      textScale: textScale ?? this.textScale,
      disclaimerAccepted: disclaimerAccepted ?? this.disclaimerAccepted,
      dailyGoalTopics: dailyGoalTopics ?? this.dailyGoalTopics,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }

  Map<String, dynamic> toJson() => {
        'themeMode': themeMode,
        'textScale': textScale,
        'disclaimerAccepted': disclaimerAccepted,
        'dailyGoalTopics': dailyGoalTopics,
        'notificationsEnabled': notificationsEnabled,
      };

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    final rawMode = json['themeMode'];
    final mode = (rawMode == 'light' || rawMode == 'dark' || rawMode == 'system')
        ? rawMode as String
        : 'system';

    final rawScale = json['textScale'];
    final scale = rawScale is num && rawScale >= 0.8 && rawScale <= 1.6
        ? rawScale.toDouble()
        : 1.0;

    final rawAccepted = json['disclaimerAccepted'];
    final accepted = rawAccepted is bool ? rawAccepted : false;

    final rawGoal = json['dailyGoalTopics'];
    final goal = rawGoal is num && rawGoal >= 1 && rawGoal <= 6
        ? rawGoal.toInt()
        : 2;

    final rawNotifications = json['notificationsEnabled'];
    final notifications =
        rawNotifications is bool ? rawNotifications : true;

    return AppSettings(
      themeMode: mode,
      textScale: scale,
      disclaimerAccepted: accepted,
      dailyGoalTopics: goal,
      notificationsEnabled: notifications,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is AppSettings &&
            other.themeMode == themeMode &&
            other.textScale == textScale &&
            other.disclaimerAccepted == disclaimerAccepted &&
            other.dailyGoalTopics == dailyGoalTopics &&
            other.notificationsEnabled == notificationsEnabled;
  }

  @override
  int get hashCode => Object.hash(
        themeMode,
        textScale,
        disclaimerAccepted,
        dailyGoalTopics,
        notificationsEnabled,
      );
}
