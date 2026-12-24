import 'package:flutter/material.dart';

import '../models/student_responsibility.dart';
import '../widgets/detail_info_card.dart';
import '../widgets/example_callout.dart';
import '../widgets/key_points_card.dart';
import '../widgets/official_sources_card.dart';
import '../widgets/section_header.dart';
import '../widgets/takeaways_card.dart';

class StudentResponsibilityDetailScreen extends StatelessWidget {
  const StudentResponsibilityDetailScreen(
      {super.key, required this.responsibility});

  final StudentResponsibility responsibility;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            title: Text(responsibility.shortTitle),
            actions: [
              IconButton(
                tooltip: 'Student Responsibilities module',
                icon: const Icon(Icons.volunteer_activism_outlined),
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
                          Icon(responsibility.icon,
                              size: 20, color: colorScheme.primary),
                          const SizedBox(width: 8),
                          Text(
                            'STUDENT RESPONSIBILITIES  •  '
                            '${responsibility.sources.length} OFFICIAL SOURCES',
                            style: textTheme.labelMedium?.copyWith(
                              color: colorScheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(responsibility.title,
                          style: textTheme.headlineMedium),
                      const SizedBox(height: 10),
                      Text(
                        responsibility.summary,
                        style: textTheme.titleMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const Divider(height: 32),
                      const SectionHeader(title: 'Simple definition'),
                      const SizedBox(height: 10),
                      Text(responsibility.simpleDefinition,
                          style: textTheme.bodyLarge),
                      const SizedBox(height: 24),
                      const SectionHeader(title: 'In simple terms'),
                      const SizedBox(height: 10),
                      Text(responsibility.explanation,
                          style: textTheme.bodyLarge),
                      const SizedBox(height: 24),
                      KeyPointsCard(points: responsibility.keyPoints),
                      const SizedBox(height: 20),
                      DetailInfoCard(
                        title: 'Practical steps for students',
                        icon: Icons.checklist_outlined,
                        items: responsibility.practicalSteps,
                      ),
                      const SizedBox(height: 24),
                      const SectionHeader(title: 'See it in student life'),
                      const SizedBox(height: 10),
                      ExampleCallout(
                        title: responsibility.exampleTitle,
                        body: responsibility.exampleBody,
                      ),
                      const SizedBox(height: 24),
                      DetailInfoCard(
                        title: 'Scope and limits',
                        icon: Icons.rule_outlined,
                        items: responsibility.scopeAndLimits,
                        note:
                            'Duties are balanced with student rights and fair '
                            'institutional process; rules should be published '
                            'and applied consistently.',
                      ),
                      const SizedBox(height: 24),
                      const SectionHeader(
                          title: 'Verified legal and regulatory basis'),
                      const SizedBox(height: 12),
                      DetailInfoCard(
                        title: 'What the sources say',
                        icon: Icons.gavel_outlined,
                        items: [
                          for (final basis in responsibility.bases)
                            '${basis.label}: ${basis.plainMeaning}',
                        ],
                        note:
                            'Simplified summaries of official sources listed '
                            'below; not legal advice.',
                      ),
                      const SizedBox(height: 20),
                      DetailInfoCard(
                        title: 'Where to seek help',
                        icon: Icons.help_outline,
                        items: responsibility.whereToSeekHelp,
                      ),
                      const SizedBox(height: 24),
                      TakeawaysCard(takeaways: responsibility.takeaways),
                      const SizedBox(height: 28),
                      OfficialSourcesCard(sources: responsibility.sources),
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
