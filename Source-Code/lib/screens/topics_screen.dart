import 'package:flutter/material.dart';

import '../data/legal_content.dart';
import '../models/topic.dart';
import '../widgets/section_header.dart';
import '../widgets/topic_card.dart';
import 'topic_detail_screen.dart';

class TopicsScreen extends StatefulWidget {
  const TopicsScreen({
    super.key,
    this.onTopicTap,
    this.onTopicViewed,
    this.bookmarkedIds,
    this.onBookmarkToggled,
    this.onOpenCategories,
    this.onOpenSearch,
  });

  final ValueChanged<Topic>? onTopicTap;
  final ValueChanged<Topic>? onTopicViewed;
  final Set<String>? bookmarkedIds;
  final ValueChanged<String>? onBookmarkToggled;
  final VoidCallback? onOpenCategories;
  final VoidCallback? onOpenSearch;

  @override
  State<TopicsScreen> createState() => _TopicsScreenState();
}

class _TopicsScreenState extends State<TopicsScreen> {
  final Set<String> _localBookmarkedIds = <String>{};
  TopicCategory? _selectedCategory;
  bool _showSavedOnly = false;

  Set<String> get _bookmarkedIds => widget.bookmarkedIds ?? _localBookmarkedIds;

  static const String _allFilter = 'all';
  static const String _savedFilter = 'saved';

  List<Topic> get _visibleTopics {
    if (_showSavedOnly) {
      return LegalContent.topics
          .where((topic) => _bookmarkedIds.contains(topic.id))
          .toList(growable: false);
    }
    return _selectedCategory == null
        ? LegalContent.topics
        : LegalContent.byCategory(_selectedCategory!);
  }

  String get _selectedFilter => _showSavedOnly
      ? _savedFilter
      : (_selectedCategory?.name ?? _allFilter);

  List<String> get _filters => [
        _allFilter,
        ...LegalContent.categories.map((category) => category.name),
        _savedFilter,
      ];

  String _filterLabel(String key) {
    if (key == _allFilter) return 'All';
    if (key == _savedFilter) return 'Saved';
    return TopicCategory.values
        .firstWhere((category) => category.name == key)
        .label;
  }

  void _selectFilter(String key) {
    setState(() {
      _showSavedOnly = key == _savedFilter;
      _selectedCategory = key == _allFilter || key == _savedFilter
          ? null
          : TopicCategory.values.firstWhere((category) => category.name == key);
    });
  }

  void _toggleBookmark(Topic topic) {
    final saved = _bookmarkedIds.contains(topic.id);
    if (widget.bookmarkedIds != null) {
      widget.onBookmarkToggled?.call(topic.id);
    } else {
      setState(() {
        if (saved) {
          _localBookmarkedIds.remove(topic.id);
        } else {
          _localBookmarkedIds.add(topic.id);
        }
      });
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          saved ? 'Removed "${topic.title}" from saved' : 'Saved "${topic.title}"',
        ),
      ),
    );
  }

  Future<void> _handleTap(Topic topic) async {
    widget.onTopicViewed?.call(topic);
    if (widget.onTopicTap != null) {
      widget.onTopicTap!(topic);
      return;
    }
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => TopicDetailScreen(
          topic: topic,
          isBookmarked: _bookmarkedIds.contains(topic.id),
          onToggleBookmark: () => _toggleBookmark(topic),
        ),
      ),
    );
    if (mounted) setState(() {});
  }

  String get _subtitle {
    if (_showSavedOnly) {
      return '${_bookmarkedIds.length} bookmarked ${_bookmarkedIds.length == 1 ? 'lesson' : 'lessons'}';
    }
    if (_selectedCategory != null) return _selectedCategory!.tagline;
    return '${LegalContent.topics.length} short lessons across ${LegalContent.categories.length} categories';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final topics = _visibleTopics;

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          title: const Text('Topics'),
          pinned: true,
          scrolledUnderElevation: 1,
          actions: [
            if (widget.onOpenSearch != null)
              IconButton(
                tooltip: 'Search',
                icon: const Icon(Icons.search),
                onPressed: widget.onOpenSearch,
              ),
            if (widget.onOpenCategories != null)
              IconButton(
                tooltip: 'Legal categories',
                icon: const Icon(Icons.category_outlined),
                onPressed: widget.onOpenCategories,
              ),
          ],
        ),
        SliverToBoxAdapter(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionHeader(
                      title: 'Explore legal awareness',
                      subtitle: _subtitle,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 40,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _filters.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final key = _filters[index];
                          return ChoiceChip(
                            avatar: key == _savedFilter
                                ? Icon(Icons.bookmark_border,
                                    size: 16,
                                    color: Theme.of(context).colorScheme.primary)
                                : null,
                            label: Text(_filterLabel(key)),
                            selected: _selectedFilter == key,
                            onSelected: (_) => _selectFilter(key),
                          );
                        },
                      ),
                    ),
                  ],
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
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    if (topics.isEmpty && _showSavedOnly)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 32),
                        child: Column(
                          children: [
                            Icon(Icons.bookmark_border,
                                size: 44, color: colorScheme.onSurfaceVariant),
                            const SizedBox(height: 12),
                            Text(
                              'No saved topics yet',
                              style: textTheme.titleMedium,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Tap the bookmark icon on any topic to keep it here.',
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    for (final topic in topics) ...[
                      TopicCard(
                        topic: topic,
                        isBookmarked: _bookmarkedIds.contains(topic.id),
                        onTap: () => _handleTap(topic),
                      ),
                      const SizedBox(height: 12),
                    ],
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.info_outline,
                              size: 18, color: colorScheme.onSurfaceVariant),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              LegalContent.disclaimer,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
