/// Core employee right topic with explanations, key takeaways, and linked items.
class RightTopic {
  const RightTopic({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.summary,
    required this.explanationSections,
    required this.keyTakeaways,
    this.exampleIds = const [],
    this.referenceIds = const [],
    this.tags = const [],
  });

  final String id;
  final String categoryId;
  final String title;
  final String summary;
  final List<String> explanationSections;
  final List<String> keyTakeaways;
  final List<String> exampleIds;
  final List<String> referenceIds;
  final List<String> tags;
}
