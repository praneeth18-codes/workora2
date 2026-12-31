import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workora/models/app_settings.dart';
import 'package:workora/models/learning_progress.dart';
import 'package:workora/services/offline_storage_repository.dart';

void main() {
  group('OfflineStorageRepository read/write tests', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('reads and writes bookmarks offline', () async {
      final repo = OfflineStorageRepository();

      expect(await repo.loadBookmarks(), isEmpty);
      expect(repo.lastError, isNull);

      final saved = await repo.saveBookmarks({'topic_wages', 'topic_safety'});
      expect(saved, isTrue);

      final reloaded = await OfflineStorageRepository().loadBookmarks();
      expect(reloaded, equals({'topic_wages', 'topic_safety'}));

      final toggledOff = await repo.toggleBookmark('topic_wages');
      expect(toggledOff, equals({'topic_safety'}));
    });

    test('reads and writes AppSettings offline', () async {
      final repo = OfflineStorageRepository();

      final defaults = await repo.loadSettings();
      expect(defaults, equals(const AppSettings()));

      const updated = AppSettings(
        themeMode: 'dark',
        textScale: 1.2,
        disclaimerAccepted: true,
      );
      expect(await repo.saveSettings(updated), isTrue);

      final reloaded = await OfflineStorageRepository().loadSettings();
      expect(reloaded, equals(updated));
      expect(repo.lastError, isNull);
    });

    test('reads and writes LearningProgress and preserves best quiz score',
        () async {
      final repo = OfflineStorageRepository();

      final initial = await repo.loadLearningProgress();
      expect(initial.completedTopicIds, isEmpty);
      expect(initial.quizBestScores, isEmpty);

      await repo.markTopicCompleted('topic_safety');
      await repo.recordQuizScore('topic_safety', 3);
      await repo.recordQuizScore('topic_safety', 2); // lower score ignored
      await repo.recordQuizScore('topic_safety', 5); // higher score saved

      final reloaded = await OfflineStorageRepository().loadLearningProgress();
      expect(reloaded.completedTopicIds, contains('topic_safety'));
      expect(reloaded.lastOpenedTopicId, 'topic_safety');
      expect(reloaded.quizBestScores['topic_safety'], 5);
    });

    test('clearAll removes bookmarks, settings, and learning progress',
        () async {
      final repo = OfflineStorageRepository();
      await repo.saveBookmarks({'topic_leave'});
      await repo.saveSettings(const AppSettings(themeMode: 'light'));
      await repo.saveLearningProgress(
        const LearningProgress(completedTopicIds: {'topic_leave'}),
      );

      expect(await repo.clearAll(), isTrue);
      expect(await repo.loadBookmarks(), isEmpty);
      expect(await repo.loadSettings(), equals(const AppSettings()));
      expect((await repo.loadLearningProgress()).completedTopicIds, isEmpty);
    });
  });

  group('OfflineStorageRepository error handling', () {
    test('returns safe defaults when stored JSON is corrupted', () async {
      SharedPreferences.setMockInitialValues({
        OfflineStorageRepository.settingsKey: '{not valid json',
        OfflineStorageRepository.progressKey: '[]',
      });

      final repo = OfflineStorageRepository();

      final settings = await repo.loadSettings();
      expect(settings, equals(const AppSettings()));
      expect(repo.lastError, isNotNull);

      final progress = await repo.loadLearningProgress();
      expect(progress.completedTopicIds, isEmpty);
      expect(progress.quizBestScores, isEmpty);
      expect(repo.lastError, isNotNull);
    });

    test('catches storage provider failures without throwing', () async {
      final failingRepo = OfflineStorageRepository(
        preferencesProvider: () => Future.error(Exception('disk unavailable')),
      );

      expect(await failingRepo.loadBookmarks(), isEmpty);
      expect(failingRepo.lastError, contains('loadBookmarks failed'));

      expect(await failingRepo.saveBookmarks({'topic_wages'}), isFalse);
      expect(failingRepo.lastError, contains('saveBookmarks failed'));

      expect(await failingRepo.loadSettings(), equals(const AppSettings()));
      expect(failingRepo.lastError, contains('loadSettings failed'));

      expect(await failingRepo.saveSettings(const AppSettings()), isFalse);
      expect(failingRepo.lastError, contains('saveSettings failed'));

      final progress = await failingRepo.loadLearningProgress();
      expect(progress.completedTopicIds, isEmpty);
      expect(failingRepo.lastError, contains('loadLearningProgress failed'));

      expect(await failingRepo.clearAll(), isFalse);
      expect(failingRepo.lastError, contains('clearAll failed'));
    });
  });
}
