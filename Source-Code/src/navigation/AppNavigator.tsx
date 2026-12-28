import React from 'react';
import { createBottomTabNavigator } from '@react-navigation/bottom-tabs';
import { createNativeStackNavigator } from '@react-navigation/native-stack';
import { Ionicons } from '@expo/vector-icons';
import { COLORS } from '../constants/theme';
import { CategoryDetailScreen } from '../screens/CategoryDetailScreen';
import { DailyChallengeScreen } from '../screens/DailyChallengeScreen';
import { GlobalSearchScreen } from '../screens/GlobalSearchScreen';
import { HomeScreen } from '../screens/HomeScreen';
import { LegalDictionaryScreen } from '../screens/LegalDictionaryScreen';
import { LegalHelpScreen } from '../screens/LegalHelpScreen';
import { OnboardingScreen } from '../screens/OnboardingScreen';
import { ProfileScreen } from '../screens/ProfileScreen';
import { QuizScreen } from '../screens/QuizScreen';
import { SavedItemsScreen } from '../screens/SavedItemsScreen';
import { SettingsScreen } from '../screens/SettingsScreen';
import { SplashScreen } from '../screens/SplashScreen';
import { StudentResponsibilitiesScreen } from '../screens/StudentResponsibilitiesScreen';
import { StudentResponsibilityDetailScreen } from '../screens/StudentResponsibilityDetailScreen';
import { StudentRightDetailScreen } from '../screens/StudentRightDetailScreen';
import { StudentRightsScreen } from '../screens/StudentRightsScreen';
import { TopicDetailScreen } from '../screens/TopicDetailScreen';
import { TopicsScreen } from '../screens/TopicsScreen';
import { RootStackParamList, RootTabParamList } from '../types';

const Tab = createBottomTabNavigator<RootTabParamList>();
const Stack = createNativeStackNavigator<RootStackParamList>();

function MainTabs() {
  return (
    <Tab.Navigator
      screenOptions={({ route }) => ({
        headerShown: false,
        tabBarActiveTintColor: COLORS.primary,
        tabBarInactiveTintColor: COLORS.textSecondary,
        tabBarStyle: {
          backgroundColor: COLORS.surface,
          borderTopColor: COLORS.border,
          minHeight: 60,
          paddingBottom: 6,
          paddingTop: 4,
        },
        tabBarLabelStyle: {
          fontSize: 12,
          fontWeight: '600',
        },
        tabBarIcon: ({ color, size, focused }) => {
          const icons: Record<keyof RootTabParamList, keyof typeof Ionicons.glyphMap> = {
            Home: focused ? 'home' : 'home-outline',
            Topics: focused ? 'book' : 'book-outline',
            Quiz: focused ? 'school' : 'school-outline',
            Profile: focused ? 'person' : 'person-outline',
          };
          return <Ionicons name={icons[route.name]} size={size} color={color} />;
        },
      })}
    >
      <Tab.Screen
        name="Home"
        component={HomeScreen}
        options={{ tabBarAccessibilityLabel: 'Home dashboard tab' }}
      />
      <Tab.Screen
        name="Topics"
        component={TopicsScreen}
        options={{ tabBarAccessibilityLabel: 'Legal categories tab' }}
      />
      <Tab.Screen
        name="Quiz"
        component={QuizScreen}
        options={{ tabBarAccessibilityLabel: 'Legal awareness quiz tab' }}
      />
      <Tab.Screen
        name="Profile"
        component={ProfileScreen}
        options={{ tabBarAccessibilityLabel: 'Profile and progress tab' }}
      />
    </Tab.Navigator>
  );
}

export function AppNavigator() {
  return (
    <Stack.Navigator
      initialRouteName="Splash"
      screenOptions={{
        headerStyle: { backgroundColor: COLORS.primary },
        headerTintColor: COLORS.surface,
        headerTitleStyle: { fontWeight: '700' },
      }}
    >
      <Stack.Screen
        name="Splash"
        component={SplashScreen}
        options={{ headerShown: false, animation: 'fade' }}
      />
      <Stack.Screen
        name="Onboarding"
        component={OnboardingScreen}
        options={{ headerShown: false, animation: 'fade' }}
      />
      <Stack.Screen
        name="MainTabs"
        component={MainTabs}
        options={{ headerShown: false, animation: 'fade' }}
      />
      <Stack.Screen
        name="TopicDetail"
        component={TopicDetailScreen}
        options={({ route }) => ({ title: route.params.topic.title })}
      />
      <Stack.Screen
        name="StudentRights"
        component={StudentRightsScreen}
        options={{ title: 'Student Rights' }}
      />
      <Stack.Screen
        name="StudentRightDetail"
        component={StudentRightDetailScreen}
        options={({ route }) => ({ title: route.params.right.title })}
      />
      <Stack.Screen
        name="StudentResponsibilities"
        component={StudentResponsibilitiesScreen}
        options={{ title: 'Student Responsibilities' }}
      />
      <Stack.Screen
        name="StudentResponsibilityDetail"
        component={StudentResponsibilityDetailScreen}
        options={({ route }) => ({ title: route.params.responsibility.title })}
      />
      <Stack.Screen
        name="LegalDictionary"
        component={LegalDictionaryScreen}
        options={{ title: 'Legal Dictionary' }}
      />
      <Stack.Screen
        name="CategoryDetail"
        component={CategoryDetailScreen}
        options={({ route }) => ({ title: route.params.category.title })}
      />
      <Stack.Screen
        name="DailyChallenge"
        component={DailyChallengeScreen}
        options={{ title: 'Daily Challenge' }}
      />
      <Stack.Screen
        name="SavedItems"
        component={SavedItemsScreen}
        options={{ title: 'Saved Items' }}
      />
      <Stack.Screen
        name="GlobalSearch"
        component={GlobalSearchScreen}
        options={{ title: 'Global Search' }}
      />
      <Stack.Screen
        name="Settings"
        component={SettingsScreen}
        options={{ title: 'Settings' }}
      />
      <Stack.Screen
        name="LegalHelp"
        component={LegalHelpScreen}
        options={{ title: 'Legal Help & Guidance' }}
      />
    </Stack.Navigator>
  );
}
