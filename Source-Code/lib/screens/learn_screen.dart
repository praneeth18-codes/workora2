import 'package:flutter/material.dart';
import '../data/workora_seed_data.dart';
import '../models/workora_models.dart';
import '../widgets/workora_components.dart';
import 'saved_topics_screen.dart';
import 'topic_detail_screen.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({
    super.key,
    this.savedTopicIds = const <String>{},
    this.onToggleBookmark,
  });

  final Set<String> savedTopicIds;
  final ValueChanged<String>? onToggleBookmark;

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String? _selectedCategoryId;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _searchQuery = '');
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
      _selectedCategoryId = null;
    });
  }

  List<RightTopic> _filterTopics() {
    final query = _searchQuery.trim().toLowerCase();
    return WorkoraSeedData.topics.where((topic) {
      final matchesCategory = _selectedCategoryId == null ||
          topic.categoryId == _selectedCategoryId;
      if (!matchesCategory) return false;
      if (query.isEmpty) return true;

      final inTitle = topic.title.toLowerCase().contains(query);
      final inSummary = topic.summary.toLowerCase().contains(query);
      final inTags = topic.tags.any((tag) => tag.toLowerCase().contains(query));
      return inTitle || inSummary || inTags;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final categories = WorkoraSeedData.categories;
    final topics = _filterTopics();
    final hasActiveFilters =
        _searchQuery.trim().isNotEmpty || _selectedCategoryId != null;

    return SingleChildScrollView(
      child: WorkoraPageLayout(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(
                  child: WorkoraSectionHeader(
                    title: 'Employee Rights Topics',
                    subtitle: 'Search or filter by category, then tap a topic to read details.',
                  ),
                ),
                if (widget.onToggleBookmark != null)
                  TextButton.icon(
                    key: const Key('open_saved_topics_button'),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => SavedTopicsScreen(
                            savedTopicIds: widget.savedTopicIds,
                            onToggleBookmark: widget.onToggleBookmark!,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.bookmarks_outlined),
                    label: Text('Saved (${widget.savedTopicIds.length})'),
                  ),
              ],
            ),
            const SizedBox(height: 12),

            // Search bar with clear control
            Semantics(
              label: 'Search employee rights topics by title, description, or tag',
              child: TextField(
                key: const Key('topic_search_field'),
                controller: _searchController,
                onChanged: (value) => setState(() => _searchQuery = value),
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Search titles, descriptions, or tags...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          key: const Key('clear_search_button'),
                          tooltip: 'Clear search',
                          icon: const Icon(Icons.clear),
                          onPressed: _clearSearch,
                        )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Category filter chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: const Text('All'),
                      selected: _selectedCategoryId == null,
                      onSelected: (_) =>
                          setState(() => _selectedCategoryId = null),
                    ),
                  ),
                  ...categories.map(
                    (cat) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(cat.name),
                        selected: _selectedCategoryId == cat.id,
                        onSelected: (_) =>
                            setState(() => _selectedCategoryId = cat.id),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Responsive topic cards
            if (topics.isNotEmpty)
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 560;
                  if (!isWide) {
                    return Column(
                      children: topics
                          .map(
                            (topic) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: _TopicCard(
                                topic: topic,
                                categoryName: _categoryName(topic.categoryId),
                                onTap: () => _openTopic(context, topic),
                              ),
                            ),
                          )
                          .toList(),
                    );
                  }

                  return Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: topics
                        .map(
                          (topic) => SizedBox(
                            width: (constraints.maxWidth - 12) / 2,
                            child: _TopicCard(
                              topic: topic,
                              categoryName: _categoryName(topic.categoryId),
                              isBookmarked:
                                  widget.savedTopicIds.contains(topic.id),
                              onToggleBookmark: widget.onToggleBookmark == null
                                  ? null
                                  : () => widget.onToggleBookmark!(topic.id),
                              onTap: () => _openTopic(context, topic),
                            ),
                          ),
                        )
                        .toList(),
                  );
                },
              )
            else
              WorkoraCard(
                key: const Key('no_results_card'),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.search_off_rounded,
                        size: 40,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _searchQuery.trim().isNotEmpty
                            ? 'No topics found for "${_searchQuery.trim()}".'
                            : 'No topics found for this category.',
                        style: theme.textTheme.titleMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Try a different keyword, tag, or clear your filters.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      if (hasActiveFilters) ...[
                        const SizedBox(height: 16),
                        OutlinedButton.icon(
                          key: const Key('clear_filters_button'),
                          onPressed: _clearFilters,
                          icon: const Icon(Icons.filter_alt_off_outlined),
                          label: const Text('Clear filters'),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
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

  void _openTopic(BuildContext context, RightTopic topic) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TopicDetailScreen(
          topic: topic,
          categoryName: _categoryName(topic.categoryId),
          isBookmarked: widget.savedTopicIds.contains(topic.id),
          onToggleBookmark: widget.onToggleBookmark == null
              ? null
              : () => widget.onToggleBookmark!(topic.id),
        ),
      ),
    );
  }
}

class _TopicCard extends StatelessWidget {
  const _TopicCard({
    required this.topic,
    required this.categoryName,
    required this.onTap,
    this.isBookmarked = false,
    this.onToggleBookmark,
  });

  final RightTopic topic;
  final String categoryName;
  final VoidCallback onTap;
  final bool isBookmarked;
  final VoidCallback? onToggleBookmark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return WorkoraCard(
      onTap: onTap,
      semanticLabel: '$categoryName: ${topic.title}',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: theme.colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  categoryName,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSecondaryContainer,
                  ),
                ),
              ),
              if (onToggleBookmark != null)
                IconButton(
                  key: Key('bookmark_topic_${topic.id}'),
                  tooltip: isBookmarked ? 'Remove bookmark' : 'Save topic',
                  icon: Icon(
                    isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                    color: theme.colorScheme.primary,
                  ),
                  onPressed: onToggleBookmark,
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(topic.title, style: theme.textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(
            topic.summary,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          if (topic.tags.isNotEmpty) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: topic.tags
                  .take(3)
                  .map(
                    (tag) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '#$tag',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'Read details',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.arrow_forward_rounded,
                size: 18,
                color: theme.colorScheme.primary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
