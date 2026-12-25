import '../data/legal_categories.dart';
import '../data/legal_content.dart';
import '../data/legal_glossary.dart';
import '../models/search_result.dart';
import '../models/topic.dart';

class LegalSearch {
  static const List<String> suggestedKeywords = [
    'student rights',
    'ragging',
    'consent',
    'due process',
    'cyber safety',
    'women safety',
    'privacy',
    'education',
    'responsibilities',
    'plagiarism',
    'child protection',
    'bullying',
    'consumer rights',
    'refund',
    'online shopping',
    'internship',
    'workplace harassment',
    'legal aid',
    'internet shutdown',
    'minimum wage',
  ];

  static SearchResult resultForTopic(Topic topic) => SearchResult(
        id: 'topic:${topic.id}',
        kind: SearchResultKind.topic,
        title: topic.title,
        snippet: _snippet(topic.summary),
        keywords: [topic.category.label, ...topic.relatedTerms],
        topicId: topic.id,
      );

  static List<SearchResult> search(String query) {
    final tokens = _tokens(query);
    if (tokens.isEmpty) return const <SearchResult>[];

    final matches = <({int score, SearchResult result})>[];

    for (final topic in LegalContent.topics) {
      final score = _score(tokens, [
        (topic.title, 8),
        (topic.category.label, 5),
        (topic.relatedTerms.join(' '), 4),
        (topic.summary, 3),
        (topic.keyPoints.join(' '), 2),
        (topic.exampleTitle, 2),
        (topic.explanation, 1),
        (topic.exampleBody, 1),
      ]);
      if (score > 0) {
        matches.add((score: score, result: resultForTopic(topic)));
      }
    }

    for (final entry in LegalGlossary.entries) {
      final score = _score(tokens, [
        (entry.term, 9),
        (entry.category, 4),
        (entry.definition, 3),
      ]);
      if (score > 0) {
        matches.add((
          score: score,
          result: SearchResult(
            id: 'definition:${entry.term}',
            kind: SearchResultKind.definition,
            title: entry.term,
            snippet: _snippet(entry.definition),
            keywords: [entry.category],
            term: entry.term,
          ),
        ));
      }
    }

    for (final category in LegalCategories.all) {
      final score = _score(tokens, [
        (category.title, 8),
        (category.description, 3),
      ]);
      if (score > 0) {
        matches.add((
          score: score,
          result: SearchResult(
            id: 'category:${category.id}',
            kind: SearchResultKind.category,
            title: category.title,
            snippet: _snippet(category.description),
            keywords: const <String>[],
            categoryId: category.id,
          ),
        ));
      }
    }

    matches.sort((a, b) => b.score.compareTo(a.score));
    return matches.map((match) => match.result).toList(growable: false);
  }

  static List<String> suggestions(String query) {
    final normalized = _normalize(query);
    if (normalized.isEmpty) {
      return suggestedKeywords.take(6).toList(growable: false);
    }

    final pool = <String>{
      ...suggestedKeywords,
      ...LegalContent.topics.map((topic) => topic.title),
      ...LegalGlossary.entries.map((entry) => entry.term),
      ...LegalCategories.all.map((category) => category.title),
    };

    final matches = pool
        .where((item) => _normalize(item).contains(normalized))
        .toList()
      ..sort((a, b) {
        final aStarts = _normalize(a).startsWith(normalized) ? 0 : 1;
        final bStarts = _normalize(b).startsWith(normalized) ? 0 : 1;
        return aStarts.compareTo(bStarts);
      });

    return matches.take(6).toList(growable: false);
  }

  static List<String> _tokens(String input) => _normalize(input)
      .split(RegExp(r'\s+'))
      .where((token) => token.isNotEmpty)
      .toList(growable: false);

  static String _normalize(String input) => input.toLowerCase().trim();

  static int _score(List<String> tokens, List<(String field, int weight)> fields) {
    var total = 0;
    for (final token in tokens) {
      var best = 0;
      for (final (field, weight) in fields) {
        final text = _normalize(field);
        if (text.contains(token)) {
          final exactWord =
              RegExp('\\b${RegExp.escape(token)}\\b').hasMatch(text);
          final value = weight + (exactWord ? 2 : 0);
          if (value > best) best = value;
        }
      }
      if (best == 0) return 0;
      total += best;
    }
    return total;
  }

  static String _snippet(String text, [int maxLength = 120]) {
    final clean = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (clean.length <= maxLength) return clean;
    return '${clean.substring(0, maxLength).trimRight()}…';
  }
}
