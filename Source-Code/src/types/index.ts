export type LegalTopic = {
  id: string;
  title: string;
  category: string;
  summary: string;
  icon: 'shield-checkmark' | 'cart' | 'lock-closed' | 'briefcase' | 'home' | 'car';
  readTime: string;
  keyPoints: string[];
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
};
