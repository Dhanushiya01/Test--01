import 'package:flutter/material.dart';

class DetailInfoCard extends StatelessWidget {
  const DetailInfoCard({
    super.key,
    required this.title,
    required this.icon,
    required this.items,
    this.note,
  });

  final String title;
  final IconData icon;
  final List<String> items;
  final String? note;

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
                Icon(icon, size: 20, color: colorScheme.primary),
                const SizedBox(width: 8),
                Text(title, style: textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: 12),
            for (final item in items) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 3),
                    child: Icon(Icons.chevron_right_rounded,
                        size: 18, color: colorScheme.primary),
                  ),
                  const SizedBox(width: 6),
                  Expanded(child: Text(item, style: textTheme.bodyMedium)),
                ],
              ),
              if (item != items.last) const SizedBox(height: 10),
            ],
            if (note != null) ...[
              const SizedBox(height: 12),
              Text(
                note!,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
