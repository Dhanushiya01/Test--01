import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:learna/data/official_legal_sources.dart';
import 'package:learna/data/quiz_bank.dart';
import 'package:learna/models/learning_progress.dart';
import 'package:learna/screens/quiz_screen.dart';

void main() {
  test('quiz bank has valid four-option questions with verified sources', () {
    expect(QuizBank.all.length, 3);
    expect(QuizBank.totalQuestions, greaterThanOrEqualTo(15));

    final ids = <String>{};
    for (final quiz in QuizBank.all) {
      expect(ids.add(quiz.id), isTrue, reason: quiz.id);
      expect(quiz.questions.length, greaterThanOrEqualTo(5), reason: quiz.id);
      for (final question in quiz.questions) {
        expect(question.options.length, 4, reason: question.id);
        expect(question.correctIndex, greaterThanOrEqualTo(0), reason: question.id);
        expect(question.correctIndex, lessThan(4), reason: question.id);
        expect(question.explanation.trim().isNotEmpty, isTrue, reason: question.id);
        expect(question.sourceIds, isNotEmpty, reason: question.id);
        for (final sourceId in question.sourceIds) {
          expect(OfficialLegalSources.byId.containsKey(sourceId), isTrue,
              reason: 'Unknown source $sourceId in ${question.id}');
        }
      }
    }
  });

  testWidgets('quiz gives instant feedback, explanations and records score',
      (tester) async {
    QuizResult? recorded;
    await tester.pumpWidget(MaterialApp(
      home: QuizScreen(
        onQuizCompleted: (quizId, score, total) {
          recorded = QuizResult(score: score, total: total, quizId: quizId);
        },
      ),
    ));

    expect(find.text('Choose a quiz'), findsOneWidget);
    await tester.tap(find.text('Start quiz').first);
    await tester.pumpAndSettle();

    expect(find.text('Question 1 of 6'), findsOneWidget);
    final first = QuizBank.all.first.questions.first;
    final wrongIndex =
        first.correctIndex == 0 ? 1 : 0;

    await tester.tap(find.text(first.options[wrongIndex]));
    await tester.pumpAndSettle();
    expect(find.text('Not quite'), findsOneWidget);
    expect(find.text(first.explanation), findsOneWidget);

    await tester.tap(find.text('Next question'));
    await tester.pumpAndSettle();
    expect(find.text('Question 2 of 6'), findsOneWidget);

    for (var i = 1; i < QuizBank.all.first.questions.length; i++) {
      final question = QuizBank.all.first.questions[i];
      await tester.tap(find.text(question.options[question.correctIndex]));
      await tester.pumpAndSettle();
      expect(find.text('Correct'), findsOneWidget);
      await tester.tap(i == QuizBank.all.first.questions.length - 1
          ? find.text('Finish quiz')
          : find.text('Next question'));
      await tester.pumpAndSettle();
    }

    expect(find.text('Quiz complete'), findsOneWidget);
    expect(find.text('Answer review'), findsOneWidget);
    expect(recorded, isNotNull);
    expect(recorded!.quizId, 'student-rights-quiz');
    expect(recorded!.total, 6);
    expect(recorded!.score, 5);
  });
}
