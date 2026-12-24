import 'package:flutter/material.dart';

import '../data/legal_content.dart';
import '../models/topic.dart';
import '../widgets/section_header.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({
    super.key,
    required this.bookmarkedIds,
    this.onOpenTopic,
    this.onBookmarkToggled,
    this.onBrowseTopics,
  });

  final Set<String> bookmarkedIds;
  final ValueChanged<Topic>? onOpenTopic;
  final ValueChanged<String>? onBookmarkToggled;
  final VoidCallback? onBrowseTopics;

  List<Topic> get _savedTopics => LegalContent.topics
      .where((topic) => bookmarkedIds.contains(topic.id))
      .toList(growable: false);

  void _handleOpen(Topic topic) => onOpenTopic?.call(topic);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final topics = _savedTopics;

    return CustomScrollView(
      slivers: [
        const SliverAppBar(
          title: Text('Bookmarks'),
          pinned: true,
          scrolledUnderElevation: 1,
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
                    SectionHeader(
                      title: 'Saved topics',
                      subtitle:
                          '${topics.length} bookmarked ${topics.length == 1 ? 'lesson' : 'lessons'}',
                    ),
                    const SizedBox(height: 16),
                    if (topics.isEmpty)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(28),
                          child: Column(
                            children: [
                              Icon(Icons.bookmark_border,
                                  size: 48,
                                  color: colorScheme.onSurfaceVariant),
                              const SizedBox(height: 12),
                              Text('No bookmarks yet',
                                  style: textTheme.titleMedium),
                              const SizedBox(height: 6),
                              Text(
                                'Tap the bookmark icon on any topic to save it '
                                'here for quick access.',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 18),
                              FilledButton.tonal(
                                onPressed: onBrowseTopics,
                                child: const Text('Browse topics'),
                              ),
                            ],
                          ),
                        ),
                      )
                    else
                      Column(
                        children: [
                          for (final topic in topics) ...[
                            Card(
                              clipBehavior: Clip.antiAlias,
                              child: ListTile(
                                leading: Icon(topic.category.icon,
                                    color: colorScheme.primary),
                                title: Text(topic.title),
                                subtitle: Text(
                                  '${topic.category.label} • ${topic.readingMinutes} min read',
                                ),
                                trailing: IconButton(
                                  tooltip: 'Remove bookmark',
                                  icon: const Icon(Icons.bookmark),
                                  color: colorScheme.primary,
                                  onPressed: () =>
                                      onBookmarkToggled?.call(topic.id),
                                ),
                                onTap: () => _handleOpen(topic),
                              ),
                            ),
                            const SizedBox(height: 10),
                          ],
                        ],
                      ),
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
