import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:workora/core/app_identity.dart';
import 'package:workora/screens/splash_screen.dart';
import 'package:workora/theme/app_theme.dart';
import 'package:workora/widgets/workora_logo.dart';

void main() {
  group('AppIdentity constants', () {
    test('matches required Workora identity metadata', () {
      expect(AppIdentity.appName, 'Workora');
      expect(AppIdentity.applicationId, 'com.example.workora');
      expect(AppIdentity.version, '1.0.0');
      expect(AppIdentity.tagline, isNotEmpty);
    });
  });

  group('WorkoraLogo and WorkoraSplashScreen widget tests', () {
    testWidgets('WorkoraLogo renders with accessible semantic label',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: const Scaffold(
            body: Center(child: WorkoraLogo(size: 80)),
          ),
        ),
      );

      expect(find.byType(WorkoraLogo), findsOneWidget);
      expect(find.bySemanticsLabel('Workora logo'), findsOneWidget);
    });

    testWidgets('WorkoraSplashScreen shows branding then transitions to child',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: const WorkoraSplashScreen(
            duration: Duration(milliseconds: 500),
            child: Scaffold(body: Text('Home Loaded')),
          ),
        ),
      );

      expect(find.byKey(const Key('workora_splash_screen')), findsOneWidget);
      expect(find.text('Workora'), findsOneWidget);
      expect(find.byType(WorkoraLogo), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();

      expect(find.text('Home Loaded'), findsOneWidget);
      expect(find.byKey(const Key('workora_splash_screen')), findsNothing);
    });
  });
}
