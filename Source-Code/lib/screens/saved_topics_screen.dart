import 'package:flutter/material.dart';
import '../data/workora_seed_data.dart';
import '../models/workora_models.dart';
import '../widgets/workora_components.dart';
import 'topic_detail_screen.dart';

/// Displays topics bookmarked by the user and allows removing or opening them.
class SavedTopicsScreen extends StatefulWidget {
  const SavedTopicsScreen({
    super.key,
    required this.savedTopicIds,
    required this.onToggleBookmark,
  });

  final Set<String> savedTopicIds;
  final ValueChanged<String> onToggleBookmark;

  @override
  State<SavedTopicsScreen> createState() => _SavedTopicsScreenState();
}

class _SavedTopicsScreenState extends State<SavedTopicsScreen> {
  late Set<String> _savedIds;

  @override
  void initState() {
    super.initState();
    _savedIds = Set<String>.from(widget.savedTopicIds);
  }

  @override
  void didUpdateWidget(covariant SavedTopicsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.savedTopicIds != widget.savedTopicIds) {
      _savedIds = Set<String>.from(widget.savedTopicIds);
    }
  }

  void _toggle(String topicId) {
    widget.onToggleBookmark(topicId);
    setState(() {
      if (_savedIds.contains(topicId)) {
        _savedIds.remove(topicId);
      } else {
        _savedIds.add(topicId);
      }
    });
  }

  String _categoryName(String categoryId) {
    return WorkoraSeedData.categories
        .firstWhere(
          (c) => c.id == categoryId,
          orElse: () => const RightCategory(
            id: '',
            name: 'General',
            description: '',
          ),
        )
        .name;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final savedTopics = WorkoraSeedData.topics
        .where((t) => _savedIds.contains(t.id))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Saved Topics')),
      body: SingleChildScrollView(
        child: WorkoraPageLayout(
          child: savedTopics.isEmpty
              ? WorkoraCard(
                  key: const Key('saved_topics_empty_state'),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.bookmark_border_rounded,
                          size: 44,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'No saved topics yet',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Bookmark topics while learning to keep them handy here offline.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    WorkoraSectionHeader(
                      title: 'Bookmarked (${savedTopics.length})',
                      subtitle: 'Tap a topic to read it or remove it from your saved list.',
                    ),
                    const SizedBox(height: 12),
                    ...savedTopics.map((topic) {
                      final categoryName = _categoryName(topic.categoryId);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: WorkoraCard(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => TopicDetailScreen(
                                  topic: topic,
                                  categoryName: categoryName,
                                  isBookmarked: _savedIds.contains(topic.id),
                                  onToggleBookmark: () => _toggle(topic.id),
                                ),
                              ),
                            );
                          },
                          semanticLabel: 'Open saved topic: ${topic.title}',
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      categoryName,
                                      style: theme.textTheme.labelMedium?.copyWith(
                                        color: theme.colorScheme.primary,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      topic.title,
                                      style: theme.textTheme.titleMedium,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      topic.summary,
                                      style: theme.textTheme.bodyMedium?.copyWith(
                                        color: theme.colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                key: Key('remove_bookmark_${topic.id}'),
                                tooltip: 'Remove bookmark',
                                icon: Icon(
                                  Icons.bookmark_remove_outlined,
                                  color: theme.colorScheme.primary,
                                ),
                                onPressed: () => _toggle(topic.id),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
        ),
      ),
    );
  }
}
