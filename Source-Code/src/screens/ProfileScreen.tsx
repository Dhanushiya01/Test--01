import React from 'react';
import { Pressable, ScrollView, StyleSheet, Text, TextInput, View } from 'react-native';
import { useNavigation } from '@react-navigation/native';
import { NativeStackNavigationProp } from '@react-navigation/native-stack';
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
import { useBookmarks, useLearningProgress, useUserProfile } from '../hooks';
import { legalTopicsService } from '../services';
import { AVATAR_OPTIONS } from '../services/userProfileStorage';
import { commonStyles } from '../styles';
import { RootStackParamList } from '../types';

type ProfileNavProp = NativeStackNavigationProp<RootStackParamList>;

export function ProfileScreen() {
  const navigation = useNavigation<ProfileNavProp>();
  const {
    profile,
    nameInput,
    setNameInput,
    emailInput,
    setEmailInput,
    avatarId,
    setAvatarId,
    isEditing,
    errors,
    savedMessage,
    startEditing,
    cancelEditing,
    saveProfile,
  } = useUserProfile();

  const {
    progress,
    topicRatio,
    overallPercent,
    weeklyChart,
    achievements,
    completeNextTopic,
  } = useLearningProgress();

  const { bookmarks } = useBookmarks();
  const learningHistory = legalTopicsService.getAllTopics().slice(0, 3);

  const selectedAvatar =
    AVATAR_OPTIONS.find((item) => item.id === (isEditing ? avatarId : profile.avatarId)) ??
    AVATAR_OPTIONS[0];

  const hours = Math.floor(progress.totalLearningMinutes / 60);
  const mins = progress.totalLearningMinutes % 60;
  const formattedTime = hours > 0 ? `${hours}h ${mins}m` : `${mins}m`;

  return (
    <SafeAreaView style={commonStyles.safeArea} edges={['top']}>
      <ScrollView
        contentContainerStyle={commonStyles.screenContainer}
        showsVerticalScrollIndicator={false}
      >
        <View style={styles.rowBetween}>
          <ScreenHeader
            title="Profile"
            subtitle="Manage your account, track statistics, and review your learning journey."
          />
          <Pressable
            style={styles.settingsButton}
            onPress={() => navigation.navigate('Settings')}
            accessibilityRole="button"
            accessibilityLabel="Open settings"
          >
            <Ionicons name="settings-outline" size={22} color={COLORS.primary} />
          </Pressable>
        </View>

        {/* Editable User Profile Card */}
        <FadeInView>
          <AppCard style={styles.profileCard}>
            <View style={styles.profileHeader}>
              <IconBadge
                name={selectedAvatar.icon}
                size={30}
                containerSize={64}
                color={COLORS.skySoft}
                backgroundColor={COLORS.primary}
              />
              <View style={styles.profileInfo}>
                <Text style={styles.profileName}>{profile.name}</Text>
                <Text style={styles.profileEmail}>{profile.email}</Text>
              </View>
              {!isEditing ? (
                <Pressable
                  style={styles.editButton}
                  onPress={startEditing}
                  accessibilityRole="button"
                >
                  <Ionicons name="create-outline" size={16} color={COLORS.primary} />
                  <Text style={styles.editText}>Edit</Text>
                </Pressable>
              ) : null}
            </View>

            {savedMessage && !isEditing ? (
              <Text style={styles.savedNote}>{savedMessage}</Text>
            ) : null}

            {isEditing ? (
              <View style={styles.formWrap}>
                <Text style={styles.fieldLabel}>Choose Profile Avatar</Text>
                <View style={styles.avatarRow}>
                  {AVATAR_OPTIONS.map((option) => {
                    const active = avatarId === option.id;
                    return (
                      <Pressable
                        key={option.id}
                        style={[
                          styles.avatarOption,
                          active && styles.avatarOptionActive,
                        ]}
                        onPress={() => setAvatarId(option.id)}
                        accessibilityRole="button"
                      >
                        <Ionicons
                          name={option.icon}
                          size={20}
                          color={active ? COLORS.surface : COLORS.primary}
                        />
                      </Pressable>
                    );
                  })}
                </View>

                <Text style={styles.fieldLabel}>Full Name</Text>
                <TextInput
                  style={[styles.input, errors.name && styles.inputError]}
                  value={nameInput}
                  onChangeText={setNameInput}
                  placeholder="Enter your name"
                  placeholderTextColor={COLORS.textMuted}
                />
                {errors.name ? (
                  <Text style={styles.errorText}>{errors.name}</Text>
                ) : null}

                <Text style={styles.fieldLabel}>Email Address</Text>
                <TextInput
                  style={[styles.input, errors.email && styles.inputError]}
                  value={emailInput}
                  onChangeText={setEmailInput}
                  placeholder="you@example.com"
                  placeholderTextColor={COLORS.textMuted}
                  keyboardType="email-address"
                  autoCapitalize="none"
                />
                {errors.email ? (
                  <Text style={styles.errorText}>{errors.email}</Text>
                ) : null}

                <View style={styles.formActions}>
                  <Pressable
                    style={styles.cancelButton}
                    onPress={cancelEditing}
                    accessibilityRole="button"
                  >
                    <Text style={styles.cancelText}>Cancel</Text>
                  </Pressable>
                  <View style={styles.saveWrap}>
                    <PrimaryButton label="Save Profile" onPress={saveProfile} />
                  </View>
                </View>
              </View>
            ) : null}
          </AppCard>
        </FadeInView>

        {/* Overall Progress Hero Card */}
        <FadeInView delay={60}>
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
          </View>
        </FadeInView>

        {/* Key Stats 2x2 Grid */}
        <FadeInView delay={100} style={styles.statsGrid}>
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

        {/* Topic Completion */}
        <FadeInView delay={130}>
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
              <Text style={styles.completeNote}>All core topics completed!</Text>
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

        {/* Bookmarked Topics */}
        <FadeInView delay={190}>
          <View style={styles.rowBetween}>
            <Text style={commonStyles.sectionTitle}>Bookmarked Topics</Text>
            <Pressable onPress={() => navigation.navigate('SavedItems')}>
              <Text style={styles.linkText}>Manage ({bookmarks.length})</Text>
            </Pressable>
          </View>
          {bookmarks.slice(0, 2).map((item) => (
            <AppCard key={item.id} style={styles.listCard}>
              <IconBadge name="bookmark-outline" size={19} containerSize={40} />
              <View style={styles.badgeTextWrap}>
                <Text style={styles.badgeTitle}>{item.title}</Text>
                <Text style={styles.badgeDesc} numberOfLines={1}>
                  {item.subtitle}
                </Text>
              </View>
            </AppCard>
          ))}
        </FadeInView>

        {/* Learning History */}
        <FadeInView delay={220}>
          <Text style={commonStyles.sectionTitle}>Learning History</Text>
          {learningHistory.map((topic) => (
            <Pressable
              key={topic.id}
              onPress={() => navigation.navigate('TopicDetail', { topic })}
            >
              <AppCard style={styles.listCard}>
                <IconBadge name={topic.icon} size={19} containerSize={40} />
                <View style={styles.badgeTextWrap}>
                  <Text style={styles.badgeTitle}>{topic.title}</Text>
                  <Text style={styles.badgeDesc}>{topic.category} • {topic.readTime}</Text>
                </View>
                <Ionicons name="chevron-forward" size={18} color={COLORS.primary} />
              </AppCard>
            </Pressable>
          ))}
        </FadeInView>

        {/* Achievements */}
        <FadeInView delay={250}>
          <Text style={commonStyles.sectionTitle}>Achievements</Text>
          {achievements.map((badge) => (
            <AppCard
              key={badge.id}
              style={[styles.listCard, !badge.unlocked && styles.badgeLocked]}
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
  profileCard: {
    marginBottom: SPACING.md,
  },
  profileHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: SPACING.md,
  },
  profileInfo: {
    flex: 1,
  },
  profileName: {
    fontSize: FONT_SIZES.lg,
    fontWeight: '800',
    color: COLORS.primary,
  },
  profileEmail: {
    fontSize: FONT_SIZES.xs,
    color: COLORS.textSecondary,
    marginTop: 2,
  },
  editButton: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
    backgroundColor: COLORS.skySoft,
    borderWidth: 1,
    borderColor: COLORS.skyBorder,
    borderRadius: RADIUS.pill,
    paddingHorizontal: SPACING.sm + 4,
    paddingVertical: 6,
  },
  editText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.primary,
  },
  settingsButton: {
    width: 42,
    height: 42,
    borderRadius: RADIUS.pill,
    backgroundColor: COLORS.surface,
    borderWidth: 1,
    borderColor: COLORS.skyBorder,
    alignItems: 'center',
    justifyContent: 'center',
    marginBottom: SPACING.md,
    ...SHADOWS.sm,
  },
  savedNote: {
    marginTop: SPACING.sm,
    fontSize: FONT_SIZES.xs,
    fontWeight: '600',
    color: COLORS.success,
  },
  formWrap: {
    marginTop: SPACING.md,
    paddingTop: SPACING.md,
    borderTopWidth: 1,
    borderTopColor: COLORS.border,
  },
  fieldLabel: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.primary,
    marginBottom: 6,
    marginTop: SPACING.sm,
  },
  avatarRow: {
    flexDirection: 'row',
    gap: SPACING.sm,
    marginBottom: SPACING.xs,
  },
  avatarOption: {
    width: 44,
    height: 44,
    borderRadius: RADIUS.sm,
    backgroundColor: COLORS.skySoft,
    borderWidth: 1,
    borderColor: COLORS.skyBorder,
    alignItems: 'center',
    justifyContent: 'center',
  },
  avatarOptionActive: {
    backgroundColor: COLORS.primary,
    borderColor: COLORS.primary,
  },
  input: {
    backgroundColor: COLORS.background,
    borderWidth: 1,
    borderColor: COLORS.border,
    borderRadius: RADIUS.sm,
    paddingHorizontal: SPACING.md,
    paddingVertical: SPACING.sm + 2,
    fontSize: FONT_SIZES.sm,
    color: COLORS.textPrimary,
  },
  inputError: {
    borderColor: COLORS.danger,
  },
  errorText: {
    marginTop: 4,
    fontSize: FONT_SIZES.xs,
    color: COLORS.danger,
  },
  formActions: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: SPACING.sm,
    marginTop: SPACING.md,
  },
  cancelButton: {
    paddingHorizontal: SPACING.md,
    paddingVertical: SPACING.md - 2,
    borderRadius: RADIUS.md,
    borderWidth: 1,
    borderColor: COLORS.border,
    backgroundColor: COLORS.surface,
  },
  cancelText: {
    fontSize: FONT_SIZES.sm,
    fontWeight: '600',
    color: COLORS.textSecondary,
  },
  saveWrap: {
    flex: 1,
  },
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
  linkText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.secondary,
    marginBottom: SPACING.sm + 4,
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
  listCard: {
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
