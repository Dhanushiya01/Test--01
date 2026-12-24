import 'package:flutter/material.dart';

import '../data/official_legal_sources.dart';
import '../data/student_responsibilities_module.dart';
import '../models/student_responsibility.dart';
import '../screens/student_responsibility_detail_screen.dart';
import '../widgets/section_header.dart';

class StudentResponsibilitiesScreen extends StatelessWidget {
  const StudentResponsibilitiesScreen({super.key});

  void _openResponsibility(
      BuildContext context, StudentResponsibility responsibility) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) =>
            StudentResponsibilityDetailScreen(responsibility: responsibility),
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
          title: Text('Student Responsibilities'),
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
                          Icon(Icons.volunteer_activism_outlined,
                              size: 30,
                              color: colorScheme.onPrimaryContainer),
                          const SizedBox(height: 10),
                          Text(
                            'What responsible students do',
                            style: textTheme.headlineSmall?.copyWith(
                              color: colorScheme.onPrimaryContainer,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${StudentResponsibilitiesModule.all.length} '
                            'practical chapters on discipline, respect, '
                            'academic integrity, attendance, campus safety, '
                            'respect for others and responsible technology use. '
                            'Every chapter includes student-life examples '
                            'and ${OfficialLegalSources.all.length} verified '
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
                      'Responsibilities sit alongside your rights. Rules '
                      'should be published and fair, and no duty here is a '
                      'licence for harassment or arbitrary punishment. Open '
                      'a chapter to see practical steps, scope and limits, '
                      'and where to seek help.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 28),
                    const SectionHeader(
                      title: 'Module chapters',
                      subtitle: 'Tap a chapter for examples, steps and references',
                    ),
                    const SizedBox(height: 12),
                    for (final responsibility
                        in StudentResponsibilitiesModule.all) ...[
                      Card(
                        clipBehavior: Clip.antiAlias,
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          leading: CircleAvatar(
                            backgroundColor: colorScheme.secondaryContainer,
                            child: Icon(responsibility.icon,
                                color: colorScheme.onSecondaryContainer),
                          ),
                          title: Text(responsibility.title),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(responsibility.summary),
                          ),
                          isThreeLine: true,
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () =>
                              _openResponsibility(context, responsibility),
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                    const SizedBox(height: 12),
                    Text(
                      'Educational information only — not legal advice. '
                      'Check the official sources for exact statutory wording '
                      'and your institution\'s current rules.',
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
