import 'package:flutter/material.dart';

import '../models/learning_progress.dart';
import '../models/legal_category.dart';
import '../services/progress_storage.dart';
import '../models/topic.dart';
import '../screens/bookmarks_screen.dart';
import '../screens/category_topics_screen.dart';
import '../screens/fundamental_rights_screen.dart';
import '../screens/home_screen.dart';
import '../screens/legal_categories_screen.dart';
import '../screens/learning_prompts_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/quiz_screen.dart';
import '../screens/reference_screen.dart';
import '../screens/search_screen.dart';
import '../screens/student_responsibilities_screen.dart';
import '../screens/student_rights_screen.dart';
import '../screens/topic_detail_screen.dart';
import '../screens/topics_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    this.themeMode = ThemeMode.system,
    this.onThemeModeChanged,
    this.store,
    this.initialProgress = const LearningProgress(),
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode>? onThemeModeChanged;
  final LearningProgressStore? store;
  final LearningProgress initialProgress;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;
  late LearningProgress _progress;
  Future<void> _saveQueue = Future<void>.value();

  LearningProgressStore get _store =>
      widget.store ?? const InMemoryProgressStore();

  @override
  void initState() {
    super.initState();
    _progress = widget.initialProgress;
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final loaded = await _store.loadProgress();
    if (!mounted) return;
    setState(() => _progress = loaded);
  }

  void _updateProgress(LearningProgress next) {
    setState(() => _progress = next);
    _saveQueue =
        _saveQueue.then((_) => _store.saveProgress(next)).catchError((_) {});
  }

  static const _destinations = <NavigationDestination>[
    NavigationDestination(
        icon: Icon(Icons.home_outlined),
        selectedIcon: Icon(Icons.home),
        label: 'Home'),
    NavigationDestination(
        icon: Icon(Icons.menu_book_outlined),
        selectedIcon: Icon(Icons.menu_book),
        label: 'Topics'),
    NavigationDestination(
        icon: Icon(Icons.quiz_outlined),
        selectedIcon: Icon(Icons.quiz),
        label: 'Quiz'),
    NavigationDestination(
        icon: Icon(Icons.bookmark_border),
        selectedIcon: Icon(Icons.bookmark),
        label: 'Bookmarks'),
    NavigationDestination(
        icon: Icon(Icons.person_outline),
        selectedIcon: Icon(Icons.person),
        label: 'Profile'),
  ];

  void _goToTab(int index) => setState(() => _index = index);

  void _recordView(Topic topic) =>
      _updateProgress(_progress.recordView(topic.id));

  void _toggleBookmark(String topicId) =>
      _updateProgress(_progress.toggleBookmark(topicId));

  void _markCompleted(String topicId) =>
      _updateProgress(_progress.markCompleted(topicId));

  void _completePrompt(String promptId) =>
      _updateProgress(_progress.completePrompt(promptId));

  void _recordSearch(String query) =>
      _updateProgress(_progress.recordSearch(query));

  void _clearSearchHistory() => _updateProgress(_progress.clearSearchHistory());

  void _onQuizCompleted(String quizId, int score, int total) =>
      _updateProgress(_progress.addQuizResult(score, total, quizId: quizId));

  void _openTopic(Topic topic) {
    _recordView(topic);
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => TopicDetailScreen(
          topic: topic,
          isBookmarked: _progress.bookmarkedIds.contains(topic.id),
          onToggleBookmark: () => _toggleBookmark(topic.id),
          isCompleted: _progress.completedTopicIds.contains(topic.id),
          onMarkCompleted: () => _markCompleted(topic.id),
          onOpenRelatedTopic: _openTopic,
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
          searchHistory: _progress.searchHistory,
          onRecordSearch: _recordSearch,
          onClearSearchHistory: _clearSearchHistory,
        ),
      ),
    );
  }

  void _openReference() {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(builder: (_) => const ReferenceScreen()),
    );
  }

  void _openStudentRights() {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(builder: (_) => const StudentRightsScreen()),
    );
  }

  void _openFundamentalRights() {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(builder: (_) => const FundamentalRightsScreen()),
    );
  }

  void _openStudentResponsibilities() {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
          builder: (_) => const StudentResponsibilitiesScreen()),
    );
  }

  void _openLearningPrompts() {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => LearningPromptsScreen(
          completedPromptIds: _progress.completedPromptIds,
          onOpenTopic: _openTopic,
          onCompletePrompt: _completePrompt,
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
        onOpenReference: _openReference,
        onOpenStudentRights: _openStudentRights,
        onOpenFundamentalRights: _openFundamentalRights,
        onOpenStudentResponsibilities: _openStudentResponsibilities,
        onOpenLearningPrompts: _openLearningPrompts,
        progress: _progress,
      ),
      TopicsScreen(
        onTopicViewed: _recordView,
        bookmarkedIds: _progress.bookmarkedIds,
        onBookmarkToggled: _toggleBookmark,
        onOpenCategories: _openCategories,
        onOpenSearch: _openSearch,
      ),
      QuizScreen(
        progress: _progress,
        onQuizCompleted: _onQuizCompleted,
      ),
      BookmarksScreen(
        bookmarkedIds: _progress.bookmarkedIds,
        onOpenTopic: _openTopic,
        onBookmarkToggled: _toggleBookmark,
        onBrowseTopics: () => _goToTab(1),
      ),
      ProfileScreen(
        progress: _progress,
        themeMode: widget.themeMode,
        onThemeModeChanged: widget.onThemeModeChanged,
        onOpenReference: _openReference,
        onOpenCategories: _openCategories,
        onOpenSearch: _openSearch,
        onOpenBookmarks: () => _goToTab(3),
        onOpenStudentRights: _openStudentRights,
        onOpenFundamentalRights: _openFundamentalRights,
        onOpenStudentResponsibilities: _openStudentResponsibilities,
        onClearSearchHistory: _clearSearchHistory,
      ),
    ];

    return PopScope(
      canPop: _index == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _index != 0) {
          _goToTab(0);
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: IndexedStack(index: _index, children: screens),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: _goToTab,
          destinations: _destinations,
        ),
      ),
    );
  }
}
