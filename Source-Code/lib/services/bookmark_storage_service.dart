import 'package:shared_preferences/shared_preferences.dart';
import 'offline_storage_repository.dart';

/// Persists bookmarked employee rights topic IDs locally.
/// Delegates to [OfflineStorageRepository] for consistent error handling
/// and a single offline storage key.
class BookmarkStorageService {
  BookmarkStorageService({SharedPreferences? preferences})
      : _repository = OfflineStorageRepository(
          preferencesProvider:
              preferences != null ? () async => preferences : null,
        );

  static const String storageKey = OfflineStorageRepository.bookmarksKey;

  final OfflineStorageRepository _repository;

  Future<Set<String>> loadSavedTopicIds() => _repository.loadBookmarks();

  Future<void> saveTopicIds(Set<String> ids) => _repository.saveBookmarks(ids);

  Future<Set<String>> addBookmark(String topicId) async {
    final ids = await _repository.loadBookmarks();
    ids.add(topicId);
    await _repository.saveBookmarks(ids);
    return ids;
  }

  Future<Set<String>> removeBookmark(String topicId) async {
    final ids = await _repository.loadBookmarks();
    ids.remove(topicId);
    await _repository.saveBookmarks(ids);
    return ids;
  }

  Future<Set<String>> toggleBookmark(String topicId) =>
      _repository.toggleBookmark(topicId);
}
