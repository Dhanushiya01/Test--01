import 'package:flutter/material.dart';

import '../data/legal_content.dart';
import '../data/legal_detail_extras.dart';
import '../models/topic.dart';
import '../widgets/definitions_card.dart';
import '../widgets/detail_info_card.dart';
import '../widgets/example_callout.dart';
import '../widgets/key_points_card.dart';
import '../widgets/section_header.dart';
import '../widgets/takeaways_card.dart';

class TopicDetailScreen extends StatelessWidget {
  const TopicDetailScreen({
    super.key,
    required this.topic,
    required this.isBookmarked,
    required this.onToggleBookmark,
  });

  final Topic topic;
  final bool isBookmarked;
  final VoidCallback onToggleBookmark;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final extra = LegalDetailExtras.forTopic(topic);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            title: Text(topic.category.label),
            actions: [
              IconButton(
                tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark topic',
                icon: Icon(
                  isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                  color: isBookmarked ? colorScheme.primary : null,
                ),
                onPressed: onToggleBookmark,
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(topic.category.icon,
                              size: 18, color: colorScheme.primary),
                          const SizedBox(width: 6),
                          Text(
                            '${topic.category.label.toUpperCase()}  •  ${topic.readingMinutes} MIN READ',
                            style: textTheme.labelMedium?.copyWith(
                              color: colorScheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(topic.title, style: textTheme.headlineMedium),
                      const SizedBox(height: 10),
                      Text(
                        topic.summary,
                        style: textTheme.titleMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const Divider(height: 32),
                      SectionHeader(title: 'In simple terms'),
                      const SizedBox(height: 10),
                      Text(topic.explanation, style: textTheme.bodyLarge),
                      const SizedBox(height: 24),
                      KeyPointsCard(points: topic.keyPoints),
                      const SizedBox(height: 20),
                      DefinitionsCard(definitions: extra.definitions),
                      const SizedBox(height: 20),
                      DetailInfoCard(
                        title: 'Relevant legal provisions',
                        icon: Icons.gavel_outlined,
                        items: extra.provisions,
                        note: LegalDetailExtras.provisionsNote,
                      ),
                      const SizedBox(height: 20),
                      DetailInfoCard(
                        title: 'Student rights',
                        icon: Icons.badge_outlined,
                        items: extra.studentRights,
                      ),
                      const SizedBox(height: 20),
                      DetailInfoCard(
                        title: 'Responsibilities',
                        icon: Icons.volunteer_activism_outlined,
                        items: extra.responsibilities,
                      ),
                      const SizedBox(height: 24),
                      SectionHeader(title: 'Learn from real life'),
                      const SizedBox(height: 10),
                      ExampleCallout(
                        title: topic.exampleTitle,
                        body: topic.exampleBody,
                      ),
                      const SizedBox(height: 24),
                      TakeawaysCard(takeaways: extra.takeaways),
                      const SizedBox(height: 24),
                      SectionHeader(title: 'Related terms'),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final term in topic.relatedTerms)
                            Chip(
                              label: Text(term),
                              visualDensity: VisualDensity.compact,
                            ),
                        ],
                      ),
                      const SizedBox(height: 28),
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
