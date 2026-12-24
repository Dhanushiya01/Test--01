import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:learna/app/learna_app.dart';
import 'package:learna/data/official_legal_sources.dart';
import 'package:learna/data/student_responsibilities_module.dart';
import 'package:learna/screens/student_responsibilities_screen.dart';

void main() {
  test('module covers all seven responsibility areas with verified sources',
      () {
    expect(
      StudentResponsibilitiesModule.all.map((item) => item.id).toList(),
      [
        'discipline',
        'respect-for-teachers-and-classroom',
        'academic-integrity',
        'attendance',
        'campus-safety',
        'respect-for-others',
        'responsible-use-of-technology',
      ],
    );

    for (final item in StudentResponsibilitiesModule.all) {
      expect(item.simpleDefinition, isNotEmpty, reason: item.id);
      expect(item.explanation, isNotEmpty, reason: item.id);
      expect(item.keyPoints.length, greaterThanOrEqualTo(4), reason: item.id);
      expect(item.exampleTitle, isNotEmpty, reason: item.id);
      expect(item.exampleBody, isNotEmpty, reason: item.id);
      expect(item.practicalSteps.length, greaterThanOrEqualTo(3),
          reason: item.id);
      expect(item.scopeAndLimits.length, greaterThanOrEqualTo(3),
          reason: item.id);
      expect(item.bases.length, greaterThanOrEqualTo(2), reason: item.id);
      expect(item.whereToSeekHelp, isNotEmpty, reason: item.id);
      expect(item.takeaways.length, greaterThanOrEqualTo(3), reason: item.id);
      expect(item.sources, isNotEmpty, reason: item.id);

      for (final source in item.sources) {
        expect(source.url, startsWith('https://'), reason: source.id);
      }
      for (final basis in item.bases) {
        for (final sourceId in basis.sourceIds) {
          expect(OfficialLegalSources.byId.containsKey(sourceId), isTrue,
              reason: 'Unknown source $sourceId in ${item.id}');
        }
      }
    }

    final integrity = StudentResponsibilitiesModule.all
        .firstWhere((item) => item.id == 'academic-integrity');
    expect(integrity.sources.map((source) => source.id),
        contains('ugc-integrity-2018'));

    final technology = StudentResponsibilitiesModule.all
        .firstWhere((item) => item.id == 'responsible-use-of-technology');
    expect(technology.sources.map((source) => source.id),
        containsAll(['dpdp', 'it-act']));
  });

  testWidgets('chapter detail renders examples, steps, limits and references',
      (tester) async {
    await tester.pumpWidget(
        const MaterialApp(home: StudentResponsibilitiesScreen()));

    expect(find.text('What responsible students do'), findsOneWidget);
    expect(find.text('Academic integrity and honest work'), findsOneWidget);

    await tester.tap(find.text('Academic integrity and honest work'));
    await tester.pumpAndSettle();

    expect(find.text('Simple definition'), findsOneWidget);
    expect(find.text('Practical steps for students'), findsOneWidget);
    expect(find.text('See it in student life'), findsOneWidget);
    expect(find.text('Scope and limits'), findsOneWidget);
    expect(find.text('Verified legal and regulatory basis'), findsOneWidget);
    expect(find.text('Official references'), findsOneWidget);
    expect(find.textContaining('UGC Academic Integrity Regulations, 2018'),
        findsOneWidget);
  });

  testWidgets('Home module card opens Student Responsibilities',
      (tester) async {
    await tester.pumpWidget(const LearnaApp());

    await tester.tap(find.text('Open Student Responsibilities'));
    await tester.pumpAndSettle();

    expect(find.text('What responsible students do'), findsOneWidget);
  });
}
