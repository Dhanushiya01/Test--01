import 'package:flutter_test/flutter_test.dart';

import 'package:learna/data/legal_content.dart';
import 'package:learna/models/topic.dart';

void main() {
  group('LegalContent', () {
    test('has unique ids and complete content', () {
      final ids = <String>{};
      for (final topic in LegalContent.topics) {
        expect(ids.add(topic.id), isTrue, reason: 'Duplicate id: ${topic.id}');
        expect(topic.title.trim().isNotEmpty, isTrue);
        expect(topic.summary.trim().isNotEmpty, isTrue);
        expect(topic.explanation.trim().isNotEmpty, isTrue);
        expect(topic.keyPoints.length, greaterThanOrEqualTo(3));
        expect(topic.exampleTitle.trim().isNotEmpty, isTrue);
        expect(topic.exampleBody.trim().isNotEmpty, isTrue);
        expect(topic.relatedTerms.length, greaterThanOrEqualTo(2));
        expect(topic.readingMinutes, greaterThan(0));
      }
    });

    test('covers every category with at least three topics', () {
      for (final category in TopicCategory.values) {
        expect(LegalContent.byCategory(category).length, greaterThanOrEqualTo(3),
            reason: 'Category ${category.label} has too few topics');
      }
      expect(
        LegalContent.byCategory(TopicCategory.values.first).length +
            LegalContent.byCategory(TopicCategory.values[1]).length +
            LegalContent.byCategory(TopicCategory.values[2]).length +
            LegalContent.byCategory(TopicCategory.values[3]).length,
        LegalContent.topics.length,
      );
    });

    test('byId resolves known topics and returns null for unknown ids', () {
      expect(LegalContent.byId('right-to-education')?.title, 'The Right to Education');
      expect(LegalContent.byId('does-not-exist'), isNull);
    });

    test('disclaimer is present', () {
      expect(LegalContent.disclaimer, contains('not'));
      expect(LegalContent.disclaimer, contains('legal advice'));
    });
  });
}
