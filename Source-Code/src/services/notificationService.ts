import { AppSettings } from '../types';

export type NotificationTopic =
  | 'daily_legal_fact'
  | 'learning_reminder'
  | 'daily_challenge'
  | 'quiz_reminder';

const NOTIFICATION_COPY: Record<
  NotificationTopic,
  { title: string; body: string }
> = {
  daily_legal_fact: {
    title: 'Daily Legal Fact',
    body: 'Article 21A guarantees free and compulsory education for children aged 6–14.',
  },
  learning_reminder: {
    title: 'Time to Learn with Learna',
    body: 'Spend 5 minutes exploring your rights and responsibilities today.',
  },
  daily_challenge: {
    title: 'Daily Legal Challenge Ready',
    body: 'Answer today’s question to keep your learning streak alive!',
  },
  quiz_reminder: {
    title: 'Practice Quiz Reminder',
    body: 'Test your knowledge across 50 legal awareness questions.',
  },
};

export const notificationService = {
  async requestPermissions(): Promise<boolean> {
    // Ready to integrate with `expo-notifications` once installed.
    return true;
  },

  async syncSchedules(settings: AppSettings): Promise<string[]> {
    const active: string[] = [];
    if (!settings.notificationsEnabled) {
      return active;
    }
    if (settings.dailyLegalFactsEnabled) active.push('daily_legal_fact');
    if (settings.dailyReminderEnabled) active.push('learning_reminder');
    active.push('daily_challenge');
    if (settings.quizRemindersEnabled) active.push('quiz_reminder');
    return active;
  },

  getPreviewCopy(topic: NotificationTopic) {
    return NOTIFICATION_COPY[topic];
  },
};
