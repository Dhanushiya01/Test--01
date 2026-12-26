import 'package:flutter/material.dart';

import '../data/legal_categories.dart';
import '../data/legal_content.dart';
import '../models/learning_progress.dart';
import '../models/topic.dart';
import '../widgets/dashboard_quick_card.dart';
import '../widgets/progress_summary_card.dart';
import '../widgets/section_header.dart';
import '../widgets/topic_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    this.onThemeModeChanged,
    this.onNavigateToTab,
    this.onOpenTopic,
    this.onOpenCategories,
    this.onOpenSearch,
    this.onOpenReference,
    this.onOpenStudentRights,
    this.onOpenFundamentalRights,
    this.onOpenStudentResponsibilities,
    this.onOpenLearningPrompts,
    this.progress = const LearningProgress(),
  });

  static const _featuredIds = <String>[
    'right-to-education',
    'safe-environment',
    'equality-non-discrimination',
    'privacy-and-data',
  ];

  final ValueChanged<ThemeMode>? onThemeModeChanged;
  final ValueChanged<int>? onNavigateToTab;
  final ValueChanged<Topic>? onOpenTopic;
  final VoidCallback? onOpenCategories;
  final VoidCallback? onOpenSearch;
  final VoidCallback? onOpenReference;
  final VoidCallback? onOpenStudentRights;
  final VoidCallback? onOpenFundamentalRights;
  final VoidCallback? onOpenStudentResponsibilities;
  final VoidCallback? onOpenLearningPrompts;
  final LearningProgress progress;

  List<Topic> get _featuredTopics => _featuredIds
      .map(LegalContent.byId)
      .whereType<Topic>()
      .toList(growable: false);

  List<Topic> get _recentTopics => progress.recentlyViewedIds
      .map(LegalContent.byId)
      .whereType<Topic>()
      .toList(growable: false);

  List<Topic> get _continueTopics {
    final unfinished = _recentTopics
        .where((topic) => !progress.completedTopicIds.contains(topic.id))
        .toList(growable: false);
    final ordered = <Topic>[
      ...unfinished,
      ..._recentTopics.where((topic) => !unfinished.contains(topic)),
    ];
    return ordered.take(3).toList(growable: false);
  }

  int get _exploredCount => {
        ...progress.recentlyViewedIds,
        ...progress.completedTopicIds
      }.where((id) => LegalContent.byId(id) != null).length;

  void _openTopic(Topic topic) {
    if (onOpenTopic != null) {
      onOpenTopic!(topic);
    } else {
      onNavigateToTab?.call(1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final recentTopics = _recentTopics;
    final featuredTopics = _featuredTopics;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: const Text('Learna'),
            pinned: true,
            scrolledUnderElevation: 1,
            actions: [
              if (onOpenSearch != null)
                IconButton(
                  tooltip: 'Search',
                  icon: const Icon(Icons.search),
                  onPressed: onOpenSearch,
                ),
              IconButton(
                tooltip: 'Toggle theme',
                icon: const Icon(Icons.brightness_6_outlined),
                onPressed: () {
                  final current = Theme.of(context).brightness;
                  onThemeModeChanged?.call(
                    current == Brightness.dark
                        ? ThemeMode.light
                        : ThemeMode.dark,
                  );
                },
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
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.school_outlined,
                                size: 32,
                                color: colorScheme.onPrimaryContainer),
                            const SizedBox(height: 12),
                            Text(
                              'Welcome to Learna',
                              style: textTheme.headlineMedium?.copyWith(
                                color: colorScheme.onPrimaryContainer,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Know your rights, understand your responsibilities, '
                              'and learn how legal ideas affect everyday student life '
                              'through short lessons, real-life examples and quizzes.',
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onPrimaryContainer,
                              ),
                            ),
                            const SizedBox(height: 18),
                            FilledButton.icon(
                              onPressed: () => onNavigateToTab?.call(1),
                              icon: const Icon(Icons.menu_book_outlined),
                              label: const Text('Explore topics'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        readOnly: true,
                        onTap: onOpenSearch,
                        decoration: InputDecoration(
                          hintText:
                              'Search legal topics, rights and definitions',
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          fillColor: colorScheme.surfaceContainerLow,
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 14),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Card(
                        color: colorScheme.tertiaryContainer,
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.auto_awesome_outlined,
                                    color: colorScheme.onTertiaryContainer,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '20 Student-Rights Learning Prompts',
                                    style: textTheme.titleMedium?.copyWith(
                                      color: colorScheme.onTertiaryContainer,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Explore practical questions about rights, responsibilities, safety and everyday decisions.',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onTertiaryContainer,
                                ),
                              ),
                              const SizedBox(height: 12),
                              FilledButton.tonal(
                                onPressed: onOpenLearningPrompts,
                                child: const Text('Start learning prompts'),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Card(
                        color: colorScheme.secondaryContainer,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.lightbulb_outline,
                                  size: 22,
                                  color: colorScheme.onSecondaryContainer),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Daily legal awareness tip',
                                      style: textTheme.titleSmall?.copyWith(
                                        color: colorScheme.onSecondaryContainer,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      LegalContent.dailyTipFor(DateTime.now()),
                                      style: textTheme.bodyMedium?.copyWith(
                                        color: colorScheme.onSecondaryContainer,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.verified_user_outlined,
                                      color: colorScheme.primary),
                                  const SizedBox(width: 8),
                                  Text('Student Rights module',
                                      style: textTheme.titleMedium),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Seven plain-English chapters on education, '
                                'equality, dignity, privacy, safety, '
                                'non-discrimination and grievance procedures, '
                                'with verified official Indian legal references.',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 12),
                              FilledButton.tonal(
                                onPressed: onOpenStudentRights,
                                child: const Text('Open Student Rights'),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.account_balance_outlined,
                                      color: colorScheme.primary),
                                  const SizedBox(width: 8),
                                  Text('Fundamental Rights module',
                                      style: textTheme.titleMedium),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Articles 14, 15, 16, 19, 21, 21A, 25 and 32 '
                                'explained with simple definitions, examples, '
                                'applicability rules and verified official '
                                'constitutional and Supreme Court references.',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 12),
                              FilledButton.tonal(
                                onPressed: onOpenFundamentalRights,
                                child: const Text('Open Fundamental Rights'),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.volunteer_activism_outlined,
                                      color: colorScheme.primary),
                                  const SizedBox(width: 8),
                                  Text('Student Responsibilities module',
                                      style: textTheme.titleMedium),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Seven practical chapters on discipline, '
                                'respect, academic integrity, attendance, '
                                'campus safety, respect for others and '
                                'responsible technology use, with student-life '
                                'examples and official references.',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 12),
                              FilledButton.tonal(
                                onPressed: onOpenStudentResponsibilities,
                                child:
                                    const Text('Open Student Responsibilities'),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      ProgressSummaryCard(
                        exploredCount: _exploredCount,
                        totalTopics: LegalContent.topics.length,
                        bookmarkCount: progress.bookmarkedIds.length,
                        quizCount: progress.quizResults.length,
                        bestQuizPercentage: progress.bestQuizPercentage,
                      ),
                      const SizedBox(height: 28),
                      const SectionHeader(
                        title: 'Quick navigation',
                        subtitle: 'Jump straight to what you need',
                      ),
                      const SizedBox(height: 12),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final cards = <Widget>[
                            DashboardQuickCard(
                              icon: Icons.menu_book_outlined,
                              title: 'Topics',
                              subtitle: 'Structured lessons in plain language',
                              onTap: () => onNavigateToTab?.call(1),
                            ),
                            DashboardQuickCard(
                              icon: Icons.quiz_outlined,
                              title: 'Quiz',
                              subtitle: 'Check what you have learned',
                              onTap: () => onNavigateToTab?.call(2),
                            ),
                            DashboardQuickCard(
                              icon: Icons.bookmark_outlined,
                              title: 'Bookmarks',
                              subtitle: 'Revisit your saved lessons',
                              onTap: () => onNavigateToTab?.call(3),
                            ),
                            DashboardQuickCard(
                              icon: Icons.gavel_outlined,
                              title: 'Reference',
                              subtitle: 'Concise terms and quick lookups',
                              onTap: onOpenReference ?? () {},
                            ),
                          ];
                          final wide = constraints.maxWidth >= 600;
                          return Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              for (final card in cards)
                                SizedBox(
                                  width: wide
                                      ? (constraints.maxWidth - 12) / 2
                                      : constraints.maxWidth,
                                  child: card,
                                ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 28),
                      SectionHeader(
                        title: 'Legal categories',
                        subtitle:
                            'Browse ${LegalCategories.all.length} focused areas',
                        trailing: TextButton(
                          onPressed: onOpenCategories,
                          child: const Text('View all'),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 44,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: LegalCategories.all.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemBuilder: (context, index) {
                            final category = LegalCategories.all[index];
                            return ActionChip(
                              avatar: Icon(category.icon, size: 18),
                              label: Text(category.title),
                              onPressed: onOpenCategories,
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 28),
                      const SectionHeader(
                        title: 'Featured legal topics',
                        subtitle: 'Start with these essentials',
                      ),
                      const SizedBox(height: 12),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final wide = constraints.maxWidth >= 600;
                          return Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              for (final topic in featuredTopics)
                                SizedBox(
                                  width: wide
                                      ? (constraints.maxWidth - 12) / 2
                                      : constraints.maxWidth,
                                  child: TopicCard(
                                    topic: topic,
                                    isBookmarked: progress.bookmarkedIds
                                        .contains(topic.id),
                                    onTap: () => _openTopic(topic),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 28),
                      const SectionHeader(
                        title: 'Continue learning',
                        subtitle: 'Short lessons picked for your next step',
                      ),
                      const SizedBox(height: 12),
                      if (_continueTopics.isEmpty)
                        Text(
                          'Open any topic to see it here for quick continuation.',
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        )
                      else
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final wide = constraints.maxWidth >= 600;
                            return Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: [
                                for (final topic in _continueTopics)
                                  SizedBox(
                                    width: wide
                                        ? (constraints.maxWidth - 12) / 2
                                        : constraints.maxWidth,
                                    child: TopicCard(
                                      topic: topic,
                                      isBookmarked: progress.bookmarkedIds
                                          .contains(topic.id),
                                      onTap: () => _openTopic(topic),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                      const SizedBox(height: 28),
                      const SectionHeader(title: 'Recently viewed'),
                      const SizedBox(height: 12),
                      if (recentTopics.isEmpty)
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(18),
                            child: Row(
                              children: [
                                Icon(Icons.history_outlined,
                                    size: 22,
                                    color: colorScheme.onSurfaceVariant),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    'Topics you open will appear here so you can '
                                    'pick up where you left off.',
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      else
                        Card(
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            children: [
                              for (final topic in recentTopics) ...[
                                ListTile(
                                  leading: Icon(topic.category.icon,
                                      color: colorScheme.primary),
                                  title: Text(topic.title),
                                  subtitle: Text(topic.category.label),
                                  trailing: const Icon(Icons.chevron_right),
                                  onTap: () => _openTopic(topic),
                                ),
                                if (topic != recentTopics.last)
                                  const Divider(height: 1),
                              ],
                            ],
                          ),
                        ),
                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.info_outline,
                                size: 18, color: colorScheme.onSurfaceVariant),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                LegalContent.disclaimer,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
