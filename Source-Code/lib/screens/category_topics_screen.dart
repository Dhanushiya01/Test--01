import 'package:flutter/material.dart';

import '../data/legal_categories.dart';
import '../data/legal_content.dart';
import '../models/legal_category.dart';
import '../models/topic.dart';
import '../widgets/section_header.dart';
import '../widgets/topic_card.dart';
import 'topic_detail_screen.dart';

class CategoryTopicsScreen extends StatelessWidget {
  const CategoryTopicsScreen({
    super.key,
    required this.category,
    this.bookmarkedIds,
    this.onBookmarkToggled,
    this.onOpenTopic,
  });

  final LegalCategory category;
  final Set<String>? bookmarkedIds;
  final ValueChanged<String>? onBookmarkToggled;
  final ValueChanged<Topic>? onOpenTopic;

  void _handleTopicTap(BuildContext context, Topic topic) {
    if (onOpenTopic != null) {
      onOpenTopic!(topic);
      return;
    }
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => TopicDetailScreen(
          topic: topic,
          isBookmarked: bookmarkedIds?.contains(topic.id) ?? false,
          onToggleBookmark: () => onBookmarkToggled?.call(topic.id),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final topics = LegalCategories.topicsFor(category);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            title: Text(category.title),
          ),
          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: colorScheme.primaryContainer,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(category.icon,
                                color: colorScheme.onPrimaryContainer),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              category.description,
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      SectionHeader(
                        title: 'Learning topics',
                        subtitle: '${topics.length} lessons in ${category.title}',
                      ),
                      const SizedBox(height: 12),
                      for (final topic in topics) ...[
                        TopicCard(
                          topic: topic,
                          isBookmarked:
                              bookmarkedIds?.contains(topic.id) ?? false,
                          onTap: () => _handleTopicTap(context, topic),
                        ),
                        const SizedBox(height: 12),
                      ],
                      const SizedBox(height: 12),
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
