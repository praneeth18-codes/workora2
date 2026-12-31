import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workora/models/app_settings.dart';
import 'package:workora/screens/settings_screen.dart';
import 'package:workora/services/offline_storage_repository.dart';
import 'package:workora/theme/app_theme.dart';

void main() {
  group('SettingsScreen widget tests', () {
    testWidgets('updates theme mode, font size, daily goal, and notifications',
        (WidgetTester tester) async {
      AppSettings latest = const AppSettings();

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: SettingsScreen(
            settings: latest,
            onSettingsChanged: (updated) => latest = updated,
            onResetLocalData: () async {},
          ),
        ),
      );

      // Select Dark theme
      await tester.tap(find.text('Dark'));
      await tester.pumpAndSettle();
      expect(latest.themeMode, 'dark');

      // Select 4 topics daily goal
      await tester.ensureVisible(find.byKey(const Key('daily_goal_4')));
      await tester.tap(find.byKey(const Key('daily_goal_4')));
      await tester.pumpAndSettle();
      expect(latest.dailyGoalTopics, 4);

      // Toggle notifications off
      await tester.ensureVisible(find.byKey(const Key('notifications_switch')));
      await tester.tap(find.byKey(const Key('notifications_switch')));
      await tester.pumpAndSettle();
      expect(latest.notificationsEnabled, isFalse);

      // Adjust font size slider
      final slider = find.byKey(const Key('font_scale_slider'));
      await tester.ensureVisible(slider);
      await tester.drag(slider, const Offset(100, 0));
      await tester.pumpAndSettle();
      expect(latest.textScale, greaterThan(1.0));
    });

    testWidgets('confirms local data reset before clearing state',
        (WidgetTester tester) async {
      var resetCalled = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: SettingsScreen(
            settings: const AppSettings(themeMode: 'dark', dailyGoalTopics: 5),
            onSettingsChanged: (_) {},
            onResetLocalData: () async => resetCalled = true,
          ),
        ),
      );

      final resetButton = find.byKey(const Key('reset_local_data_button'));
      await tester.ensureVisible(resetButton);
      await tester.tap(resetButton);
      await tester.pumpAndSettle();

      expect(find.text('Reset Local Data?'), findsOneWidget);
      await tester.tap(find.byKey(const Key('confirm_reset_data_button')));
      await tester.pumpAndSettle();

      expect(resetCalled, isTrue);
      expect(find.text('Local data has been reset.'), findsOneWidget);
    });
  });

  group('AppSettings offline persistence tests', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('persists dailyGoalTopics and notificationsEnabled', () async {
      final repo = OfflineStorageRepository();
      const custom = AppSettings(
        themeMode: 'light',
        textScale: 1.3,
        dailyGoalTopics: 5,
        notificationsEnabled: false,
      );

      await repo.saveSettings(custom);
      final loaded = await OfflineStorageRepository().loadSettings();

      expect(loaded, equals(custom));
    });
  });
}
