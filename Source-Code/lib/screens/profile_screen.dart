import 'package:flutter/material.dart';

import '../data/legal_categories.dart';
import '../data/legal_content.dart';
import '../models/learning_progress.dart';
import '../widgets/progress_summary_card.dart';
import '../widgets/section_header.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.progress,
    required this.themeMode,
    this.onThemeModeChanged,
    this.onOpenReference,
    this.onOpenCategories,
    this.onOpenSearch,
    this.onOpenBookmarks,
    this.onOpenStudentRights,
    this.onOpenFundamentalRights,
    this.onOpenStudentResponsibilities,
    this.onClearSearchHistory,
  });

  final LearningProgress progress;
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode>? onThemeModeChanged;
  final VoidCallback? onOpenReference;
  final VoidCallback? onOpenCategories;
  final VoidCallback? onOpenSearch;
  final VoidCallback? onOpenBookmarks;
  final VoidCallback? onOpenStudentRights;
  final VoidCallback? onOpenFundamentalRights;
  final VoidCallback? onOpenStudentResponsibilities;
  final VoidCallback? onClearSearchHistory;

  int get _exploredCount =>
      {...progress.recentlyViewedIds, ...progress.completedTopicIds}
          .where((id) => LegalContent.byId(id) != null)
          .length;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomScrollView(
      slivers: [
        const SliverAppBar(
          title: Text('Profile'),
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
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 28,
                              backgroundColor: colorScheme.primaryContainer,
                              child: Icon(Icons.person_outline,
                                  size: 30,
                                  color: colorScheme.onPrimaryContainer),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Your Learna profile',
                                      style: textTheme.titleLarge),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Offline learning with no account required. '
                                    'Your progress stays on this device.',
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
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
                      title: 'Appearance',
                      subtitle: 'Choose how Learna looks',
                    ),
                    const SizedBox(height: 12),
                    SegmentedButton<ThemeMode>(
                      segments: const [
                        ButtonSegment(
                          value: ThemeMode.system,
                          label: Text('System'),
                          icon: Icon(Icons.brightness_auto_outlined),
                        ),
                        ButtonSegment(
                          value: ThemeMode.light,
                          label: Text('Light'),
                          icon: Icon(Icons.light_mode_outlined),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          label: Text('Dark'),
                          icon: Icon(Icons.dark_mode_outlined),
                        ),
                      ],
                      selected: {themeMode},
                      onSelectionChanged: (selection) {
                        onThemeModeChanged?.call(selection.first);
                      },
                    ),
                    if (progress.searchHistory.isNotEmpty) ...[
                      const SizedBox(height: 28),
                      SectionHeader(
                        title: 'Recent searches',
                        subtitle: 'Saved on this device',
                        trailing: TextButton(
                          onPressed: onClearSearchHistory,
                          child: const Text('Clear history'),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final term in progress.searchHistory)
                            ActionChip(
                              avatar: const Icon(Icons.history, size: 16),
                              label: Text(term),
                              onPressed: onOpenSearch,
                            ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 28),
                    const SectionHeader(title: 'Explore more'),
                    const SizedBox(height: 12),
                    Card(
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        children: [
                          ListTile(
                            leading: const Icon(
                                Icons.volunteer_activism_outlined),
                            title: const Text('Student Responsibilities module'),
                            subtitle: const Text(
                                '7 chapters with student-life examples'),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: onOpenStudentResponsibilities,
                          ),
                          const Divider(height: 1),
                          ListTile(
                            leading:
                                const Icon(Icons.account_balance_outlined),
                            title: const Text('Fundamental Rights module'),
                            subtitle: const Text(
                                '8 articles with definitions and limits'),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: onOpenFundamentalRights,
                          ),
                          const Divider(height: 1),
                          ListTile(
                            leading: const Icon(Icons.verified_user_outlined),
                            title: const Text('Student Rights module'),
                            subtitle:
                                const Text('7 chapters with official references'),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: onOpenStudentRights,
                          ),
                          const Divider(height: 1),
                          ListTile(
                            leading: const Icon(Icons.gavel_outlined),
                            title: const Text('Legal reference'),
                            subtitle: const Text('Concise terms and quick lookups'),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: onOpenReference,
                          ),
                          const Divider(height: 1),
                          ListTile(
                            leading: const Icon(Icons.category_outlined),
                            title: const Text('Legal categories'),
                            subtitle: Text(
                                'Browse all ${LegalCategories.all.length} focus areas'),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: onOpenCategories,
                          ),
                          const Divider(height: 1),
                          ListTile(
                            leading: const Icon(Icons.search),
                            title: const Text('Search'),
                            subtitle: const Text('Find topics, rights and definitions'),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: onOpenSearch,
                          ),
                          const Divider(height: 1),
                          ListTile(
                            leading: const Icon(Icons.bookmark_outlined),
                            title: const Text('Bookmarks'),
                            subtitle: const Text('Topics you saved'),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: onOpenBookmarks,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      LegalContent.disclaimer,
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
