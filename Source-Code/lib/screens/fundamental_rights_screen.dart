import 'package:flutter/material.dart';

import '../data/fundamental_rights_module.dart';
import '../data/official_legal_sources.dart';
import '../models/fundamental_right.dart';
import '../screens/fundamental_right_detail_screen.dart';
import '../widgets/section_header.dart';

class FundamentalRightsScreen extends StatelessWidget {
  const FundamentalRightsScreen({super.key});

  void _openRight(BuildContext context, FundamentalRight right) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => FundamentalRightDetailScreen(right: right),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomScrollView(
      slivers: [
        const SliverAppBar(
          title: Text('Fundamental Rights'),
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
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.account_balance_outlined,
                              size: 30,
                              color: colorScheme.onPrimaryContainer),
                          const SizedBox(height: 10),
                          Text(
                            'Part III, in plain English',
                            style: textTheme.headlineSmall?.copyWith(
                              color: colorScheme.onPrimaryContainer,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${FundamentalRightsModule.all.length} articles '
                            '(14, 15, 16, 19, 21, 21A, 25 and 32) explained '
                            'with simple definitions, everyday examples, and '
                            'clear applicability limits. Claims are checked '
                            'against ${OfficialLegalSources.all.length} '
                            'official Indian legal sources.',
                            style: textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Fundamental Rights generally restrain State action and '
                      'are qualified by constitutional limits and reasonable '
                      'restrictions. Open any article to see exactly who is '
                      'protected, who is bound, and what the exceptions are.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 28),
                    const SectionHeader(
                      title: 'Articles',
                      subtitle: 'Tap an article for definitions, examples and references',
                    ),
                    const SizedBox(height: 12),
                    for (final right in FundamentalRightsModule.all) ...[
                      Card(
                        clipBehavior: Clip.antiAlias,
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          leading: CircleAvatar(
                            backgroundColor: colorScheme.secondaryContainer,
                            child: Icon(right.icon,
                                color: colorScheme.onSecondaryContainer),
                          ),
                          title: Text('${right.shortTitle}: ${right.title}'),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(right.summary),
                          ),
                          isThreeLine: true,
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => _openRight(context, right),
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                    const SizedBox(height: 12),
                    Text(
                      'Educational information only — not legal advice. '
                      'Check the official sources for exact constitutional '
                      'wording and current amendments.',
                      style: textTheme.bodySmall?.copyWith(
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
    );
  }
}
