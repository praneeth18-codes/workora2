import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:workora/screens/learn_screen.dart';
import 'package:workora/theme/app_theme.dart';

void main() {
  Widget buildSubject() {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      home: const Scaffold(body: LearnScreen()),
    );
  }

  testWidgets('LearnScreen renders topics, filters by category, and opens details',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildSubject());

    expect(find.text('Employee Rights Topics'), findsOneWidget);
    expect(find.text('Safe Workplace & Hazard Reporting'), findsOneWidget);
    expect(find.text('Minimum Wage & Timely Pay'), findsOneWidget);

    // Filter by Wages category
    await tester.tap(find.text('Wages'));
    await tester.pumpAndSettle();

    expect(find.text('Minimum Wage & Timely Pay'), findsOneWidget);
    expect(find.text('Safe Workplace & Hazard Reporting'), findsNothing);

    // Navigate to TopicDetailScreen
    await tester.tap(find.text('Minimum Wage & Timely Pay'));
    await tester.pumpAndSettle();

    expect(find.text('Explanation'), findsOneWidget);
    expect(find.text('Key Takeaways'), findsOneWidget);
  });

  testWidgets('Search filters topics by title, description, and tags',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildSubject());

    final searchField = find.byKey(const Key('topic_search_field'));

    // Search by title
    await tester.enterText(searchField, 'Overtime');
    await tester.pumpAndSettle();
    expect(find.text('Working Hours, Breaks & Overtime'), findsOneWidget);
    expect(find.text('Safe Workplace & Hazard Reporting'), findsNothing);

    // Search by description (summary)
    await tester.enterText(searchField, 'hazard-free');
    await tester.pumpAndSettle();
    expect(find.text('Safe Workplace & Hazard Reporting'), findsOneWidget);
    expect(find.text('Working Hours, Breaks & Overtime'), findsNothing);

    // Search by tag
    await tester.enterText(searchField, 'whistleblower');
    await tester.pumpAndSettle();
    expect(find.text('Filing Complaints & Anti-Retaliation'), findsOneWidget);
    expect(find.text('Safe Workplace & Hazard Reporting'), findsNothing);
  });

  testWidgets('Clear search button resets query and restores all topics',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildSubject());

    expect(find.byKey(const Key('clear_search_button')), findsNothing);

    await tester.enterText(find.byKey(const Key('topic_search_field')), 'ppe');
    await tester.pumpAndSettle();

    expect(find.text('Safe Workplace & Hazard Reporting'), findsOneWidget);
    expect(find.text('Minimum Wage & Timely Pay'), findsNothing);
    expect(find.byKey(const Key('clear_search_button')), findsOneWidget);

    await tester.tap(find.byKey(const Key('clear_search_button')));
    await tester.pumpAndSettle();

    expect(find.text('Safe Workplace & Hazard Reporting'), findsOneWidget);
    expect(find.text('Minimum Wage & Timely Pay'), findsOneWidget);
  });

  testWidgets('Shows no-results message and Clear filters button when unmatched',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildSubject());

    await tester.enterText(
      find.byKey(const Key('topic_search_field')),
      'xyznonexistent',
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('no_results_card')), findsOneWidget);
    expect(find.text('No topics found for "xyznonexistent".'), findsOneWidget);
    expect(find.byKey(const Key('clear_filters_button')), findsOneWidget);

    await tester.tap(find.byKey(const Key('clear_filters_button')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('no_results_card')), findsNothing);
    expect(find.text('Safe Workplace & Hazard Reporting'), findsOneWidget);
  });

  testWidgets('Combines category filter with search query',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildSubject());

    // Select Wages category and search for a tag belonging to Workplace Safety
    await tester.tap(find.text('Wages'));
    await tester.enterText(find.byKey(const Key('topic_search_field')), 'osha');
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('no_results_card')), findsOneWidget);

    // Clear filters restores both
    await tester.tap(find.byKey(const Key('clear_filters_button')));
    await tester.pumpAndSettle();

    expect(find.text('Minimum Wage & Timely Pay'), findsOneWidget);
    expect(find.text('Safe Workplace & Hazard Reporting'), findsOneWidget);
  });
}
