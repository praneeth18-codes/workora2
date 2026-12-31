import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_settings.dart';
import '../models/learning_progress.dart';

/// Unified offline-first repository for Workora bookmarks, user settings,
/// and learning progress. All operations work without internet access and
/// handle storage/serialization errors gracefully.
class OfflineStorageRepository {
  OfflineStorageRepository({
    Future<SharedPreferences> Function()? preferencesProvider,
  }) : _preferencesProvider =
            preferencesProvider ?? SharedPreferences.getInstance;

  static const String bookmarksKey = 'workora_saved_topic_ids';
  static const String settingsKey = 'workora_app_settings';
  static const String progressKey = 'workora_learning_progress';

  final Future<SharedPreferences> Function() _preferencesProvider;

  String? _lastError;

  /// Holds the most recent storage error message, or `null` if the last
  /// operation succeeded.
  String? get lastError => _lastError;

  void _clearError() => _lastError = null;

  void _recordError(String operation, Object error) {
    _lastError = '$operation failed: $error';
  }

  // ---------------------------------------------------------------------------
  // Bookmarks
  // ---------------------------------------------------------------------------

  Future<Set<String>> loadBookmarks() async {
    try {
      final prefs = await _preferencesProvider();
      final list = prefs.getStringList(bookmarksKey) ?? const <String>[];
      _clearError();
      return list.toSet();
    } catch (e) {
      _recordError('loadBookmarks', e);
      return <String>{};
    }
  }

  Future<bool> saveBookmarks(Set<String> topicIds) async {
    try {
      final prefs = await _preferencesProvider();
      final sorted = topicIds.toList()..sort();
      final ok = await prefs.setStringList(bookmarksKey, sorted);
      _clearError();
      return ok;
    } catch (e) {
      _recordError('saveBookmarks', e);
      return false;
    }
  }

  Future<Set<String>> toggleBookmark(String topicId) async {
    final ids = await loadBookmarks();
    if (ids.contains(topicId)) {
      ids.remove(topicId);
    } else {
      ids.add(topicId);
    }
    await saveBookmarks(ids);
    return ids;
  }

  // ---------------------------------------------------------------------------
  // Settings
  // ---------------------------------------------------------------------------

  Future<AppSettings> loadSettings() async {
    try {
      final prefs = await _preferencesProvider();
      final raw = prefs.getString(settingsKey);
      if (raw == null || raw.isEmpty) {
        _clearError();
        return const AppSettings();
      }
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) {
        _recordError('loadSettings', 'Unexpected settings format');
        return const AppSettings();
      }
      _clearError();
      return AppSettings.fromJson(decoded);
    } catch (e) {
      _recordError('loadSettings', e);
      return const AppSettings();
    }
  }

  Future<bool> saveSettings(AppSettings settings) async {
    try {
      final prefs = await _preferencesProvider();
      final encoded = jsonEncode(settings.toJson());
      final ok = await prefs.setString(settingsKey, encoded);
      _clearError();
      return ok;
    } catch (e) {
      _recordError('saveSettings', e);
      return false;
    }
  }

  // ---------------------------------------------------------------------------
  // Learning Progress
  // ---------------------------------------------------------------------------

  Future<LearningProgress> loadLearningProgress() async {
    try {
      final prefs = await _preferencesProvider();
      final raw = prefs.getString(progressKey);
      if (raw == null || raw.isEmpty) {
        _clearError();
        return const LearningProgress();
      }
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) {
        _recordError('loadLearningProgress', 'Unexpected progress format');
        return const LearningProgress();
      }
      _clearError();
      return LearningProgress.fromJson(decoded);
    } catch (e) {
      _recordError('loadLearningProgress', e);
      return const LearningProgress();
    }
  }

  Future<bool> saveLearningProgress(LearningProgress progress) async {
    try {
      final prefs = await _preferencesProvider();
      final encoded = jsonEncode(progress.toJson());
      final ok = await prefs.setString(progressKey, encoded);
      _clearError();
      return ok;
    } catch (e) {
      _recordError('saveLearningProgress', e);
      return false;
    }
  }

  Future<LearningProgress> markTopicCompleted(String topicId) async {
    final current = await loadLearningProgress();
    final updatedCompleted = Set<String>.from(current.completedTopicIds)
      ..add(topicId);
    final updated = current.copyWith(
      completedTopicIds: updatedCompleted,
      lastOpenedTopicId: topicId,
    );
    await saveLearningProgress(updated);
    return updated;
  }

  Future<LearningProgress> recordQuizScore(String topicId, int score) async {
    final current = await loadLearningProgress();
    final updatedScores = Map<String, int>.from(current.quizBestScores);
    final existing = updatedScores[topicId] ?? 0;
    if (score > existing || !updatedScores.containsKey(topicId)) {
      updatedScores[topicId] = score;
    }
    final updated = current.copyWith(quizBestScores: updatedScores);
    await saveLearningProgress(updated);
    return updated;
  }

  // ---------------------------------------------------------------------------
  // Maintenance
  // ---------------------------------------------------------------------------

  Future<bool> clearAll() async {
    try {
      final prefs = await _preferencesProvider();
      await prefs.remove(bookmarksKey);
      await prefs.remove(settingsKey);
      await prefs.remove(progressKey);
      _clearError();
      return true;
    } catch (e) {
      _recordError('clearAll', e);
      return false;
    }
  }
}
