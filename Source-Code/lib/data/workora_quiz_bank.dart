import '../models/quiz_question.dart';

/// Offline question bank aligned with all Workora employee rights topics.
class WorkoraQuizBank {
  WorkoraQuizBank._();

  static const List<QuizQuestion> questions = [
    // Workplace Safety (topic_safety)
    QuizQuestion(
      id: 'q_safety_1',
      topicId: 'topic_safety',
      question:
          'When chemical-resistant gloves are required to safely handle cleaning solvents, who generally must pay for them?',
      options: [
        'The employer at no cost to the employee',
        'The employee through a payroll deduction',
        'Half by the employee and half by the supervisor',
        'No one is required to supply them',
      ],
      correctIndex: 0,
      explanation:
          'Employers must provide required personal protective equipment (PPE) at no cost where hazards demand it.',
    ),
    QuizQuestion(
      id: 'q_safety_2',
      topicId: 'topic_safety',
      question:
          'What is the best first step after spotting an unsafe workplace hazard?',
      options: [
        'Ignore it unless someone is injured',
        'Report it promptly in writing so there is a clear record',
        'Wait until your annual performance review',
        'Post about it publicly before notifying anyone',
      ],
      correctIndex: 1,
      explanation:
          'Reporting hazards promptly in writing creates a clear record and allows the employer to fix the issue quickly. Retaliation for good-faith safety reports is prohibited.',
    ),

    // Fair Treatment (topic_fair_treatment)
    QuizQuestion(
      id: 'q_fair_1',
      topicId: 'topic_fair_treatment',
      question:
          'Which of the following is generally protected from workplace discrimination?',
      options: [
        'Protected traits such as race, religion, sex, age, or disability',
        'Repeatedly missing shift start times without notice',
        'Refusing all job duties unrelated to safety',
        'Ignoring written company project deadlines',
      ],
      correctIndex: 0,
      explanation:
          'Equal employment opportunity laws prohibit basing hiring, pay, promotion, or termination decisions on protected characteristics.',
    ),
    QuizQuestion(
      id: 'q_fair_2',
      topicId: 'topic_fair_treatment',
      question:
          'If you experience workplace harassment, why should you document dates, witnesses, and exact statements?',
      options: [
        'To build a factual record for HR or external agency review',
        'So you can delete the messages immediately after',
        'Because verbal reports are never allowed',
        'Only managers are permitted to keep notes',
      ],
      correctIndex: 0,
      explanation:
          'Detailed, contemporaneous records help substantiate complaints during internal investigations or external equal-opportunity filings.',
    ),

    // Wages (topic_wages)
    QuizQuestion(
      id: 'q_wages_1',
      topicId: 'topic_wages',
      question:
          'When federal, state, and local minimum wage rates differ, which rate generally applies?',
      options: [
        'The lowest rate among the three',
        'The highest applicable rate',
        'Whichever rate the employer prefers',
        'The average of all three rates',
      ],
      correctIndex: 1,
      explanation:
          'Employees are generally entitled to the highest minimum wage established by federal, state, or local law.',
    ),
    QuizQuestion(
      id: 'q_wages_2',
      topicId: 'topic_wages',
      question:
          'Can an employer deduct the cost of a mandatory uniform if it drops your pay below minimum wage?',
      options: [
        'Yes, as long as the uniform has a logo',
        'Yes, during the first 90 days of employment',
        'No, required uniform deductions cannot drop pay below minimum wage',
        'Only if paid by cash instead of check',
      ],
      correctIndex: 2,
      explanation:
          'Deductions for employer-required uniforms or tools generally may not reduce an employee’s effective wage below the statutory minimum.',
    ),

    // Working Hours (topic_hours)
    QuizQuestion(
      id: 'q_hours_1',
      topicId: 'topic_hours',
      question:
          'A manager asks you to clock out at 9:00 PM and spend 20 minutes locking up. How should that time be treated?',
      options: [
        'Unpaid volunteer time',
        'Compensable working time that must be recorded and paid',
        'Paid only if it exceeds two hours in a night',
        'Counted toward next month’s vacation balance',
      ],
      correctIndex: 1,
      explanation:
          'All required work performed before or after a shift—such as mandatory closing duties—counts as compensable hours worked.',
    ),
    QuizQuestion(
      id: 'q_hours_2',
      topicId: 'topic_hours',
      question:
          'For non-exempt employees under federal standards, overtime pay is commonly triggered after how many hours in a workweek?',
      options: [
        '30 hours',
        '35 hours',
        '40 hours',
        '60 hours',
      ],
      correctIndex: 2,
      explanation:
          'Non-exempt workers are commonly entitled to overtime (often 1.5x regular rate) for hours worked beyond 40 in a workweek; some jurisdictions also have daily overtime rules.',
    ),

    // Leave (topic_leave)
    QuizQuestion(
      id: 'q_leave_1',
      topicId: 'topic_leave',
      question:
          'How should an employer treat legally protected accrued sick leave?',
      options: [
        'As a disciplinary violation automatically',
        'As protected time off without penalizing the employee',
        'By permanently lowering the employee’s hourly rate',
        'By revoking all future annual leave',
      ],
      correctIndex: 1,
      explanation:
          'Where statutory sick leave applies, employers must not penalize employees or assign attendance points for taking protected leave.',
    ),
    QuizQuestion(
      id: 'q_leave_2',
      topicId: 'topic_leave',
      question:
          'When planning to take protected family or medical leave, what should employees do when possible?',
      options: [
        'Provide required notice as early as practicable',
        'Wait until after returning to mention the absence',
        'Ask a friend to cancel the shift instead',
        'Avoid keeping any copies of submitted requests',
      ],
      correctIndex: 0,
      explanation:
          'Providing advance notice as early as practicable helps employers comply with leave protections and coordinate coverage.',
    ),

    // Workplace Complaints (topic_complaints)
    QuizQuestion(
      id: 'q_complaints_1',
      topicId: 'topic_complaints',
      question:
          'What does anti-retaliation protection cover in most private-sector workplaces?',
      options: [
        'Good-faith complaints and protected discussions about pay or conditions',
        'Never following safety procedures',
        'Repeatedly refusing legitimate scheduled shifts',
        'Sharing confidential customer credit card numbers',
      ],
      correctIndex: 0,
      explanation:
          'Employees are generally protected against retaliation for filing good-faith complaints, participating in investigations, or discussing wages and working conditions.',
    ),
    QuizQuestion(
      id: 'q_complaints_2',
      topicId: 'topic_complaints',
      question:
          'Why should you pay attention to filing deadlines when escalating a complaint to an external labor agency?',
      options: [
        'External agencies only accept complaints on Fridays',
        'Statutes of limitations limit how long you have to file',
        'Deadlines only apply to managers',
        'Filing earlier cancels internal HR protections',
      ],
      correctIndex: 1,
      explanation:
          'Government labor agencies enforce strict filing deadlines (statutes of limitations), so keeping written records and acting promptly is important.',
    ),
  ];

  /// Returns all quiz questions belonging to [topicId].
  static List<QuizQuestion> questionsForTopic(String topicId) {
    return questions.where((q) => q.topicId == topicId).toList();
  }

  /// Unique topic IDs represented in the question bank.
  static Set<String> get topicIds => questions.map((q) => q.topicId).toSet();
}
