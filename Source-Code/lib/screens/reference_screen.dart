import 'package:flutter/material.dart';
import '../data/workora_seed_data.dart';
import '../models/workora_models.dart';
import '../widgets/workora_components.dart';
import 'topic_detail_screen.dart';

/// Offline-accessible Reference screen with searchable employee rights,
/// official government sources, category filters, practical examples,
/// and links to related topic detail screens.
class ReferenceScreen extends StatefulWidget {
  const ReferenceScreen({super.key});

  @override
  State<ReferenceScreen> createState() => _ReferenceScreenState();
}

class _ReferenceScreenState extends State<ReferenceScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String? _selectedCategoryId;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
      _selectedCategoryId = null;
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

  List<RightTopic> _relatedTopics(String referenceId) {
    return WorkoraSeedData.topics
        .where((topic) => topic.referenceIds.contains(referenceId))
        .toList();
  }

  List<WorkplaceExample> _relatedExamples(List<RightTopic> topics) {
    final exampleIds = topics.expand((t) => t.exampleIds).toSet();
    return WorkoraSeedData.examples
        .where((ex) => exampleIds.contains(ex.id))
        .toList();
  }

  List<ReferenceItem> _filteredReferences() {
    final query = _searchQuery.trim().toLowerCase();

    return WorkoraSeedData.references.where((ref) {
      final topics = _relatedTopics(ref.id);

      if (_selectedCategoryId != null) {
        final matchesCategory =
            topics.any((t) => t.categoryId == _selectedCategoryId);
        if (!matchesCategory) return false;
      }

      if (query.isEmpty) return true;

      final inRef = ref.title.toLowerCase().contains(query) ||
          ref.summary.toLowerCase().contains(query) ||
          ref.citation.toLowerCase().contains(query) ||
          ref.jurisdictionOrScope.toLowerCase().contains(query);

      final inTopics = topics.any(
        (t) =>
            t.title.toLowerCase().contains(query) ||
            t.summary.toLowerCase().contains(query) ||
            t.tags.any((tag) => tag.toLowerCase().contains(query)),
      );

      final examples = _relatedExamples(topics);
      final inExamples = examples.any(
        (ex) =>
            ex.title.toLowerCase().contains(query) ||
            ex.scenario.toLowerCase().contains(query),
      );

      return inRef || inTopics || inExamples;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final references = _filteredReferences();
    final hasActiveFilters =
        _searchQuery.trim().isNotEmpty || _selectedCategoryId != null;

    return SingleChildScrollView(
      child: WorkoraPageLayout(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const WorkoraSectionHeader(
              title: 'Legal & Official References',
              subtitle:
                  'Search official government sources, practical examples, and related rights offline.',
            ),
            const SizedBox(height: 12),

            // Search bar
            Semantics(
              label: 'Search legal references, citations, topics, and examples',
              child: TextField(
                key: const Key('reference_search_field'),
                controller: _searchController,
                onChanged: (value) => setState(() => _searchQuery = value),
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Search rights, statutes, citations, or examples...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          key: const Key('clear_reference_search_button'),
                          tooltip: 'Clear search',
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _searchQuery = '');
                          },
                        )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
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
                  ...WorkoraSeedData.categories.map(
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
            const SizedBox(height: 12),

            // Offline access indicator
            Row(
              children: [
                Icon(
                  Icons.offline_pin_outlined,
                  size: 18,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 6),
                Text(
                  'Available offline • ${references.length} official source${references.length == 1 ? '' : 's'}',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            if (references.isEmpty)
              WorkoraCard(
                key: const Key('reference_no_results_card'),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.search_off_rounded,
                        size: 40,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _searchQuery.trim().isNotEmpty
                            ? 'No references found for "${_searchQuery.trim()}".'
                            : 'No references found for this category.',
                        style: theme.textTheme.titleMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Try another term or clear your active filters.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      if (hasActiveFilters) ...[
                        const SizedBox(height: 12),
                        OutlinedButton.icon(
                          key: const Key('clear_reference_filters_button'),
                          onPressed: _clearFilters,
                          icon: const Icon(Icons.filter_alt_off_outlined),
                          label: const Text('Clear filters'),
                        ),
                      ],
                    ],
                  ),
                ),
              )
            else
              ...references.map((ref) {
                final relatedTopics = _relatedTopics(ref.id);
                final relatedExamples = _relatedExamples(relatedTopics);

                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: WorkoraCard(
                    key: Key('reference_card_${ref.id}'),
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
                        const SizedBox(height: 8),
                        Text(ref.summary, style: theme.textTheme.bodyMedium),

                        if (relatedExamples.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          Text(
                            'Practical Examples',
                            style: theme.textTheme.labelLarge,
                          ),
                          const SizedBox(height: 6),
                          ...relatedExamples.map(
                            (ex) => Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('• '),
                                  Expanded(
                                    child: Text(
                                      '${ex.title}: ${ex.scenario}',
                                      style: theme.textTheme.bodySmall?.copyWith(
                                        color:
                                            theme.colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],

                        if (relatedTopics.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          Text(
                            'Related Topics',
                            style: theme.textTheme.labelLarge,
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: relatedTopics
                                .map(
                                  (topic) => ActionChip(
                                    key: Key(
                                      'ref_${ref.id}_topic_${topic.id}',
                                    ),
                                    avatar: const Icon(
                                      Icons.menu_book_outlined,
                                      size: 16,
                                    ),
                                    label: Text(topic.title),
                                    onPressed: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute<void>(
                                          builder: (_) => TopicDetailScreen(
                                            topic: topic,
                                            categoryName:
                                                _categoryName(topic.categoryId),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              }),

            const SizedBox(height: 8),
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
                      'Educational Disclaimer: Official citations are summarized for offline learning only and do not constitute legal advice. Verify current statutes for your specific jurisdiction.',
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
    );
  }
}
