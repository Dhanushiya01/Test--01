import { useState } from 'react';
import { settingsStorage } from '../services';
import { AppSettings, FontSizePreference, ThemeMode } from '../types';

export function useSettings() {
  const [settings, setSettings] = useState<AppSettings>(() =>
    settingsStorage.load(),
  );

  const updateSettings = (patch: Partial<AppSettings>) => {
    setSettings((prev) => {
      const next = { ...prev, ...patch };
      settingsStorage.save(next);
      return next;
    });
  };

  const setThemeMode = (themeMode: ThemeMode) => updateSettings({ themeMode });
  const setNotificationsEnabled = (notificationsEnabled: boolean) =>
    updateSettings({ notificationsEnabled });
  const setDailyReminderEnabled = (dailyReminderEnabled: boolean) =>
    updateSettings({ dailyReminderEnabled });
  const setFontSize = (fontSize: FontSizePreference) =>
    updateSettings({ fontSize });

  return {
    settings,
    setThemeMode,
    setNotificationsEnabled,
    setDailyReminderEnabled,
    setFontSize,
  };
}
