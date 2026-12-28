import { AppSettings } from '../types';

const STORAGE_KEY = 'learna_app_settings_v1';

export const DEFAULT_SETTINGS: AppSettings = {
  themeMode: 'light',
  notificationsEnabled: true,
  dailyLegalFactsEnabled: true,
  dailyReminderEnabled: true,
  quizRemindersEnabled: true,
  fontSize: 'medium',
};

let memorySettings: AppSettings = { ...DEFAULT_SETTINGS };

export const settingsStorage = {
  load(): AppSettings {
    try {
      if (typeof globalThis !== 'undefined' && 'localStorage' in globalThis) {
        const raw = globalThis.localStorage?.getItem(STORAGE_KEY);
        if (raw) {
          return { ...DEFAULT_SETTINGS, ...JSON.parse(raw) };
        }
      }
    } catch {
      // Fallback to in-memory store
    }
    return memorySettings;
  },

  save(settings: AppSettings): void {
    memorySettings = settings;
    try {
      if (typeof globalThis !== 'undefined' && 'localStorage' in globalThis) {
        globalThis.localStorage?.setItem(STORAGE_KEY, JSON.stringify(settings));
      }
    } catch {
      // Ignore storage errors in restricted environments
    }
  },
};
