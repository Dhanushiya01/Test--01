import { LearningProgress } from '../types';

const STORAGE_KEY = 'learna_learning_progress_v1';

export const DEFAULT_PROGRESS: LearningProgress = {
  completedTopics: 4,
  totalTopics: 6,
  bestQuizScore: 41,
  totalQuizQuestions: 50,
  totalLearningMinutes: 95,
  dailyStreak: 4,
  weeklyMinutes: [10, 18, 12, 22, 15, 8, 10],
};

let memoryStore: LearningProgress = { ...DEFAULT_PROGRESS };

export const progressStorage = {
  load(): LearningProgress {
    try {
      if (typeof globalThis !== 'undefined' && 'localStorage' in globalThis) {
        const raw = globalThis.localStorage?.getItem(STORAGE_KEY);
        if (raw) {
          return { ...DEFAULT_PROGRESS, ...JSON.parse(raw) };
        }
      }
    } catch {
      // Fallback to in-memory store
    }
    return memoryStore;
  },

  save(progress: LearningProgress): void {
    memoryStore = progress;
    try {
      if (typeof globalThis !== 'undefined' && 'localStorage' in globalThis) {
        globalThis.localStorage?.setItem(STORAGE_KEY, JSON.stringify(progress));
      }
    } catch {
      // Ignore storage errors in restricted environments
    }
  },
};
