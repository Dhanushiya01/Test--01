import 'package:flutter/material.dart';

import '../data/legal_content.dart';
import '../models/topic.dart';
import '../widgets/section_header.dart';
import '../widgets/topic_card.dart';

class TopicsScreen extends StatefulWidget {
  const TopicsScreen({super.key, this.onTopicTap});

  final ValueChanged<Topic>? onTopicTap;

  @override
  State<TopicsScreen> createState() => _TopicsScreenState();
}

class _TopicsScreenState extends State<TopicsScreen> {
  TopicCategory? _selectedCategory;

  List<Topic> get _visibleTopics => _selectedCategory == null
      ? LegalContent.topics
      : LegalContent.byCategory(_selectedCategory!);

  void _handleTap(Topic topic) {
    if (widget.onTopicTap != null) {
      widget.onTopicTap!(topic);
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Topic detail for "${topic.title}" arrives in M3')),
    );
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
                      subtitle:
                          '${LegalContent.topics.length} short lessons across ${LegalContent.categories.length} categories',
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 40,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: LegalContent.categories.length + 1,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final category = index == 0
                              ? null
                              : LegalContent.categories[index - 1];
                          final label = category?.label ?? 'All';
                          return ChoiceChip(
                            label: Text(label),
                            selected: _selectedCategory == category,
                            onSelected: (_) =>
                                setState(() => _selectedCategory = category),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (_selectedCategory != null)
                      Text(
                        _selectedCategory!.tagline,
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
        SliverToBoxAdapter(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    for (final topic in topics) ...[
                      TopicCard(topic: topic, onTap: () => _handleTap(topic)),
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
                          Icon(Icons.info_outline, size: 18,
                              color: colorScheme.onSurfaceVariant),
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
