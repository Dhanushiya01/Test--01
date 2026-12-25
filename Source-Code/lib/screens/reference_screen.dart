import 'package:flutter/material.dart';

import '../data/legal_detail_extras.dart';
import '../data/legal_glossary.dart';
import '../data/official_legal_sources.dart';
import '../models/glossary_entry.dart';
import '../widgets/official_sources_card.dart';
import '../widgets/section_header.dart';

class ReferenceScreen extends StatelessWidget {
  const ReferenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final glossary = <String, List<GlossaryEntry>>{};
    for (final entry in [...LegalGlossary.entries, ...LegalDetailExtras.glossaryEntries]) {
      glossary.putIfAbsent(entry.category, () => <GlossaryEntry>[]).add(entry);
    }

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Reference'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Official sources', icon: Icon(Icons.account_balance_outlined)),
              Tab(text: 'Legal glossary', icon: Icon(Icons.menu_book_outlined)),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
              children: [
                SectionHeader(
                  title: 'Verified legal references',
                  subtitle: '${OfficialLegalSources.all.length} official statutes, regulations and court judgments',
                ),
                const SizedBox(height: 16),
                OfficialSourcesCard(sources: OfficialLegalSources.all),
              ],
            ),
            ListView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
              children: [
                SectionHeader(
                  title: 'Legal glossary',
                  subtitle: 'Plain-language meanings of common terms',
                ),
                const SizedBox(height: 16),
                for (final category in glossary.keys) ...[
                  SectionHeader(
                    title: category,
                    subtitle: '${glossary[category]!.length} terms',
                  ),
                  const SizedBox(height: 10),
                  for (final entry in glossary[category]!) ...[
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              entry.term,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: colorScheme.primary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              entry.definition,
                              style: textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                  const SizedBox(height: 8),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
