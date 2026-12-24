import 'package:flutter/material.dart';

import '../models/learning_progress.dart';
import '../models/legal_category.dart';
import '../models/topic.dart';
import '../screens/category_topics_screen.dart';
import '../screens/home_screen.dart';
import '../screens/legal_categories_screen.dart';
import '../screens/search_screen.dart';
import '../screens/quiz_screen.dart';
import '../screens/reference_screen.dart';
import '../screens/topic_detail_screen.dart';
import '../screens/topics_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key, this.onThemeModeChanged});

  final ValueChanged<ThemeMode>? onThemeModeChanged;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;
  LearningProgress _progress = const LearningProgress();

  static const _destinations = <NavigationDestination>[
    NavigationDestination(
        icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
    NavigationDestination(
        icon: Icon(Icons.menu_book_outlined),
        selectedIcon: Icon(Icons.menu_book),
        label: 'Topics'),
    NavigationDestination(
        icon: Icon(Icons.quiz_outlined), selectedIcon: Icon(Icons.quiz), label: 'Quiz'),
    NavigationDestination(
        icon: Icon(Icons.gavel_outlined),
        selectedIcon: Icon(Icons.gavel),
        label: 'Reference'),
  ];

  void _goToTab(int index) => setState(() => _index = index);

  void _recordView(Topic topic) {
    setState(() => _progress = _progress.recordView(topic.id));
  }

  void _toggleBookmark(String topicId) {
    setState(() => _progress = _progress.toggleBookmark(topicId));
  }

  void _openTopic(Topic topic) {
    _recordView(topic);
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => TopicDetailScreen(
          topic: topic,
          isBookmarked: _progress.bookmarkedIds.contains(topic.id),
          onToggleBookmark: () => _toggleBookmark(topic.id),
        ),
      ),
    );
  }

  void _openCategories() {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => LegalCategoriesScreen(
          onOpenCategory: _openCategory,
          onOpenSearch: _openSearch,
        ),
      ),
    );
  }

  void _openCategory(LegalCategory category) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => CategoryTopicsScreen(
          category: category,
          bookmarkedIds: _progress.bookmarkedIds,
          onBookmarkToggled: _toggleBookmark,
          onOpenTopic: _openTopic,
        ),
      ),
    );
  }

  void _openSearch() {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => SearchScreen(
          onOpenTopic: _openTopic,
          onOpenCategory: _openCategory,
          bookmarkedIds: _progress.bookmarkedIds,
          onBookmarkToggled: _toggleBookmark,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      HomeScreen(
        onThemeModeChanged: widget.onThemeModeChanged,
        onNavigateToTab: _goToTab,
        onOpenTopic: _openTopic,
        onOpenCategories: _openCategories,
        onOpenSearch: _openSearch,
        progress: _progress,
      ),
      TopicsScreen(
        onTopicViewed: _recordView,
        bookmarkedIds: _progress.bookmarkedIds,
        onBookmarkToggled: _toggleBookmark,
        onOpenCategories: _openCategories,
        onOpenSearch: _openSearch,
      ),
      const QuizScreen(),
      const ReferenceScreen(),
    ];

    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: _index, children: screens),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _goToTab,
        destinations: _destinations,
      ),
    );
  }
}
