import 'package:flutter/material.dart';

import '../data/legal_categories.dart';
import '../data/legal_content.dart';
import '../data/legal_glossary.dart';
import '../models/legal_category.dart';
import '../models/search_result.dart';
import '../models/topic.dart';
import '../services/legal_search.dart';
import '../widgets/section_header.dart';
import 'category_topics_screen.dart';
import 'topic_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    this.onOpenTopic,
    this.onOpenCategory,
    this.bookmarkedIds,
    this.onBookmarkToggled,
    this.searchHistory = const <String>[],
    this.onRecordSearch,
    this.onClearSearchHistory,
  });

  final ValueChanged<Topic>? onOpenTopic;
  final ValueChanged<LegalCategory>? onOpenCategory;
  final Set<String>? bookmarkedIds;
  final ValueChanged<String>? onBookmarkToggled;
  final List<String> searchHistory;
  final ValueChanged<String>? onRecordSearch;
  final VoidCallback? onClearSearchHistory;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) => setState(() => _query = value);

  void _clearSearch() {
    _controller.clear();
    setState(() => _query = '');
  }

  void _applySuggestion(String suggestion) {
    _controller.text = suggestion;
    _controller.selection =
        TextSelection.collapsed(offset: suggestion.length);
    setState(() => _query = suggestion);
    _recordSearch(suggestion);
  }

  void _recordSearch(String query) {
    if (query.trim().isNotEmpty) widget.onRecordSearch?.call(query.trim());
  }

  void _openResult(BuildContext context, SearchResult result) {
    _recordSearch(_query);
    if (result.kind == SearchResultKind.topic) {
      final topic = LegalContent.byId(result.topicId ?? '');
      if (topic == null) return;
      if (widget.onOpenTopic != null) {
        widget.onOpenTopic!(topic);
        return;
      }
      Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (_) => TopicDetailScreen(
            topic: topic,
            isBookmarked: widget.bookmarkedIds?.contains(topic.id) ?? false,
            onToggleBookmark: () => widget.onBookmarkToggled?.call(topic.id),
          ),
        ),
      );
      return;
    }

    if (result.kind == SearchResultKind.category) {
      final category = LegalCategories.byId(result.categoryId ?? '');
      if (category == null) return;
      if (widget.onOpenCategory != null) {
        widget.onOpenCategory!(category);
        return;
      }
      Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (_) => CategoryTopicsScreen(category: category),
        ),
      );
      return;
    }

    final entry = LegalGlossary.byTerm(result.term ?? '');
    if (entry == null) return;
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(entry.term),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(entry.definition),
            const SizedBox(height: 12),
            Text(
              entry.category,
              style: Theme.of(dialogContext)
                  .textTheme
                  .labelLarge
                  ?.copyWith(
                    color: Theme.of(dialogContext).colorScheme.primary,
                  ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final results = LegalSearch.search(_query);
    final suggestions = LegalSearch.suggestions(_query);
    final hasQuery = _query.trim().isNotEmpty;
    final topicResultIds = results
        .where((result) => result.kind == SearchResultKind.topic)
        .map((result) => result.topicId)
        .whereType<String>()
        .toList();
    final firstTopicId = topicResultIds.isEmpty ? null : topicResultIds.first;
    final primaryTopic =
        firstTopicId == null ? null : LegalContent.byId(firstTopicId);
    final relatedTopics = primaryTopic == null
        ? const <Topic>[]
        : LegalContent.relatedTopicsFor(primaryTopic)
            .where((topic) => !topicResultIds.contains(topic.id))
            .take(3)
            .toList(growable: false);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverAppBar(
            title: Text('Search'),
            pinned: true,
            scrolledUnderElevation: 1,
          ),
          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                  child: TextField(
                    controller: _controller,
                    onChanged: _onChanged,
                    onSubmitted: _recordSearch,
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      hintText: 'Search topics, definitions, rights, keywords…',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: colorScheme.surfaceContainerLow,
                      contentPadding:
                          const EdgeInsets.symmetric(vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                      suffixIcon: hasQuery
                          ? IconButton(
                              tooltip: 'Clear search',
                              icon: const Icon(Icons.close),
                              onPressed: _clearSearch,
                            )
                          : null,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SectionHeader(
                        title: hasQuery ? 'Matching suggestions' : 'Suggested searches',
                        subtitle: hasQuery
                            ? 'Tap to refine your search'
                            : 'Start with a common legal awareness topic',
                      ),
                      const SizedBox(height: 12),
                      if (suggestions.isEmpty)
                        Text(
                          'No suggestions match "$_query"',
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        )
                      else
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final suggestion in suggestions)
                              ActionChip(
                                label: Text(suggestion),
                                onPressed: () => _applySuggestion(suggestion),
                              ),
                          ],
                        ),
                      if (!hasQuery && widget.searchHistory.isNotEmpty) ...[
                        const SizedBox(height: 24),
                        SectionHeader(
                          title: 'Recent searches',
                          subtitle: 'Saved on this device',
                          trailing: TextButton(
                            onPressed: () {
                              widget.onClearSearchHistory?.call();
                            },
                            child: const Text('Clear history'),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final term in widget.searchHistory)
                              ActionChip(
                                avatar: const Icon(Icons.history, size: 16),
                                label: Text(term),
                                onPressed: () => _applySuggestion(term),
                              ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 24),
                      if (hasQuery) ...[
                        SectionHeader(
                          title: 'Results',
                          subtitle:
                              '${results.length} ${results.length == 1 ? 'match' : 'matches'} for "$_query"',
                          trailing: TextButton(
                            onPressed: _clearSearch,
                            child: const Text('Clear'),
                          ),
                        ),
                        const SizedBox(height: 12),
                        if (results.isEmpty)
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                children: [
                                  Icon(Icons.search_off_outlined,
                                      size: 40,
                                      color: colorScheme.onSurfaceVariant),
                                  const SizedBox(height: 12),
                                  Text(
                                    'No results found',
                                    style: textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Nothing matched "$_query". Try a simpler '
                                    'keyword or clear your search to browse '
                                    'suggestions.',
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 14),
                                  FilledButton.tonal(
                                    onPressed: _clearSearch,
                                    child: const Text('Clear search'),
                                  ),
                                ],
                              ),
                            ),
                          )
                        else
                          Column(
                            children: [
                              for (final result in results) ...[
                                Card(
                                  clipBehavior: Clip.antiAlias,
                                  child: InkWell(
                                    onTap: () => _openResult(context, result),
                                    borderRadius: BorderRadius.circular(16),
                                    child: Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(result.kind.icon,
                                                  size: 18,
                                                  color: colorScheme.primary),
                                              const SizedBox(width: 6),
                                              Text(
                                                result.kind.label.toUpperCase(),
                                                style: textTheme.labelSmall
                                                    ?.copyWith(
                                                  color: colorScheme.primary,
                                                  fontWeight: FontWeight.w700,
                                                  letterSpacing: 0.6,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 8),
                                          Text(result.title,
                                              style: textTheme.titleMedium),
                                          const SizedBox(height: 4),
                                          Text(
                                            result.snippet,
                                            style: textTheme.bodyMedium
                                                ?.copyWith(
                                              color:
                                                  colorScheme.onSurfaceVariant,
                                            ),
                                          ),
                                          if (result.keywords.isNotEmpty) ...[
                                            const SizedBox(height: 8),
                                            Text(
                                              result.keywords.take(3).join(' • '),
                                              style: textTheme.labelSmall
                                                  ?.copyWith(
                                                color: colorScheme
                                                    .onSurfaceVariant,
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                              ],
                            ],
                          ),
                      ],
                      if (relatedTopics.isNotEmpty) ...[
                        const SizedBox(height: 24),
                        const SectionHeader(
                          title: 'Related topics',
                          subtitle: 'Explore connected learning',
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final topic in relatedTopics)
                              ActionChip(
                                label: Text(topic.title),
                                onPressed: () => _openResult(
                                  context,
                                  LegalSearch.resultForTopic(topic),
                                ),
                              ),
                          ],
                        ),
                      ],
                      if (!hasQuery)
                        Text(
                          'Search across ${LegalContent.topics.length} learning '
                          'topics, ${LegalGlossary.entries.length} legal '
                          'definitions and ${LegalCategories.all.length} '
                          'categories. Results update as you type.',
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
