import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workora/services/bookmark_storage_service.dart';

void main() {
  group('BookmarkStorageService persistence tests', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('returns empty set when no bookmarks exist', () async {
      final service = BookmarkStorageService();
      final saved = await service.loadSavedTopicIds();
      expect(saved, isEmpty);
    });

    test('adds and persists bookmarks across service instances', () async {
      final writer = BookmarkStorageService();
      await writer.addBookmark('topic_wages');
      await writer.addBookmark('topic_safety');

      final reader = BookmarkStorageService();
      final saved = await reader.loadSavedTopicIds();
      expect(saved, containsAll(['topic_wages', 'topic_safety']));
      expect(saved.length, 2);
    });

    test('does not duplicate bookmarks when added twice', () async {
      final service = BookmarkStorageService();
      await service.addBookmark('topic_leave');
      await service.addBookmark('topic_leave');

      final saved = await service.loadSavedTopicIds();
      expect(saved, equals({'topic_leave'}));
    });

    test('removes bookmarks and persists removal', () async {
      final service = BookmarkStorageService();
      await service.addBookmark('topic_wages');
      await service.addBookmark('topic_hours');

      await service.removeBookmark('topic_wages');

      final reloaded = await BookmarkStorageService().loadSavedTopicIds();
      expect(reloaded, equals({'topic_hours'}));
    });

    test('toggleBookmark adds when absent and removes when present', () async {
      final service = BookmarkStorageService();

      final afterAdd = await service.toggleBookmark('topic_complaints');
      expect(afterAdd, contains('topic_complaints'));

      final afterRemove = await service.toggleBookmark('topic_complaints');
      expect(afterRemove, isNot(contains('topic_complaints')));
    });
  });
}
