import React from 'react';
import { ScrollView, StyleSheet, Text, View } from 'react-native';
import { useNavigation } from '@react-navigation/native';
import { NativeStackNavigationProp } from '@react-navigation/native-stack';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import {
  AppCard,
  FadeInView,
  PrimaryButton,
  TopicCard,
} from '../components';
import { COLORS, FONT_SIZES, RADIUS, SHADOWS, SPACING } from '../constants/theme';
import { LEGAL_TOPICS } from '../data/legalTopics';
import { commonStyles } from '../styles';
import { RootStackParamList } from '../types';

type HomeNavProp = NativeStackNavigationProp<RootStackParamList>;

export function HomeScreen() {
  const navigation = useNavigation<HomeNavProp>();
  const featuredTopics = LEGAL_TOPICS.slice(0, 3);

  return (
    <SafeAreaView style={commonStyles.safeArea} edges={['top']}>
      <ScrollView
        contentContainerStyle={commonStyles.screenContainer}
        showsVerticalScrollIndicator={false}
      >
        <FadeInView>
          <View style={styles.heroBanner}>
            <View style={styles.heroTopRow}>
              <View style={styles.brandBadge}>
                <Ionicons name="shield-checkmark" size={18} color={COLORS.skySoft} />
                <Text style={styles.brandLabel}>LEARNA</Text>
              </View>
            </View>
            <Text style={styles.heroTitle}>Know Your Rights with Confidence</Text>
            <Text style={styles.heroSubtitle}>
              Clear, reliable legal awareness guides designed for everyday life.
            </Text>
            <View style={styles.statsRow}>
              <View style={styles.statItem}>
                <Text style={styles.statValue}>{LEGAL_TOPICS.length}</Text>
                <Text style={styles.statLabel}>Core Guides</Text>
              </View>
              <View style={styles.statDivider} />
              <View style={styles.statItem}>
                <Text style={styles.statValue}>5 min</Text>
                <Text style={styles.statLabel}>Avg. Read</Text>
              </View>
              <View style={styles.statDivider} />
              <View style={styles.statItem}>
                <Text style={styles.statValue}>Free</Text>
                <Text style={styles.statLabel}>Access</Text>
              </View>
            </View>
          </View>
        </FadeInView>

        <FadeInView delay={100}>
          <AppCard style={styles.tipCard}>
            <View style={styles.tipHeader}>
              <Ionicons name="bulb-outline" size={18} color={COLORS.secondary} />
              <Text style={styles.tipLabel}>DAILY LEGAL TIP</Text>
            </View>
            <Text style={styles.tipText}>
              Always request a written agreement or official receipt for major purchases, leases, and financial transactions.
            </Text>
            <View style={styles.tipAction}>
              <PrimaryButton
                label="Explore Fundamental Rights"
                onPress={() => navigation.navigate('TopicDetail', { topic: LEGAL_TOPICS[0] })}
              />
            </View>
          </AppCard>
        </FadeInView>

        <FadeInView delay={180}>
          <Text style={commonStyles.sectionTitle}>Featured Topics</Text>
          {featuredTopics.map((topic) => (
            <TopicCard
              key={topic.id}
              topic={topic}
              onPress={() => navigation.navigate('TopicDetail', { topic })}
            />
          ))}
        </FadeInView>
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  heroBanner: {
    backgroundColor: COLORS.primary,
    borderRadius: RADIUS.lg,
    padding: SPACING.lg,
    marginBottom: SPACING.md,
    ...SHADOWS.md,
  },
  heroTopRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: SPACING.md,
  },
  brandBadge: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    backgroundColor: COLORS.primaryLight,
    paddingHorizontal: SPACING.sm + 4,
    paddingVertical: SPACING.xs + 2,
    borderRadius: RADIUS.pill,
  },
  brandLabel: {
    color: COLORS.skySoft,
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    letterSpacing: 1.2,
  },
  heroTitle: {
    color: COLORS.surface,
    fontSize: FONT_SIZES.xxl,
    fontWeight: '800',
    lineHeight: 34,
    letterSpacing: -0.4,
  },
  heroSubtitle: {
    color: COLORS.skyBorder,
    fontSize: FONT_SIZES.sm,
    lineHeight: 21,
    marginTop: SPACING.sm,
  },
  statsRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    marginTop: SPACING.lg,
    paddingTop: SPACING.md,
    borderTopWidth: 1,
    borderTopColor: COLORS.primaryLight,
  },
  statItem: {
    flex: 1,
    alignItems: 'center',
  },
  statValue: {
    color: COLORS.surface,
    fontSize: FONT_SIZES.lg,
    fontWeight: '700',
  },
  statLabel: {
    color: COLORS.skyBorder,
    fontSize: FONT_SIZES.xs,
    marginTop: 2,
  },
  statDivider: {
    width: 1,
    height: 28,
    backgroundColor: COLORS.primaryLight,
  },
  tipCard: {
    backgroundColor: COLORS.skySoft,
    borderColor: COLORS.skyBorder,
    marginBottom: SPACING.lg,
  },
  tipHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    marginBottom: SPACING.xs + 2,
  },
  tipLabel: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.secondary,
    letterSpacing: 0.9,
  },
  tipText: {
    fontSize: FONT_SIZES.sm,
    color: COLORS.textPrimary,
    lineHeight: 22,
  },
  tipAction: {
    marginTop: SPACING.md,
  },
});
