import 'package:flutter/material.dart';
import '../data/workora_seed_data.dart';
import '../models/workora_models.dart';
import '../widgets/workora_components.dart';

/// Offline-accessible Reference screen displaying official government sources
/// and statutory citations for employee rights.
class ReferenceScreen extends StatefulWidget {
  const ReferenceScreen({super.key});

  @override
  State<ReferenceScreen> createState() => _ReferenceScreenState();
}

class _ReferenceScreenState extends State<ReferenceScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ReferenceItem> _filteredReferences() {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return WorkoraSeedData.references;

    return WorkoraSeedData.references.where((ref) {
      return ref.title.toLowerCase().contains(query) ||
          ref.summary.toLowerCase().contains(query) ||
          ref.citation.toLowerCase().contains(query) ||
          ref.jurisdictionOrScope.toLowerCase().contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final references = _filteredReferences();

    return SingleChildScrollView(
      child: WorkoraPageLayout(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const WorkoraSectionHeader(
              title: 'Legal & Official References',
              subtitle: 'Offline access to employee rights statutes and government sources.',
            ),
            const SizedBox(height: 12),

            // Search bar
            TextField(
              key: const Key('reference_search_field'),
              controller: _searchController,
              onChanged: (value) => setState(() => _searchQuery = value),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Search statutes, citations, or rights...',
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
            const SizedBox(height: 16),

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
                  'Available offline • ${references.length} source${references.length == 1 ? '' : 's'}',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            ...references.map(
              (ref) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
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
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
