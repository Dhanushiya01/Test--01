import React from 'react';
import { ScrollView, StyleSheet, Text, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import {
  AppCard,
  FadeInView,
  IconBadge,
  PrimaryButton,
  ProgressBar,
  ScreenHeader,
} from '../components';
import { COLORS, FONT_SIZES, RADIUS, SHADOWS, SPACING } from '../constants/theme';
import { useLearningProgress } from '../hooks';
import { commonStyles } from '../styles';

export function ProfileScreen() {
  const {
    progress,
    topicRatio,
    overallPercent,
    weeklyChart,
    achievements,
    completeNextTopic,
  } = useLearningProgress();

  const hours = Math.floor(progress.totalLearningMinutes / 60);
  const mins = progress.totalLearningMinutes % 60;
  const formattedTime = hours > 0 ? `${hours}h ${mins}m` : `${mins}m`;

  return (
    <SafeAreaView style={commonStyles.safeArea} edges={['top']}>
      <ScrollView
        contentContainerStyle={commonStyles.screenContainer}
        showsVerticalScrollIndicator={false}
      >
        <ScreenHeader
          title="Learning Progress"
          subtitle="Track your legal awareness milestones, streaks, and achievements."
        />

        {/* Overall Progress Hero Card */}
        <FadeInView>
          <View style={styles.heroCard}>
            <View style={styles.heroTopRow}>
              <View>
                <Text style={styles.heroLabel}>OVERALL PROGRESS</Text>
                <Text style={styles.heroPercent}>{overallPercent}%</Text>
              </View>
              <View style={styles.streakPill}>
                <Ionicons name="flame" size={16} color={COLORS.skySoft} />
                <Text style={styles.streakText}>{progress.dailyStreak} Days</Text>
              </View>
            </View>
            <ProgressBar
              progress={overallPercent / 100}
              height={10}
              trackColor={COLORS.primaryLight}
              fillColor={COLORS.sky}
            />
            <Text style={styles.heroNote}>
              Saved locally on your device • Keep going to unlock all badges!
            </Text>
          </View>
        </FadeInView>

        {/* Key Stats 2x2 Grid */}
        <FadeInView delay={80} style={styles.statsGrid}>
          <AppCard style={styles.statCard}>
            <IconBadge name="book-outline" size={20} containerSize={40} />
            <Text style={styles.statValue}>
              {progress.completedTopics}/{progress.totalTopics}
            </Text>
            <Text style={styles.statLabel}>Topics Completed</Text>
          </AppCard>

          <AppCard style={styles.statCard}>
            <IconBadge name="trophy-outline" size={20} containerSize={40} />
            <Text style={styles.statValue}>
              {progress.bestQuizScore}/{progress.totalQuizQuestions}
            </Text>
            <Text style={styles.statLabel}>Best Quiz Score</Text>
          </AppCard>

          <AppCard style={styles.statCard}>
            <IconBadge name="time-outline" size={20} containerSize={40} />
            <Text style={styles.statValue}>{formattedTime}</Text>
            <Text style={styles.statLabel}>Learning Time</Text>
          </AppCard>

          <AppCard style={styles.statCard}>
            <IconBadge name="flame-outline" size={20} containerSize={40} />
            <Text style={styles.statValue}>{progress.dailyStreak} days</Text>
            <Text style={styles.statLabel}>Daily Streak</Text>
          </AppCard>
        </FadeInView>

        {/* Topic Completion Progress */}
        <FadeInView delay={120}>
          <AppCard style={styles.sectionCard}>
            <View style={styles.rowBetween}>
              <Text style={styles.cardTitle}>Topic Completion</Text>
              <Text style={styles.percentText}>{Math.round(topicRatio * 100)}%</Text>
            </View>
            <View style={styles.barSpacing}>
              <ProgressBar progress={topicRatio} height={9} />
            </View>
            {progress.completedTopics < progress.totalTopics ? (
              <View style={styles.actionSpacing}>
                <PrimaryButton
                  label="Mark Next Topic Completed (+10m)"
                  onPress={completeNextTopic}
                />
              </View>
            ) : (
              <Text style={styles.completeNote}>
                All core topics completed!
              </Text>
            )}
          </AppCard>
        </FadeInView>

        {/* Weekly Activity Bar Chart */}
        <FadeInView delay={160}>
          <AppCard style={styles.sectionCard}>
            <Text style={styles.cardTitle}>Weekly Learning Activity</Text>
            <Text style={styles.chartSubtitle}>Minutes spent learning each day</Text>
            <View style={styles.chartRow}>
              {weeklyChart.map((item) => (
                <View key={item.day} style={styles.barCol}>
                  <Text style={styles.barValue}>{item.minutes}</Text>
                  <View style={styles.barTrack}>
                    <View
                      style={[
                        styles.barFill,
                        { height: `${Math.max(item.ratio * 100, 12)}%` },
                      ]}
                    />
                  </View>
                  <Text style={styles.barDay}>{item.day}</Text>
                </View>
              ))}
            </View>
          </AppCard>
        </FadeInView>

        {/* Achievements */}
        <FadeInView delay={200}>
          <Text style={commonStyles.sectionTitle}>Achievements</Text>
          {achievements.map((badge) => (
            <AppCard
              key={badge.id}
              style={[styles.badgeCard, !badge.unlocked && styles.badgeLocked]}
            >
              <IconBadge
                name={badge.icon}
                size={22}
                containerSize={46}
                color={badge.unlocked ? COLORS.secondary : COLORS.textMuted}
                backgroundColor={badge.unlocked ? COLORS.skySoft : COLORS.background}
              />
              <View style={styles.badgeTextWrap}>
                <Text style={styles.badgeTitle}>{badge.title}</Text>
                <Text style={styles.badgeDesc}>{badge.description}</Text>
              </View>
              <Ionicons
                name={badge.unlocked ? 'checkmark-circle' : 'lock-closed-outline'}
                size={20}
                color={badge.unlocked ? COLORS.success : COLORS.textMuted}
              />
            </AppCard>
          ))}
        </FadeInView>
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  heroCard: {
    backgroundColor: COLORS.primary,
    borderRadius: RADIUS.lg,
    padding: SPACING.lg,
    marginBottom: SPACING.md,
    ...SHADOWS.md,
  },
  heroTopRow: {
    flexDirection: 'row',
    alignItems: 'flex-start',
    justifyContent: 'space-between',
    marginBottom: SPACING.md,
  },
  heroLabel: {
    fontSize: 11,
    fontWeight: '700',
    color: COLORS.skyBorder,
    letterSpacing: 0.9,
  },
  heroPercent: {
    fontSize: 40,
    fontWeight: '800',
    color: COLORS.surface,
    marginTop: 2,
  },
  streakPill: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 5,
    backgroundColor: COLORS.primaryLight,
    paddingHorizontal: SPACING.sm + 4,
    paddingVertical: SPACING.xs + 2,
    borderRadius: RADIUS.pill,
  },
  streakText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.skySoft,
  },
  heroNote: {
    marginTop: SPACING.sm + 2,
    fontSize: FONT_SIZES.xs,
    color: COLORS.skyBorder,
  },
  statsGrid: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: SPACING.sm + 4,
    marginBottom: SPACING.md,
  },
  statCard: {
    width: '48%',
    alignItems: 'center',
    paddingVertical: SPACING.md,
  },
  statValue: {
    marginTop: SPACING.sm,
    fontSize: FONT_SIZES.lg,
    fontWeight: '800',
    color: COLORS.primary,
  },
  statLabel: {
    marginTop: 2,
    fontSize: FONT_SIZES.xs,
    color: COLORS.textSecondary,
    textAlign: 'center',
  },
  sectionCard: {
    marginBottom: SPACING.md,
  },
  rowBetween: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
  },
  cardTitle: {
    fontSize: FONT_SIZES.md,
    fontWeight: '700',
    color: COLORS.primary,
  },
  percentText: {
    fontSize: FONT_SIZES.sm,
    fontWeight: '800',
    color: COLORS.secondary,
  },
  barSpacing: {
    marginTop: SPACING.sm + 2,
  },
  actionSpacing: {
    marginTop: SPACING.md,
  },
  completeNote: {
    marginTop: SPACING.sm,
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.success,
  },
  chartSubtitle: {
    fontSize: FONT_SIZES.xs,
    color: COLORS.textMuted,
    marginTop: 2,
    marginBottom: SPACING.md,
  },
  chartRow: {
    flexDirection: 'row',
    alignItems: 'flex-end',
    justifyContent: 'space-between',
    height: 140,
    paddingTop: SPACING.sm,
  },
  barCol: {
    flex: 1,
    alignItems: 'center',
    height: '100%',
    justifyContent: 'flex-end',
  },
  barValue: {
    fontSize: 10,
    fontWeight: '600',
    color: COLORS.textMuted,
    marginBottom: 4,
  },
  barTrack: {
    width: 18,
    height: 92,
    borderRadius: RADIUS.pill,
    backgroundColor: COLORS.skySoft,
    justifyContent: 'flex-end',
    overflow: 'hidden',
  },
  barFill: {
    width: '100%',
    borderRadius: RADIUS.pill,
    backgroundColor: COLORS.secondary,
  },
  barDay: {
    marginTop: 6,
    fontSize: 11,
    fontWeight: '600',
    color: COLORS.textSecondary,
  },
  badgeCard: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: SPACING.md,
    marginBottom: SPACING.sm + 4,
  },
  badgeLocked: {
    opacity: 0.65,
  },
  badgeTextWrap: {
    flex: 1,
  },
  badgeTitle: {
    fontSize: FONT_SIZES.sm,
    fontWeight: '700',
    color: COLORS.primary,
  },
  badgeDesc: {
    fontSize: FONT_SIZES.xs,
    color: COLORS.textSecondary,
    marginTop: 2,
  },
});
