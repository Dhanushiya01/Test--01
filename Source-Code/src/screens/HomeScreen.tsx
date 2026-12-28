import React from 'react';
import { ScrollView, StyleSheet, Text, View } from 'react-native';
import { useNavigation } from '@react-navigation/native';
import { NativeStackNavigationProp } from '@react-navigation/native-stack';
import { SafeAreaView } from 'react-native-safe-area-context';
import { PrimaryButton, ScreenHeader, TopicCard } from '../components';
import { COLORS, FONT_SIZES, RADIUS, SPACING } from '../constants/theme';
import { LEGAL_TOPICS } from '../data/legalTopics';
import { RootStackParamList } from '../types';

type HomeNavProp = NativeStackNavigationProp<RootStackParamList>;

export function HomeScreen() {
  const navigation = useNavigation<HomeNavProp>();
  const featuredTopics = LEGAL_TOPICS.slice(0, 3);

  return (
    <SafeAreaView style={styles.safeArea} edges={['top']}>
      <ScrollView contentContainerStyle={styles.container}>
        <ScreenHeader
          title="Learna"
          subtitle="Legal awareness made simple, clear, and accessible."
        />

        <View style={styles.tipCard}>
          <Text style={styles.tipLabel}>DAILY LEGAL TIP</Text>
          <Text style={styles.tipText}>
            Always ask for a written agreement or official receipt for major purchases, leases, and financial transactions.
          </Text>
          <View style={styles.tipAction}>
            <PrimaryButton
              label="Explore Fundamental Rights"
              onPress={() => navigation.navigate('TopicDetail', { topic: LEGAL_TOPICS[0] })}
            />
          </View>
        </View>

        <Text style={styles.sectionTitle}>Featured Topics</Text>
        {featuredTopics.map((topic) => (
          <TopicCard
            key={topic.id}
            topic={topic}
            onPress={() => navigation.navigate('TopicDetail', { topic })}
          />
        ))}
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  safeArea: {
    flex: 1,
    backgroundColor: COLORS.background,
  },
  container: {
    padding: SPACING.md,
    paddingBottom: SPACING.xl,
  },
  tipCard: {
    backgroundColor: COLORS.surface,
    borderRadius: RADIUS.lg,
    padding: SPACING.lg,
    marginBottom: SPACING.lg,
    borderLeftWidth: 4,
    borderLeftColor: COLORS.accent,
    borderWidth: 1,
    borderColor: COLORS.border,
  },
  tipLabel: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.accent,
    letterSpacing: 1,
    marginBottom: SPACING.xs,
  },
  tipText: {
    fontSize: FONT_SIZES.md,
    color: COLORS.textPrimary,
    lineHeight: 23,
  },
  tipAction: {
    marginTop: SPACING.md,
  },
  sectionTitle: {
    fontSize: FONT_SIZES.lg,
    fontWeight: '700',
    color: COLORS.primary,
    marginBottom: SPACING.sm + 4,
  },
});
