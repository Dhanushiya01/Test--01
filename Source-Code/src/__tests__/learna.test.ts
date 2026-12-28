import assert from 'node:assert/strict';
import { describe, it } from 'node:test';
import { formatTopicCount, matchesQuery } from '../utilities/formatters.ts';
import { QUIZ_QUESTIONS } from '../data/quizQuestions.ts';
import { LEGAL_HELP_RESOURCES } from '../data/legalHelpResources.ts';
import { DAILY_CHALLENGES } from '../data/dailyChallenges.ts';

describe('formatters utilities', () => {
  it('matchesQuery handles case-insensitivity and empty queries', () => {
    assert.equal(matchesQuery('Fundamental Rights', 'fundamental'), true);
    assert.equal(matchesQuery('Fundamental Rights', '  RIGHTS  '), true);
    assert.equal(matchesQuery('Fundamental Rights', ''), true);
    assert.equal(matchesQuery('Fundamental Rights', 'cyber'), false);
  });

  it('formatTopicCount handles singular and plural counts', () => {
    assert.equal(formatTopicCount(1), '1 topic');
    assert.equal(formatTopicCount(0), '0 topics');
    assert.equal(formatTopicCount(6), '6 topics');
  });
});

describe('quizQuestions dataset integrity', () => {
  it('contains at least 50 well-formed multiple-choice questions', () => {
    assert.ok(QUIZ_QUESTIONS.length >= 50, 'Expected at least 50 questions');
    const seenIds = new Set<string>();
    for (const q of QUIZ_QUESTIONS) {
      assert.ok(!seenIds.has(q.id), `Duplicate question id: ${q.id}`);
      seenIds.add(q.id);
      assert.equal(q.options.length, 4, `Question ${q.id} must have 4 options`);
      assert.ok(
        q.correctIndex >= 0 && q.correctIndex <= 3,
        `Question ${q.id} has invalid correctIndex: ${q.correctIndex}`,
      );
      assert.ok(q.explanation.trim().length > 0, `Question ${q.id} missing explanation`);
      assert.ok(q.category.trim().length > 0, `Question ${q.id} missing category`);
    }
  });
});

describe('dailyChallenges & legalHelpResources integrity', () => {
  it('daily challenges each have 4 options and valid correctIndex', () => {
    assert.ok(DAILY_CHALLENGES.length >= 5);
    for (const item of DAILY_CHALLENGES) {
      assert.equal(item.options.length, 4);
      assert.ok(item.correctIndex >= 0 && item.correctIndex <= 3);
      assert.ok(item.legalFact.trim().length > 0);
    }
  });

  it('legal help resources include official Indian helplines', () => {
    assert.ok(LEGAL_HELP_RESOURCES.length >= 6);
    const helplines = LEGAL_HELP_RESOURCES.map((r) => r.helpline).filter(Boolean);
    assert.ok(helplines.includes('1800-180-5522'));
    assert.ok(helplines.includes('1930'));
    assert.ok(helplines.includes('112'));
  });
});
