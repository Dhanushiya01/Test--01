import { useMemo, useState } from 'react';
import { progressStorage } from '../services';
import { Achievement, LearningProgress } from '../types';

const WEEK_DAYS = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'] as const;

export function useLearningProgress() {
  const [progress, setProgress] = useState<LearningProgress>(() =>
    progressStorage.load(),
  );

  const updateProgress = (updater: (prev: LearningProgress) => LearningProgress) => {
    setProgress((prev) => {
      const next = updater(prev);
      progressStorage.save(next);
      return next;
    });
  };

  const completeNextTopic = () => {
    updateProgress((prev) => ({
      ...prev,
      completedTopics: Math.min(prev.totalTopics, prev.completedTopics + 1),
      totalLearningMinutes: prev.totalLearningMinutes + 10,
    }));
  };

  const topicRatio = progress.totalTopics
    ? progress.completedTopics / progress.totalTopics
    : 0;
  const quizRatio = progress.totalQuizQuestions
    ? progress.bestQuizScore / progress.totalQuizQuestions
    : 0;
  const overallPercent = Math.round(((topicRatio + quizRatio) / 2) * 100);

  const maxWeeklyMinutes = Math.max(...progress.weeklyMinutes, 1);

  const weeklyChart = useMemo(
    () =>
      WEEK_DAYS.map((day, idx) => ({
        day,
        minutes: progress.weeklyMinutes[idx] ?? 0,
        ratio: (progress.weeklyMinutes[idx] ?? 0) / maxWeeklyMinutes,
      })),
    [maxWeeklyMinutes, progress.weeklyMinutes],
  );

  const achievements: Achievement[] = useMemo(
    () => [
      {
        id: 'first-steps',
        title: 'First Steps',
        description: 'Complete your first legal awareness topic.',
        icon: 'book',
        unlocked: progress.completedTopics >= 1,
      },
      {
        id: 'streak-starter',
        title: 'Streak Starter',
        description: 'Maintain a 3-day learning streak.',
        icon: 'flame',
        unlocked: progress.dailyStreak >= 3,
      },
      {
        id: 'quiz-achiever',
        title: 'Quiz Achiever',
        description: 'Score 70% or higher on the legal quiz.',
        icon: 'trophy',
        unlocked: quizRatio >= 0.7,
      },
      {
        id: 'rights-champion',
        title: 'Rights Champion',
        description: 'Complete all 6 core legal awareness topics.',
        icon: 'shield-checkmark',
        unlocked: progress.completedTopics >= progress.totalTopics,
      },
    ],
    [progress.completedTopics, progress.dailyStreak, progress.totalTopics, quizRatio],
  );

  return {
    progress,
    topicRatio,
    quizRatio,
    overallPercent,
    weeklyChart,
    achievements,
    completeNextTopic,
  };
}
