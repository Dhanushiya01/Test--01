import 'package:flutter/material.dart';

import '../app/theme.dart';

class ExampleCallout extends StatelessWidget {
  const ExampleCallout({
    super.key,
    required this.title,
    required this.body,
  });

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark
            ? colorScheme.surfaceContainerHigh
            : LearnaTheme.accent.withValues(alpha: 0.12),
        border: Border.all(
          color: isDark
              ? colorScheme.outlineVariant
              : LearnaTheme.accent.withValues(alpha: 0.45),
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.lightbulb_outline,
                size: 20,
                color: isDark ? LearnaTheme.accent : colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(title, style: textTheme.titleMedium),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(body, style: textTheme.bodyMedium),
        ],
      ),
    );
  }
}
