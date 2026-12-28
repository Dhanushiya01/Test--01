export type LegalTopic = {
  id: string;
  title: string;
  category: string;
  summary: string;
  icon: 'shield-checkmark' | 'cart' | 'lock-closed' | 'briefcase' | 'home' | 'car';
  readTime: string;
  keyPoints: string[];
  introduction: string;
  meaning: string;
  studentExamples: string[];
  practicalSituations: string[];
  keyTakeaways: string[];
  relatedTopicIds: string[];
  sources: string[];
};

export type StudentRightTopic = {
  id: string;
  title: string;
  subtitle: string;
  icon:
    | 'school'
    | 'scale'
    | 'chatbubbles'
    | 'lock-closed'
    | 'shield-checkmark'
    | 'heart';
  readTime: string;
  definition: string;
  explanation: string;
  examples: string[];
  practicalGuidance: string[];
};

export type StudentResponsibility = {
  id: string;
  title: string;
  subtitle: string;
  icon:
    | 'checkmark-done-circle'
    | 'calendar'
    | 'people'
    | 'ribbon'
    | 'medkit'
    | 'phone-portrait'
    | 'hand-left';
  readTime: string;
  explanation: string;
  examples: string[];
};

export type LegalTerm = {
  id: string;
  term: string;
  category: string;
  definition: string;
  example: string;
};

export type AwarenessCategory = {
  id: string;
  title: string;
  summary: string;
  icon:
    | 'school'
    | 'library'
    | 'shield-checkmark'
    | 'warning'
    | 'people-circle'
    | 'cart'
    | 'lock-closed'
    | 'checkmark-done-circle';
  readTime: string;
  overview: string;
  keyPoints: string[];
  actionTips: string[];
};

export type QuizQuestion = {
  id: string;
  category: string;
  question: string;
  options: [string, string, string, string];
  correctIndex: number;
  explanation: string;
};

export type DailyChallenge = {
  id: string;
  title: string;
  category: string;
  question: string;
  options: [string, string, string, string];
  correctIndex: number;
  explanation: string;
  legalFact: string;
};

export type Achievement = {
  id: string;
  title: string;
  description: string;
  icon: 'trophy' | 'flame' | 'book' | 'school' | 'shield-checkmark' | 'star';
  unlocked: boolean;
};

export type LearningProgress = {
  completedTopics: number;
  totalTopics: number;
  bestQuizScore: number;
  totalQuizQuestions: number;
  totalLearningMinutes: number;
  dailyStreak: number;
  weeklyMinutes: number[];
};

export type BookmarkItem = {
  id: string;
  title: string;
  subtitle: string;
  type: 'topic' | 'definition' | 'material';
  savedAt: string;
};

export type SearchResultType =
  | 'Topic'
  | 'Right'
  | 'Responsibility'
  | 'Term'
  | 'Resource';

export type SearchResultItem = {
  id: string;
  title: string;
  subtitle: string;
  type: SearchResultType;
  category: string;
  targetId: string;
};

export type UserProfile = {
  name: string;
  email: string;
  avatarId: string;
};

export type ThemeMode = 'light' | 'dark';
export type FontSizePreference = 'small' | 'medium' | 'large';

export type AppSettings = {
  themeMode: ThemeMode;
  notificationsEnabled: boolean;
  dailyLegalFactsEnabled: boolean;
  dailyReminderEnabled: boolean;
  quizRemindersEnabled: boolean;
  fontSize: FontSizePreference;
};

export type HelpResource = {
  id: string;
  issue: string;
  title: string;
  description: string;
  guidance: string;
  helpline?: string;
  website?: string;
  icon:
    | 'warning'
    | 'shield-checkmark'
    | 'people-circle'
    | 'call'
    | 'cart'
    | 'scale';
};

export type RootTabParamList = {
  Home: undefined;
  Topics: undefined;
  Quiz: undefined;
  Profile: undefined;
};

export type RootStackParamList = {
  Splash: undefined;
  Onboarding: undefined;
  MainTabs: undefined;
  TopicDetail: { topic: LegalTopic };
  StudentRights: undefined;
  StudentRightDetail: { right: StudentRightTopic };
  StudentResponsibilities: undefined;
  StudentResponsibilityDetail: { responsibility: StudentResponsibility };
  LegalDictionary: undefined;
  CategoryDetail: { category: AwarenessCategory };
  DailyChallenge: undefined;
  SavedItems: undefined;
  GlobalSearch: undefined;
  Settings: undefined;
  LegalHelp: undefined;
};
