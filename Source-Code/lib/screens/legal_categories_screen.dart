import 'package:flutter/material.dart';

import '../data/legal_categories.dart';
import '../models/legal_category.dart';
import '../widgets/section_header.dart';
import 'category_topics_screen.dart';

class LegalCategoriesScreen extends StatelessWidget {
  const LegalCategoriesScreen({super.key, this.onOpenCategory, this.onOpenSearch});

  final ValueChanged<LegalCategory>? onOpenCategory;
  final VoidCallback? onOpenSearch;

  void _handleTap(BuildContext context, LegalCategory category) {
    if (onOpenCategory != null) {
      onOpenCategory!(category);
      return;
    }
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => CategoryTopicsScreen(category: category),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          title: const Text('Legal Categories'),
          pinned: true,
          scrolledUnderElevation: 1,
          actions: [
            if (widget.onOpenSearch != null)
              IconButton(
                tooltip: 'Search',
                icon: const Icon(Icons.search),
                onPressed: widget.onOpenSearch,
              ),
          ],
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
                    SectionHeader(
                      title: 'Explore by category',
                      subtitle:
                          '${LegalCategories.all.length} focused areas of student legal awareness',
                    ),
                    const SizedBox(height: 16),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final wide = constraints.maxWidth >= 600;
                        return Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            for (final category in LegalCategories.all)
                              SizedBox(
                                width: wide
                                    ? (constraints.maxWidth - 12) / 2
                                    : constraints.maxWidth,
                                child: _CategoryCard(
                                  category: category,
                                  topicCount: LegalCategories.topicsFor(category).length,
                                  onTap: () => _handleTap(context, category),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Each category groups short explanations, key points and '
                      'real-life examples written for students.',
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

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.category,
    required this.topicCount,
    required this.onTap,
  });

  final LegalCategory category;
  final int topicCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(category.icon,
                    size: 22, color: colorScheme.onPrimaryContainer),
              ),
              const SizedBox(height: 12),
              Text(category.title, style: textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(
                category.description,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Text(
                    '$topicCount ${topicCount == 1 ? 'topic' : 'topics'}',
                    style: textTheme.labelLarge?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Icon(Icons.arrow_forward_rounded,
                      size: 18, color: colorScheme.primary),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
