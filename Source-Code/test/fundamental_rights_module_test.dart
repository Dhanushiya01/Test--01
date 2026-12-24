import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:learna/app/learna_app.dart';
import 'package:learna/data/fundamental_rights_module.dart';
import 'package:learna/data/official_legal_sources.dart';
import 'package:learna/screens/fundamental_rights_screen.dart';

void main() {
  test('module covers the eight requested Constitution articles with limits',
      () {
    expect(
      FundamentalRightsModule.all.map((right) => right.article).toList(),
      ['14', '15', '16', '19', '21', '21A', '25', '32'],
    );

    for (final right in FundamentalRightsModule.all) {
      expect(right.id, isNotEmpty, reason: right.article);
      expect(right.simpleDefinition, isNotEmpty, reason: right.article);
      expect(right.explanation, isNotEmpty, reason: right.article);
      expect(right.appliesTo, isNotEmpty, reason: right.article);
      expect(right.againstWhom, isNotEmpty, reason: right.article);
      expect(right.keyPoints.length, greaterThanOrEqualTo(4),
          reason: right.article);
      expect(right.exampleTitle, isNotEmpty, reason: right.article);
      expect(right.exampleBody, isNotEmpty, reason: right.article);
      expect(right.limitsAndExceptions.length, greaterThanOrEqualTo(3),
          reason: right.article);
      expect(right.citations.length, greaterThanOrEqualTo(2),
          reason: right.article);
      expect(right.takeaways.length, greaterThanOrEqualTo(3),
          reason: right.article);
      expect(right.sources, isNotEmpty, reason: right.article);

      for (final source in right.sources) {
        expect(source.url, startsWith('https://'), reason: source.id);
      }
      for (final citation in right.citations) {
        for (final sourceId in citation.sourceIds) {
          expect(OfficialLegalSources.byId.containsKey(sourceId), isTrue,
              reason: 'Unknown source $sourceId in ${right.id}');
        }
      }
    }

    final article19 = FundamentalRightsModule.all
        .firstWhere((right) => right.article == '19');
    expect(article19.explanation, contains('Article 300A'));
    expect(article19.explanation, contains('Article 358'));

    final article21 = FundamentalRightsModule.all
        .firstWhere((right) => right.article == '21');
    expect(article21.sources.map((source) => source.id),
        containsAll(['constitution', 'maneka-gandhi', 'satender-kumar-antil']));
  });

  testWidgets('article detail renders definitions, applicability and limits',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: FundamentalRightsScreen()));

    expect(find.text('Part III, in plain English'), findsOneWidget);
    expect(find.textContaining('Art. 19 — Freedoms'), findsOneWidget);

    await tester.tap(find.textContaining('Art. 19 — Freedoms'));
    await tester.pumpAndSettle();

    expect(find.text('Simple definition'), findsOneWidget);
    expect(find.text('Where it applies'), findsOneWidget);
    expect(find.text('Applicability and limits'), findsOneWidget);
    expect(
        find.text('Verified constitutional provisions and rulings'),
        findsOneWidget);
    expect(find.text('Official references'), findsOneWidget);
    expect(find.textContaining('Constitution, Article 300A'), findsOneWidget);
  });

  testWidgets('Home module card opens Fundamental Rights', (tester) async {
    await tester.pumpWidget(const LearnaApp());

    await tester.tap(find.text('Open Fundamental Rights'));
    await tester.pumpAndSettle();

    expect(find.text('Part III, in plain English'), findsOneWidget);
  });
}
