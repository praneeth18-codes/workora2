import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workora/app.dart';
import 'package:workora/models/learning_progress.dart';
import 'package:workora/screens/home_screen.dart';
import 'package:workora/theme/app_theme.dart';
import 'package:workora/widgets/workora_components.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('WorkoraBreakpoints helper tests', () {
    test('classifies mobile, tablet, and web widths accurately', () {
      expect(WorkoraBreakpoints.isMobile(360), isTrue);
      expect(WorkoraBreakpoints.isTablet(800), isTrue);
      expect(WorkoraBreakpoints.isWeb(1280), isTrue);

      expect(
        WorkoraBreakpoints.maxContentWidth(1280),
        greaterThan(WorkoraBreakpoints.maxContentWidth(800)),
      );
      expect(
        WorkoraBreakpoints.maxContentWidth(800),
        greaterThan(WorkoraBreakpoints.maxContentWidth(360)),
      );
    });
  });

  group('Adaptive navigation layout tests', () {
    testWidgets('uses NavigationBar on mobile width (360px)',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const WorkoraApp());
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('adaptive_navigation_bar')), findsOneWidget);
      expect(find.byKey(const Key('adaptive_navigation_rail')), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('uses NavigationRail on tablet width (800px)',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(800, 1024);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const WorkoraApp());
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('adaptive_navigation_rail')), findsOneWidget);
      expect(find.byKey(const Key('adaptive_navigation_bar')), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('uses extended NavigationRail on web width (1280px)',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const WorkoraApp());
      await tester.pumpAndSettle();

      final rail = tester.widget<NavigationRail>(
        find.byKey(const Key('adaptive_navigation_rail')),
      );
      expect(rail.extended, isTrue);
      expect(tester.takeException(), isNull);
    });
  });

  group('Accessibility and overflow tests', () {
    testWidgets('HomeScreen renders without overflow on narrow screen at 1.4x text scale',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(320, 740);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: MediaQuery(
            data: const MediaQueryData(
              size: Size(320, 740),
              textScaler: TextScaler.linear(1.4),
            ),
            child: Scaffold(
              body: HomeScreen(
                onNavigateTab: (_) {},
                progress: const LearningProgress(
                  completedTopicIds: {'topic_safety'},
                  xpPoints: 145,
                  currentStreak: 3,
                  longestStreak: 5,
                  earnedBadgeIds: {'first_topic', 'streak_3'},
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.bySemanticsLabel(RegExp('Level 2, 145 XP')), findsOneWidget);
      expect(
        find.bySemanticsLabel(RegExp('Daily streak 3 days')),
        findsOneWidget,
      );
    });

    testWidgets('AppTheme enforces minimum 48dp touch target on buttons',
        (WidgetTester tester) async {
      final theme = AppTheme.lightTheme;
      expect(
        theme.filledButtonTheme.style?.minimumSize?.resolve({})?.height,
        greaterThanOrEqualTo(48),
      );
      expect(
        theme.outlinedButtonTheme.style?.minimumSize?.resolve({})?.height,
        greaterThanOrEqualTo(48),
      );
      expect(
        theme.iconButtonTheme.style?.minimumSize?.resolve({})?.height,
        greaterThanOrEqualTo(48),
      );
    });
  });
}
