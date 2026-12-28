import React from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { useNavigation } from '@react-navigation/native';
import { NativeStackNavigationProp } from '@react-navigation/native-stack';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { FadeInView, IconBadge, PrimaryButton } from '../components';
import { COLORS, FONT_SIZES, SPACING } from '../constants/theme';
import { commonStyles } from '../styles';
import { RootStackParamList } from '../types';

type OnboardingNavProp = NativeStackNavigationProp<RootStackParamList, 'Onboarding'>;

export function OnboardingScreen() {
  const navigation = useNavigation<OnboardingNavProp>();

  return (
    <SafeAreaView style={commonStyles.safeArea}>
      <View style={styles.container}>
        <FadeInView style={styles.content}>
          <IconBadge
            name="book-outline"
            size={36}
            containerSize={76}
            color={COLORS.primary}
            backgroundColor={COLORS.skySoft}
          />
          <Text style={styles.title}>Welcome to Learna</Text>
          <Text style={styles.subtitle}>
            Understand your fundamental rights, consumer protections, and everyday legal responsibilities in minutes.
          </Text>
        </FadeInView>

        <FadeInView delay={140} style={styles.footer}>
          <PrimaryButton
            label="Get Started"
            onPress={() => navigation.replace('MainTabs')}
          />
          <View style={styles.noteRow}>
            <Ionicons name="shield-checkmark-outline" size={14} color={COLORS.textMuted} />
            <Text style={styles.noteText}>Free, clear, and accessible legal awareness</Text>
          </View>
        </FadeInView>
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    padding: SPACING.lg,
    justifyContent: 'space-between',
  },
  content: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
  title: {
    marginTop: SPACING.lg,
    fontSize: FONT_SIZES.xxl,
    fontWeight: '800',
    color: COLORS.primary,
    textAlign: 'center',
  },
  subtitle: {
    marginTop: SPACING.sm + 4,
    fontSize: FONT_SIZES.md,
    color: COLORS.textSecondary,
    textAlign: 'center',
    lineHeight: 24,
    maxWidth: 320,
  },
  footer: {
    gap: SPACING.sm + 4,
    paddingBottom: SPACING.md,
  },
  noteRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: 6,
  },
  noteText: {
    fontSize: FONT_SIZES.xs,
    color: COLORS.textMuted,
  },
});
