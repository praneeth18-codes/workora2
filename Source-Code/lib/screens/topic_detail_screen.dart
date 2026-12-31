import 'package:flutter/material.dart';
import '../data/workora_seed_data.dart';
import '../models/workora_models.dart';
import '../widgets/workora_components.dart';

class TopicDetailScreen extends StatefulWidget {
  const TopicDetailScreen({
    super.key,
    required this.topic,
    required this.categoryName,
    this.isBookmarked = false,
    this.onToggleBookmark,
  });

  final RightTopic topic;
  final String categoryName;
  final bool isBookmarked;
  final VoidCallback? onToggleBookmark;

  @override
  State<TopicDetailScreen> createState() => _TopicDetailScreenState();
}

class _TopicDetailScreenState extends State<TopicDetailScreen> {
  late bool _isBookmarked;

  @override
  void initState() {
    super.initState();
    _isBookmarked = widget.isBookmarked;
  }

  @override
  void didUpdateWidget(covariant TopicDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isBookmarked != widget.isBookmarked) {
      _isBookmarked = widget.isBookmarked;
    }
  }

  void _handleToggleBookmark() {
    widget.onToggleBookmark?.call();
    setState(() => _isBookmarked = !_isBookmarked);
  }

  @override
  Widget build(BuildContext context) {
    final topic = widget.topic;
    final categoryName = widget.categoryName;
    final theme = Theme.of(context);
    final examples = WorkoraSeedData.examples
        .where((e) => topic.exampleIds.contains(e.id))
        .toList();
    final references = WorkoraSeedData.references
        .where((r) => topic.referenceIds.contains(r.id))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
        actions: [
          if (widget.onToggleBookmark != null)
            IconButton(
              key: const Key('topic_detail_bookmark_button'),
              tooltip: _isBookmarked ? 'Remove bookmark' : 'Save topic',
              icon: Icon(
                _isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              ),
              onPressed: _handleToggleBookmark,
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: WorkoraPageLayout(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(topic.title, style: theme.textTheme.headlineMedium),
              const SizedBox(height: 8),
              Text(
                topic.summary,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),

              const WorkoraSectionHeader(title: 'Explanation'),
              const SizedBox(height: 8),
              ...topic.explanationSections.map(
                (section) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: WorkoraCard(
                    child: Text(section, style: theme.textTheme.bodyLarge),
                  ),
                ),
              ),
              const SizedBox(height: 8),

              const WorkoraSectionHeader(title: 'Key Takeaways'),
              const SizedBox(height: 8),
              WorkoraCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: topic.keyTakeaways
                      .map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.check_circle_outline,
                                size: 20,
                                color: theme.colorScheme.primary,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  item,
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),

              if (examples.isNotEmpty) ...[
                const SizedBox(height: 20),
                const WorkoraSectionHeader(title: 'Practical Example'),
                const SizedBox(height: 8),
                ...examples.map(
                  (ex) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: WorkoraCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(ex.title, style: theme.textTheme.titleMedium),
                          const SizedBox(height: 6),
                          Text(ex.scenario, style: theme.textTheme.bodyMedium),
                          const SizedBox(height: 8),
                          Text(
                            'Your Right: ${ex.rightApplied}',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (ex.actionSteps.isNotEmpty) ...[
                            const SizedBox(height: 10),
                            Text(
                              'Lawful Next Steps',
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: theme.colorScheme.primary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            ...ex.actionSteps.map(
                              (step) => Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('• '),
                                    Expanded(
                                      child: Text(
                                        step,
                                        style: theme.textTheme.bodyMedium,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ],

              if (references.isNotEmpty) ...[
                const SizedBox(height: 12),
                const WorkoraSectionHeader(title: 'Reference Sources'),
                const SizedBox(height: 8),
                ...references.map(
                  (ref) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: WorkoraCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(ref.title, style: theme.textTheme.titleMedium),
                          const SizedBox(height: 4),
                          Text(
                            '${ref.citation} • ${ref.jurisdictionOrScope}',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: theme.colorScheme.primary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(ref.summary, style: theme.textTheme.bodyMedium),
                        ],
                      ),
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 12),
              WorkoraCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      size: 20,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Educational Disclaimer: This content is for general educational purposes only and does not constitute legal advice. Laws vary by jurisdiction; consult a qualified attorney or labor agency for specific guidance.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
