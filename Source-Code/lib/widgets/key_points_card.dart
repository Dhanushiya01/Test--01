import 'package:flutter/material.dart';

class KeyPointsCard extends StatelessWidget {
  const KeyPointsCard({super.key, required this.points});

  final List<String> points;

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
            Text('Key points', style: textTheme.titleMedium),
            const SizedBox(height: 12),
            for (final point in points) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Icon(
                      Icons.check_circle_outline,
                      size: 18,
                      color: colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(point, style: textTheme.bodyMedium)),
                ],
              ),
              if (point != points.last) const SizedBox(height: 10),
            ],
          ],
        ),
      ),
    );
  }
}
