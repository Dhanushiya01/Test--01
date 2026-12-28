import { useMemo, useState } from 'react';
import { DAILY_CHALLENGES } from '../data/dailyChallenges';

function getTodayChallengeIndex(): number {
  const now = new Date();
  const dayOfYear = Math.floor(
    (now.getTime() - new Date(now.getFullYear(), 0, 0).getTime()) /
      (1000 * 60 * 60 * 24),
  );
  return dayOfYear % DAILY_CHALLENGES.length;
}

export function useDailyChallenge() {
  const challenge = useMemo(
    () => DAILY_CHALLENGES[getTodayChallengeIndex()],
    [],
  );

  const [selectedOption, setSelectedOption] = useState<number | null>(null);
  const [isSubmitted, setIsSubmitted] = useState(false);
  const [streak, setStreak] = useState(3);

  const isCorrect =
    isSubmitted && selectedOption === challenge.correctIndex;

  const submitAnswer = () => {
    if (selectedOption === null || isSubmitted) {
      return;
    }
    setIsSubmitted(true);
    setStreak((prev) => prev + 1);
  };

  return {
    challenge,
    selectedOption,
    setSelectedOption,
    isSubmitted,
    isCorrect,
    streak,
    submitAnswer,
  };
}
