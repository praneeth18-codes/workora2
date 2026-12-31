import 'package:shared_preferences/shared_preferences.dart';

/// Persists bookmarked employee rights topic IDs locally using SharedPreferences.
class BookmarkStorageService {
  BookmarkStorageService({SharedPreferences? preferences})
      : _preferences = preferences;

  static const String storageKey = 'workora_saved_topic_ids';

  final SharedPreferences? _preferences;

  Future<SharedPreferences> _getPrefs() async {
    return _preferences ?? await SharedPreferences.getInstance();
  }

  Future<Set<String>> loadSavedTopicIds() async {
    final prefs = await _getPrefs();
    final list = prefs.getStringList(storageKey) ?? const <String>[];
    return list.toSet();
  }

  Future<void> saveTopicIds(Set<String> ids) async {
    final prefs = await _getPrefs();
    final sorted = ids.toList()..sort();
    await prefs.setStringList(storageKey, sorted);
  }

  Future<Set<String>> addBookmark(String topicId) async {
    final ids = await loadSavedTopicIds();
    ids.add(topicId);
    await saveTopicIds(ids);
    return ids;
  }

  Future<Set<String>> removeBookmark(String topicId) async {
    final ids = await loadSavedTopicIds();
    ids.remove(topicId);
    await saveTopicIds(ids);
    return ids;
  }

  Future<Set<String>> toggleBookmark(String topicId) async {
    final ids = await loadSavedTopicIds();
    if (ids.contains(topicId)) {
      ids.remove(topicId);
    } else {
      ids.add(topicId);
    }
    await saveTopicIds(ids);
    return ids;
  }
}
