import '../models/workora_models.dart';

/// Offline-first educational content for Workora covering 6 core employee rights areas.
class WorkoraSeedData {
  WorkoraSeedData._();

  static const List<RightCategory> categories = [
    RightCategory(
      id: 'cat_safety',
      name: 'Workplace Safety',
      description: 'Safe working conditions, hazard reporting, and protective equipment.',
    ),
    RightCategory(
      id: 'cat_fair_treatment',
      name: 'Fair Treatment',
      description: 'Protection against discrimination, harassment, and retaliation.',
    ),
    RightCategory(
      id: 'cat_wages',
      name: 'Wages',
      description: 'Minimum wage, timely pay, and lawful deductions.',
    ),
    RightCategory(
      id: 'cat_hours',
      name: 'Working Hours',
      description: 'Standard workweeks, rest breaks, and overtime compensation.',
    ),
    RightCategory(
      id: 'cat_leave',
      name: 'Leave',
      description: 'Sick leave, annual leave, parental leave, and medical time off.',
    ),
    RightCategory(
      id: 'cat_complaints',
      name: 'Workplace Complaints',
      description: 'Grievance procedures, whistleblower protections, and external filings.',
    ),
  ];

  static const List<RightTopic> topics = [
    RightTopic(
      id: 'topic_safety',
      categoryId: 'cat_safety',
      title: 'Safe Workplace & Hazard Reporting',
      summary: 'Employers must maintain a hazard-free environment and provide necessary safety training and gear.',
      explanationSections: [
        'Employers have a legal duty to identify workplace hazards, provide appropriate personal protective equipment (PPE) at no cost where required, and train workers on safe procedures.',
        'Employees have the right to report unsafe conditions without fear of retaliation and, in cases of imminent danger, may have the right to refuse unsafe work until it is corrected.',
      ],
      keyTakeaways: [
        'Report hazards promptly in writing so there is a clear record.',
        'Employers generally cannot charge employees for required safety gear.',
        'Retaliation for reporting a safety concern is prohibited.',
      ],
      exampleIds: ['ex_safety_1'],
      referenceIds: ['ref_osha'],
      tags: ['ppe', 'hazards', 'osha', 'safety', 'retaliation'],
    ),
    RightTopic(
      id: 'topic_fair_treatment',
      categoryId: 'cat_fair_treatment',
      title: 'Equal Opportunity & Anti-Harassment',
      summary: 'Protection from discrimination and harassment based on protected characteristics.',
      explanationSections: [
        'Employment decisions—hiring, pay, promotions, and termination—must not be based on protected traits such as race, color, religion, sex, national origin, age, or disability.',
        'Employers must take reasonable steps to prevent and promptly address workplace harassment.',
      ],
      keyTakeaways: [
        'Document dates, witnesses, and exact statements if harassment occurs.',
        'Use internal HR reporting channels first when safe, or escalate externally.',
      ],
      exampleIds: ['ex_fair_1'],
      referenceIds: ['ref_eeoc'],
      tags: ['discrimination', 'harassment', 'accommodation', 'eeoc', 'equality'],
    ),
    RightTopic(
      id: 'topic_wages',
      categoryId: 'cat_wages',
      title: 'Minimum Wage & Timely Pay',
      summary: 'Right to receive at least the statutory minimum wage on regular paydays without unlawful deductions.',
      explanationSections: [
        'Employees must be paid at least the applicable minimum wage (federal, state, or local—whichever is highest) for all hours worked.',
        'Employers cannot make unauthorized deductions that reduce pay below minimum wage or withhold earned wages after separation.',
      ],
      keyTakeaways: [
        'Check pay stubs regularly for hours, rates, and deductions.',
        'Where local or state minimum wage exceeds national rates, the higher rate applies.',
      ],
      exampleIds: ['ex_wages_1'],
      referenceIds: ['ref_flsa'],
      tags: ['minimum wage', 'pay', 'paycheck', 'deductions', 'flsa'],
    ),
    RightTopic(
      id: 'topic_hours',
      categoryId: 'cat_hours',
      title: 'Working Hours, Breaks & Overtime',
      summary: 'Rules governing standard workweeks, meal/rest breaks, and overtime pay.',
      explanationSections: [
        'Non-exempt employees are generally entitled to overtime pay (commonly 1.5x regular rate) for hours worked beyond 40 in a workweek, and some jurisdictions also require daily overtime.',
        'All time spent performing required duties—including pre-shift prep or mandatory post-shift cleanup—counts as compensable hours worked.',
      ],
      keyTakeaways: [
        'Off-the-clock work requested or permitted by a manager must be paid.',
        'Keep a personal log of start, break, and end times.',
      ],
      exampleIds: ['ex_hours_1'],
      referenceIds: ['ref_flsa'],
      tags: ['overtime', 'breaks', 'off-the-clock', 'workweek', 'schedule'],
    ),
    RightTopic(
      id: 'topic_leave',
      categoryId: 'cat_leave',
      title: 'Sick, Annual & Family Leave',
      summary: 'Job-protected time off for personal illness, family care, or statutory holidays.',
      explanationSections: [
        'Depending on jurisdiction and employer size, employees may be entitled to paid sick leave, annual vacation, or unpaid job-protected family and medical leave.',
        'Employers must not penalize employees for taking legally protected leave.',
      ],
      keyTakeaways: [
        'Provide required notice as early as practicable.',
        'Check both national law and local/state ordinances for paid sick leave.',
      ],
      exampleIds: ['ex_leave_1'],
      referenceIds: ['ref_fmla'],
      tags: ['sick leave', 'vacation', 'parental', 'medical', 'fmla'],
    ),
    RightTopic(
      id: 'topic_complaints',
      categoryId: 'cat_complaints',
      title: 'Filing Complaints & Anti-Retaliation',
      summary: 'How to raise workplace grievances internally or with labor agencies safely.',
      explanationSections: [
        'Employees can file internal grievances through HR or a union representative, or submit formal complaints to government labor agencies.',
        'Anti-retaliation laws protect workers who file good-faith complaints, participate in investigations, or discuss wages with coworkers.',
      ],
      keyTakeaways: [
        'Keep copies of all written complaints and responses.',
        'Deadlines (statutes of limitations) apply to external agency filings.',
      ],
      exampleIds: ['ex_complaints_1'],
      referenceIds: ['ref_nlra'],
      tags: ['grievance', 'whistleblower', 'hr', 'retaliation', 'nlra'],
    ),
  ];

  static const List<WorkplaceExample> examples = [
    WorkplaceExample(
      id: 'ex_safety_1',
      topicId: 'topic_safety',
      title: 'Missing protective gloves for chemical handling',
      scenario: 'A warehouse worker is asked to handle cleaning solvents without chemical-resistant gloves.',
      rightApplied: 'Employers must provide required PPE and a safe work environment before assigning hazardous tasks.',
      actionSteps: [
        'Inform the supervisor that required PPE is missing.',
        'Request the proper gloves before handling the chemicals.',
        'Escalate to the safety officer or labor inspector if unresolved.',
      ],
    ),
    WorkplaceExample(
      id: 'ex_fair_1',
      topicId: 'topic_fair_treatment',
      title: 'Denied promotion after requesting disability accommodation',
      scenario: 'An employee with a documented medical condition requests an ergonomic chair and is later passed over for promotion without performance reasons.',
      rightApplied: 'Employees have the right to reasonable accommodation and protection from retaliation.',
      actionSteps: [
        'Save written accommodation requests and performance reviews.',
        'Request a written explanation for the promotion decision.',
        'File an internal HR review or external equal-opportunity complaint.',
      ],
    ),
    WorkplaceExample(
      id: 'ex_wages_1',
      topicId: 'topic_wages',
      title: 'Uniform cost deducted below minimum wage',
      scenario: 'A retail store deducts the cost of a mandatory branded shirt, dropping the employee’s effective hourly pay below minimum wage.',
      rightApplied: 'Deductions for employer-required uniforms cannot reduce wages below the statutory minimum.',
      actionSteps: [
        'Calculate effective hourly pay after the deduction.',
        'Contact payroll/HR in writing requesting reimbursement.',
      ],
    ),
    WorkplaceExample(
      id: 'ex_hours_1',
      topicId: 'topic_hours',
      title: 'Unpaid 20-minute closing duties after clocking out',
      scenario: 'A manager instructs staff to clock out at 9:00 PM but stay until 9:20 PM to lock up and count the register.',
      rightApplied: 'All required work time must be recorded and paid, including overtime if applicable.',
      actionSteps: [
        'Record actual departure times.',
        'Request time-card correction from payroll.',
      ],
    ),
    WorkplaceExample(
      id: 'ex_leave_1',
      topicId: 'topic_leave',
      title: 'Penalized for using accrued paid sick leave',
      scenario: 'An employee calls in sick with a fever and receives an attendance warning despite having accrued paid sick hours.',
      rightApplied: 'Protected sick leave cannot be counted as an unexcused absence where statutory sick leave applies.',
      actionSteps: [
        'Reference the company sick-leave policy and local ordinance.',
        'Ask HR to remove the attendance point.',
      ],
    ),
    WorkplaceExample(
      id: 'ex_complaints_1',
      topicId: 'topic_complaints',
      title: 'Hours cut after discussing pay with coworkers',
      scenario: 'Two associates compare hourly rates during lunch; the next week, their shifts are cut in half.',
      rightApplied: 'Discussing wages and working conditions with coworkers is protected concerted activity.',
      actionSteps: [
        'Document previous schedules and the sudden reduction.',
        'File a complaint with HR or the relevant labor relations board.',
      ],
    ),
  ];

  static const List<ReferenceItem> references = [
    ReferenceItem(
      id: 'ref_osha',
      title: 'Occupational Safety and Health Act (OSH Act)',
      jurisdictionOrScope: 'Federal (US) — state plans may add stricter rules',
      summary: 'Requires employers to provide a workplace free from recognized hazards and protects workers who report safety issues.',
      citation: '29 U.S.C. § 651 et seq.',
    ),
    ReferenceItem(
      id: 'ref_eeoc',
      title: 'Title VII & Equal Employment Opportunity Laws',
      jurisdictionOrScope: 'Federal (US) — state/local human rights laws may cover smaller employers',
      summary: 'Prohibits workplace discrimination, harassment, and retaliation based on protected characteristics.',
      citation: '42 U.S.C. § 2000e et seq.',
    ),
    ReferenceItem(
      id: 'ref_flsa',
      title: 'Fair Labor Standards Act (FLSA)',
      jurisdictionOrScope: 'Federal (US) — state/city minimum wage and daily overtime laws may be higher',
      summary: 'Establishes minimum wage, overtime pay eligibility, recordkeeping, and youth employment standards.',
      citation: '29 U.S.C. § 201 et seq.',
    ),
    ReferenceItem(
      id: 'ref_fmla',
      title: 'Family and Medical Leave Act (FMLA)',
      jurisdictionOrScope: 'Federal (US) — state paid family/sick leave programs may also apply',
      summary: 'Provides eligible employees with job-protected leave for qualifying family and medical reasons.',
      citation: '29 U.S.C. § 2601 et seq.',
    ),
    ReferenceItem(
      id: 'ref_nlra',
      title: 'National Labor Relations Act (NLRA)',
      jurisdictionOrScope: 'Federal (US) — applies to most private-sector workplaces',
      summary: 'Protects employees’ rights to discuss wages, working conditions, and organize or file collective grievances.',
      citation: '29 U.S.C. § 151 et seq.',
    ),
  ];
}
