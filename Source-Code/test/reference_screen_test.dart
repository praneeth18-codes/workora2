import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:workora/screens/reference_screen.dart';
import 'package:workora/theme/app_theme.dart';

void main() {
  Widget buildSubject() {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      home: const Scaffold(body: ReferenceScreen()),
    );
  }

  group('ReferenceScreen widget tests', () {
    testWidgets('displays offline indicator, official sources, and examples',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildSubject());

      expect(find.textContaining('Available offline'), findsOneWidget);
      expect(find.text('Fair Labor Standards Act (FLSA)'), findsOneWidget);
      expect(find.textContaining('29 U.S.C. § 201'), findsOneWidget);
      expect(find.text('Practical Examples'), findsWidgets);
      expect(find.text('Related Topics'), findsWidgets);
      expect(find.textContaining('Educational Disclaimer:'), findsOneWidget);
    });

    testWidgets('filters by search query across statutes and examples',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildSubject());

      final searchField = find.byKey(const Key('reference_search_field'));

      // Search by statute name
      await tester.enterText(searchField, 'OSHA');
      await tester.pumpAndSettle();
      expect(
        find.text('Occupational Safety and Health Act (OSH Act)'),
        findsOneWidget,
      );
      expect(find.text('Fair Labor Standards Act (FLSA)'), findsNothing);

      // Search by practical example keyword
      await tester.enterText(searchField, 'branded shirt');
      await tester.pumpAndSettle();
      expect(find.text('Fair Labor Standards Act (FLSA)'), findsOneWidget);
      expect(
        find.text('Occupational Safety and Health Act (OSH Act)'),
        findsNothing,
      );

      // Clear search button restores all references
      await tester.tap(find.byKey(const Key('clear_reference_search_button')));
      await tester.pumpAndSettle();
      expect(
        find.text('Occupational Safety and Health Act (OSH Act)'),
        findsOneWidget,
      );
      expect(find.text('Fair Labor Standards Act (FLSA)'), findsOneWidget);
    });

    testWidgets('filters by category chip and handles no-results state',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildSubject());

      await tester.tap(find.text('Leave'));
      await tester.pumpAndSettle();
      expect(
        find.text('Family and Medical Leave Act (FMLA)'),
        findsOneWidget,
      );
      expect(find.text('Fair Labor Standards Act (FLSA)'), findsNothing);

      // Combine with unmatched search query
      await tester.enterText(
        find.byKey(const Key('reference_search_field')),
        'xyznonexistent',
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('reference_no_results_card')), findsOneWidget);

      await tester.tap(find.byKey(const Key('clear_reference_filters_button')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('reference_no_results_card')), findsNothing);
      expect(find.text('Fair Labor Standards Act (FLSA)'), findsOneWidget);
    });

    testWidgets('opens related TopicDetailScreen when tapping topic chip',
        (WidgetTester tester) async {
      await tester.pumpWidget(buildSubject());

      final topicChip = find.byKey(const Key('ref_ref_osha_topic_topic_safety'));
      await tester.ensureVisible(topicChip);
      await tester.tap(topicChip);
      await tester.pumpAndSettle();

      expect(find.text('Explanation'), findsOneWidget);
      expect(find.text('Key Takeaways'), findsOneWidget);
    });
  });
}
