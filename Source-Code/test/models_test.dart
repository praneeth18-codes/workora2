import 'package:flutter_test/flutter_test.dart';
import 'package:workora/models/workora_models.dart';

void main() {
  group('Workora Models', () {
    test('RightCategory stores unique id, name, and description', () {
      const category = RightCategory(
        id: 'cat_wages',
        name: 'Wages & Overtime',
        description: 'Pay, minimum wage, and overtime rules.',
      );

      expect(category.id, 'cat_wages');
      expect(category.name, 'Wages & Overtime');
      expect(category.description, isNotEmpty);
    });

    test('RightTopic links category, explanations, takeaways, and references', () {
      const topic = RightTopic(
        id: 'topic_overtime',
        categoryId: 'cat_wages',
        title: 'Overtime Pay',
        summary: 'Extra pay for hours worked beyond standard limits.',
        explanationSections: ['Section 1', 'Section 2'],
        keyTakeaways: ['Track all hours worked'],
        exampleIds: ['ex_overtime_1'],
        referenceIds: ['ref_flsa'],
      );

      expect(topic.id, 'topic_overtime');
      expect(topic.categoryId, 'cat_wages');
      expect(topic.explanationSections.length, 2);
      expect(topic.keyTakeaways, contains('Track all hours worked'));
      expect(topic.exampleIds, contains('ex_overtime_1'));
      expect(topic.referenceIds, contains('ref_flsa'));
    });

    test('WorkplaceExample and ReferenceItem preserve required fields', () {
      const example = WorkplaceExample(
        id: 'ex_overtime_1',
        topicId: 'topic_overtime',
        title: 'Unpaid after-hours messages',
        scenario: 'Manager asks for nightly report off the clock.',
        rightApplied: 'All required work time must be compensated.',
        actionSteps: ['Log the time', 'Raise with HR/payroll'],
      );

      const reference = ReferenceItem(
        id: 'ref_flsa',
        title: 'Fair Labor Standards Act',
        jurisdictionOrScope: 'Federal (US)',
        summary: 'Establishes minimum wage and overtime pay standards.',
        citation: '29 U.S.C. § 201 et seq.',
      );

      expect(example.id, isNot(equals(reference.id)));
      expect(example.actionSteps.length, 2);
      expect(reference.citation, contains('29 U.S.C.'));
    });
  });
}
