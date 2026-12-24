import 'package:flutter/material.dart';

enum SearchResultKind {
  topic,
  definition,
  category,
}

extension SearchResultKindX on SearchResultKind {
  String get label => switch (this) {
        SearchResultKind.topic => 'Topic',
        SearchResultKind.definition => 'Definition',
        SearchResultKind.category => 'Category',
      };

  IconData get icon => switch (this) {
        SearchResultKind.topic => Icons.menu_book_outlined,
        SearchResultKind.definition => Icons.article_outlined,
        SearchResultKind.category => Icons.category_outlined,
      };
}

class SearchResult {
  const SearchResult({
    required this.id,
    required this.kind,
    required this.title,
    required this.snippet,
    required this.keywords,
    this.topicId,
    this.categoryId,
    this.term,
  });

  final String id;
  final SearchResultKind kind;
  final String title;
  final String snippet;
  final List<String> keywords;
  final String? topicId;
  final String? categoryId;
  final String? term;
}
