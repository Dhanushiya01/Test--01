import 'package:flutter/material.dart';

import '../models/glossary_entry.dart';

class DefinitionsCard extends StatelessWidget {
  const DefinitionsCard({super.key, required this.definitions});

  final List<GlossaryEntry> definitions;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.menu_book_outlined,
                    size: 20, color: colorScheme.primary),
                const SizedBox(width: 8),
                Text('Important definitions', style: textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: 12),
            for (final entry in definitions) ...[
              Text(entry.term,
                  style: textTheme.titleSmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  )),
              const SizedBox(height: 4),
              Text(entry.definition, style: textTheme.bodyMedium),
              if (entry != definitions.last) ...[
                const SizedBox(height: 10),
                const Divider(height: 1),
                const SizedBox(height: 10),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
