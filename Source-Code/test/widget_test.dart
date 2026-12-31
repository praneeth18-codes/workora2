import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workora/app.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('WorkoraApp shell renders all 4 navigation destinations',
      (WidgetTester tester) async {
    await tester.pumpWidget(const WorkoraApp());
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsWidgets);
    expect(find.text('Learn'), findsWidgets);
    expect(find.text('Quiz'), findsWidgets);
    expect(find.text('Reference'), findsWidgets);
    expect(find.text('Welcome to Workora'), findsOneWidget);
    expect(find.byKey(const Key('open_settings_button')), findsOneWidget);
  });
}
