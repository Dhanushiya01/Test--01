import 'package:flutter/material.dart';

import '../data/official_legal_sources.dart';
import '../data/student_rights_module.dart';
import '../models/student_right.dart';
import '../screens/student_right_detail_screen.dart';
import '../widgets/section_header.dart';

class StudentRightsScreen extends StatelessWidget {
  const StudentRightsScreen({super.key});

  void _openRight(BuildContext context, StudentRight right) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => StudentRightDetailScreen(right: right),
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
          title: Text('Student Rights'),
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
                          Icon(Icons.verified_user_outlined,
                              size: 30,
                              color: colorScheme.onPrimaryContainer),
                          const SizedBox(height: 10),
                          Text(
                            'Your rights, in plain English',
                            style: textTheme.headlineSmall?.copyWith(
                              color: colorScheme.onPrimaryContainer,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${StudentRightsModule.all.length} chapters covering '
                            'education, equality, dignity, privacy, safety, '
                            'non-discrimination and grievance procedures. '
                            'Every legal claim is linked to ${OfficialLegalSources.all.length} '
                            'official Indian legal sources.',
                            style: textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    const SectionHeader(
                      title: 'Module chapters',
                      subtitle: 'Tap a chapter for explanations, examples and references',
                    ),
                    const SizedBox(height: 12),
                    for (final right in StudentRightsModule.all) ...[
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
                          title: Text(right.title),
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
                      'Check the official sources for exact statutory wording '
                      'and current amendments.',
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
