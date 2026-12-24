import 'package:flutter/material.dart';

import '../models/student_right.dart';
import '../widgets/detail_info_card.dart';
import '../widgets/example_callout.dart';
import '../widgets/key_points_card.dart';
import '../widgets/official_sources_card.dart';
import '../widgets/section_header.dart';
import '../widgets/takeaways_card.dart';

class StudentRightDetailScreen extends StatelessWidget {
  const StudentRightDetailScreen({super.key, required this.right});

  final StudentRight right;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            title: Text(right.shortTitle),
            actions: [
              IconButton(
                tooltip: 'Student Rights module',
                icon: const Icon(Icons.menu_book_outlined),
                onPressed: () => Navigator.of(context).pop(),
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
                          Icon(right.icon,
                              size: 20, color: colorScheme.primary),
                          const SizedBox(width: 8),
                          Text(
                            'STUDENT RIGHTS  •  ${right.sources.length} OFFICIAL SOURCES',
                            style: textTheme.labelMedium?.copyWith(
                              color: colorScheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(right.title, style: textTheme.headlineMedium),
                      const SizedBox(height: 10),
                      Text(
                        right.summary,
                        style: textTheme.titleMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const Divider(height: 32),
                      SectionHeader(title: 'In simple terms'),
                      const SizedBox(height: 10),
                      Text(right.explanation, style: textTheme.bodyLarge),
                      const SizedBox(height: 24),
                      KeyPointsCard(points: right.keyPoints),
                      const SizedBox(height: 20),
                      DetailInfoCard(
                        title: 'What you can expect',
                        icon: Icons.verified_outlined,
                        items: right.rightsYouCanExpect,
                      ),
                      const SizedBox(height: 20),
                      DetailInfoCard(
                        title: 'Your responsibilities',
                        icon: Icons.volunteer_activism_outlined,
                        items: right.responsibilities,
                      ),
                      const SizedBox(height: 24),
                      SectionHeader(title: 'See it in everyday life'),
                      const SizedBox(height: 10),
                      ExampleCallout(
                        title: right.exampleTitle,
                        body: right.exampleBody,
                      ),
                      const SizedBox(height: 24),
                      const SectionHeader(title: 'Verified legal provisions'),
                      const SizedBox(height: 12),
                      DetailInfoCard(
                        title: 'What the sources say',
                        icon: Icons.gavel_outlined,
                        items: [
                          for (final provision in right.provisions)
                            '${provision.label}: ${provision.plainMeaning}',
                        ],
                        note:
                            'Simplified summaries of official sources listed '
                            'below; not legal advice.',
                      ),
                      const SizedBox(height: 20),
                      DetailInfoCard(
                        title: 'How to seek help',
                        icon: Icons.help_outline,
                        items: right.grievancePath,
                      ),
                      const SizedBox(height: 24),
                      TakeawaysCard(takeaways: right.takeaways),
                      const SizedBox(height: 28),
                      OfficialSourcesCard(sources: right.sources),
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
