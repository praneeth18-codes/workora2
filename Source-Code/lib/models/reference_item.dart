/// Legal, statutory, or policy reference source for an employee right.
class ReferenceItem {
  const ReferenceItem({
    required this.id,
    required this.title,
    required this.jurisdictionOrScope,
    required this.summary,
    required this.citation,
  });

  final String id;
  final String title;
  final String jurisdictionOrScope;
  final String summary;
  final String citation;
}
