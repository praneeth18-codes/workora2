/// User preferences stored locally for offline use.
class AppSettings {
  const AppSettings({
    this.themeMode = 'system',
    this.textScale = 1.0,
    this.disclaimerAccepted = false,
  });

  final String themeMode;
  final double textScale;
  final bool disclaimerAccepted;

  AppSettings copyWith({
    String? themeMode,
    double? textScale,
    bool? disclaimerAccepted,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      textScale: textScale ?? this.textScale,
      disclaimerAccepted: disclaimerAccepted ?? this.disclaimerAccepted,
    );
  }

  Map<String, dynamic> toJson() => {
        'themeMode': themeMode,
        'textScale': textScale,
        'disclaimerAccepted': disclaimerAccepted,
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

    return AppSettings(
      themeMode: mode,
      textScale: scale,
      disclaimerAccepted: accepted,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is AppSettings &&
            other.themeMode == themeMode &&
            other.textScale == textScale &&
            other.disclaimerAccepted == disclaimerAccepted;
  }

  @override
  int get hashCode => Object.hash(themeMode, textScale, disclaimerAccepted);
}
