import 'package:flutter/material.dart';

import '../models/fundamental_right.dart';
import '../widgets/detail_info_card.dart';
import '../widgets/example_callout.dart';
import '../widgets/key_points_card.dart';
import '../widgets/official_sources_card.dart';
import '../widgets/section_header.dart';
import '../widgets/takeaways_card.dart';

class FundamentalRightDetailScreen extends StatelessWidget {
  const FundamentalRightDetailScreen({super.key, required this.right});

  final FundamentalRight right;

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
                tooltip: 'Fundamental Rights module',
                icon: const Icon(Icons.account_balance_outlined),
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
                            'FUNDAMENTAL RIGHTS  •  ARTICLE ${right.article}  •  '
                            '${right.sources.length} OFFICIAL SOURCES',
                            style: textTheme.labelMedium?.copyWith(
                              color: colorScheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(right.group,
                          style: textTheme.labelLarge?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          )),
                      const SizedBox(height: 10),
                      Text(right.title, style: textTheme.headlineMedium),
                      const SizedBox(height: 10),
                      Text(
                        right.summary,
                        style: textTheme.titleMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const Divider(height: 32),
                      const SectionHeader(title: 'Simple definition'),
                      const SizedBox(height: 10),
                      Text(right.simpleDefinition, style: textTheme.bodyLarge),
                      const SizedBox(height: 24),
                      const SectionHeader(title: 'In simple terms'),
                      const SizedBox(height: 10),
                      Text(right.explanation, style: textTheme.bodyLarge),
                      const SizedBox(height: 24),
                      KeyPointsCard(points: right.keyPoints),
                      const SizedBox(height: 20),
                      DetailInfoCard(
                        title: 'Where it applies',
                        icon: Icons.person_search_outlined,
                        items: [
                          'Who is protected: ${right.appliesTo}',
                          'Who is bound: ${right.againstWhom}',
                        ],
                      ),
                      const SizedBox(height: 24),
                      const SectionHeader(title: 'See it in everyday life'),
                      const SizedBox(height: 10),
                      ExampleCallout(
                        title: right.exampleTitle,
                        body: right.exampleBody,
                      ),
                      const SizedBox(height: 24),
                      DetailInfoCard(
                        title: 'Applicability and limits',
                        icon: Icons.rule_outlined,
                        items: right.limitsAndExceptions,
                        note:
                            'Fundamental Rights are not blanket guarantees; '
                            'read them with their constitutional conditions '
                            'and reasonable restrictions.',
                      ),
                      const SizedBox(height: 24),
                      const SectionHeader(
                          title: 'Verified constitutional provisions and rulings'),
                      const SizedBox(height: 12),
                      DetailInfoCard(
                        title: 'What the sources say',
                        icon: Icons.gavel_outlined,
                        items: [
                          for (final citation in right.citations)
                            '${citation.label}: ${citation.plainMeaning}',
                        ],
                        note:
                            'Simplified summaries of official sources listed '
                            'below; not legal advice.',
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
