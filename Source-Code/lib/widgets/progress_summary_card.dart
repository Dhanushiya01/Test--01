import 'package:flutter/material.dart';

class ProgressSummaryCard extends StatelessWidget {
  const ProgressSummaryCard({
    super.key,
    required this.exploredCount,
    required this.totalTopics,
    required this.bookmarkCount,
    required this.quizCount,
    this.bestQuizPercentage,
  });

  final int exploredCount;
  final int totalTopics;
  final int bookmarkCount;
  final int quizCount;
  final double? bestQuizPercentage;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final fraction = totalTopics == 0
        ? 0.0
        : (exploredCount / totalTopics).clamp(0.0, 1.0).toDouble();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.track_changes_outlined,
                    size: 20, color: colorScheme.primary),
                const SizedBox(width: 8),
                Text('Your learning progress', style: textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '$exploredCount of $totalTopics topics explored',
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: fraction,
                minHeight: 8,
                backgroundColor: colorScheme.surfaceContainerHighest,
                valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _StatChip(
                  icon: Icons.bookmark_outline,
                  label: '$bookmarkCount saved',
                ),
                _StatChip(
                  icon: Icons.quiz_outlined,
                  label: '$quizCount ${quizCount == 1 ? 'quiz' : 'quizzes'}',
                ),
                if (bestQuizPercentage != null)
                  _StatChip(
                    icon: Icons.emoji_events_outlined,
                    label: 'Best ${(bestQuizPercentage! * 100).round()}%',
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: colorScheme.onSurfaceVariant),
          const SizedBox(width: 6),
          Text(label, style: textTheme.labelMedium),
        ],
      ),
    );
  }
}
