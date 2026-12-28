import React from 'react';
import { Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import { CompositeNavigationProp, useNavigation } from '@react-navigation/native';
import { BottomTabNavigationProp } from '@react-navigation/bottom-tabs';
import { NativeStackNavigationProp } from '@react-navigation/native-stack';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import {
  AppCard,
  CategoryBadge,
  EmptyState,
  FadeInView,
  IconBadge,
  PrimaryButton,
  ProgressBar,
  SearchBar,
  TopicCard,
} from '../components';
import { COLORS, FONT_SIZES, RADIUS, SHADOWS, SPACING } from '../constants/theme';
import { useDashboard } from '../hooks';
import { commonStyles } from '../styles';
import { LegalTopic, RootStackParamList, RootTabParamList } from '../types';

type HomeNavProp = CompositeNavigationProp<
  BottomTabNavigationProp<RootTabParamList, 'Home'>,
  NativeStackNavigationProp<RootStackParamList>
>;

export function HomeScreen() {
  const navigation = useNavigation<HomeNavProp>();
  const {
    allTopics,
    categories,
    searchQuery,
    setSearchQuery,
    selectedCategory,
    setSelectedCategory,
    popularTopics,
    recentlyViewed,
    recordTopicView,
    progressRatio,
  } = useDashboard();

  const openTopic = (topic: LegalTopic) => {
    recordTopicView(topic);
    navigation.navigate('TopicDetail', { topic });
  };

  const progressPercent = Math.round(progressRatio * 100);

  return (
    <SafeAreaView style={commonStyles.safeArea} edges={['top']}>
      <ScrollView
        contentContainerStyle={commonStyles.screenContainer}
        showsVerticalScrollIndicator={false}
      >
        {/* Welcome Header & Profile Icon */}
        <FadeInView>
          <View style={styles.headerRow}>
            <View style={styles.welcomeWrap}>
              <Text style={styles.greeting}>Welcome back,</Text>
              <Text style={styles.userName}>Learna Explorer</Text>
            </View>
            <Pressable
              style={({ pressed }) => [
                styles.profileButton,
                pressed && styles.pressed,
              ]}
              onPress={() => navigation.navigate('Profile')}
              accessibilityRole="button"
              accessibilityLabel="Open profile"
            >
              <Ionicons name="person" size={22} color={COLORS.primary} />
            </Pressable>
          </View>
        </FadeInView>

        {/* Search Bar */}
        <FadeInView delay={60} style={styles.sectionGap}>
          <SearchBar
            value={searchQuery}
            onChangeText={setSearchQuery}
            placeholder="Search rights, laws, or topics..."
          />
          <Pressable
            style={styles.globalSearchLink}
            onPress={() => navigation.navigate('GlobalSearch')}
            accessibilityRole="button"
          >
            <Ionicons name="compass-outline" size={15} color={COLORS.secondary} />
            <Text style={styles.globalSearchText}>
              Open Global Search (topics, rights, terms & resources)
            </Text>
          </Pressable>
        </FadeInView>

        {/* Daily Legal Awareness Tip */}
        <FadeInView delay={100} style={styles.sectionGap}>
          <View style={styles.tipBanner}>
            <View style={styles.tipHeader}>
              <Ionicons name="bulb-outline" size={18} color={COLORS.skySoft} />
              <Text style={styles.tipLabel}>DAILY LEGAL AWARENESS TIP</Text>
            </View>
            <Text style={styles.tipText}>
              Always request a written agreement or official receipt for major purchases, leases, and financial transactions.
            </Text>
            <Pressable
              style={({ pressed }) => [styles.tipLink, pressed && styles.pressed]}
              onPress={() => openTopic(allTopics[0])}
              accessibilityRole="button"
            >
              <Text style={styles.tipLinkText}>Read Fundamental Rights</Text>
              <Ionicons name="arrow-forward" size={16} color={COLORS.surface} />
            </Pressable>
          </View>
        </FadeInView>

        {/* Learning Progress */}
        <FadeInView delay={140} style={styles.sectionGap}>
          <AppCard>
            <View style={styles.progressHeader}>
              <Text style={styles.cardTitle}>Learning Progress</Text>
              <Text style={styles.progressBadge}>{progressPercent}%</Text>
            </View>
            <Text style={styles.progressSubtitle}>
              {recentlyViewed.length} of {allTopics.length} core legal guides explored
            </Text>
            <View style={styles.progressBarWrap}>
              <ProgressBar progress={progressRatio} height={9} />
            </View>
          </AppCard>
        </FadeInView>

        {/* Quiz Shortcut */}
        <FadeInView delay={170} style={styles.sectionGap}>
          <AppCard style={styles.quizCard}>
            <View style={styles.quizRow}>
              <IconBadge
                name="school-outline"
                size={24}
                containerSize={48}
                color={COLORS.secondary}
                backgroundColor={COLORS.surface}
              />
              <View style={styles.quizTextWrap}>
                <Text style={styles.quizTitle}>Test Your Legal Knowledge</Text>
                <Text style={styles.quizSubtitle}>
                  Quick scenario-based quizzes to reinforce your rights.
                </Text>
              </View>
            </View>
            <View style={styles.quizButtonWrap}>
              <PrimaryButton
                label="Start Quiz"
                onPress={() => navigation.navigate('Quiz')}
              />
            </View>
          </AppCard>
        </FadeInView>

        {/* Student Rights Module Shortcut */}
        <FadeInView delay={185} style={styles.sectionGap}>
          <AppCard>
            <View style={styles.quizRow}>
              <IconBadge
                name="shield-checkmark-outline"
                size={24}
                containerSize={48}
                color={COLORS.primary}
                backgroundColor={COLORS.skySoft}
              />
              <View style={styles.quizTextWrap}>
                <Text style={styles.quizTitle}>Student Rights Module</Text>
                <Text style={styles.quizSubtitle}>
                  Education, equality, privacy, expression, and campus safety guides.
                </Text>
              </View>
            </View>
            <View style={styles.quizButtonWrap}>
              <PrimaryButton
                label="Explore Student Rights"
                onPress={() => navigation.navigate('StudentRights')}
              />
            </View>
          </AppCard>
        </FadeInView>

        {/* Student Responsibilities Module Shortcut */}
        <FadeInView delay={195} style={styles.sectionGap}>
          <AppCard>
            <View style={styles.quizRow}>
              <IconBadge
                name="checkmark-done-circle-outline"
                size={24}
                containerSize={48}
                color={COLORS.secondary}
                backgroundColor={COLORS.skySoft}
              />
              <View style={styles.quizTextWrap}>
                <Text style={styles.quizTitle}>Student Responsibilities</Text>
                <Text style={styles.quizSubtitle}>
                  Discipline, attendance, integrity, safety, and digital conduct.
                </Text>
              </View>
            </View>
            <View style={styles.quizButtonWrap}>
              <PrimaryButton
                label="View Responsibilities"
                onPress={() => navigation.navigate('StudentResponsibilities')}
              />
            </View>
          </AppCard>
        </FadeInView>

        {/* Legal Dictionary Module Shortcut */}
        <FadeInView delay={200} style={styles.sectionGap}>
          <AppCard>
            <View style={styles.quizRow}>
              <IconBadge
                name="book-outline"
                size={24}
                containerSize={48}
                color={COLORS.primary}
                backgroundColor={COLORS.skySoft}
              />
              <View style={styles.quizTextWrap}>
                <Text style={styles.quizTitle}>Legal Dictionary</Text>
                <Text style={styles.quizSubtitle}>
                  Simple definitions and examples of key legal terms in India.
                </Text>
              </View>
            </View>
            <View style={styles.quizButtonWrap}>
              <PrimaryButton
                label="Open Dictionary"
                onPress={() => navigation.navigate('LegalDictionary')}
              />
            </View>
          </AppCard>
        </FadeInView>

        {/* Daily Legal Awareness Challenge Shortcut */}
        <FadeInView delay={210} style={styles.sectionGap}>
          <AppCard style={styles.quizCard}>
            <View style={styles.quizRow}>
              <IconBadge
                name="flame-outline"
                size={24}
                containerSize={48}
                color={COLORS.secondary}
                backgroundColor={COLORS.surface}
              />
              <View style={styles.quizTextWrap}>
                <Text style={styles.quizTitle}>Daily Legal Challenge</Text>
                <Text style={styles.quizSubtitle}>
                  Answer today’s question, learn a legal fact, and build your streak.
                </Text>
              </View>
            </View>
            <View style={styles.quizButtonWrap}>
              <PrimaryButton
                label="Start Today's Challenge"
                onPress={() => navigation.navigate('DailyChallenge')}
              />
            </View>
          </AppCard>
        </FadeInView>

        {/* Saved Items Shortcut */}
        <FadeInView delay={220} style={styles.sectionGap}>
          <AppCard>
            <View style={styles.quizRow}>
              <IconBadge
                name="bookmark-outline"
                size={24}
                containerSize={48}
                color={COLORS.primary}
                backgroundColor={COLORS.skySoft}
              />
              <View style={styles.quizTextWrap}>
                <Text style={styles.quizTitle}>Saved Bookmarks</Text>
                <Text style={styles.quizSubtitle}>
                  Revisit your saved topics, definitions, and study materials.
                </Text>
              </View>
            </View>
            <View style={styles.quizButtonWrap}>
              <PrimaryButton
                label="View Saved Items"
                onPress={() => navigation.navigate('SavedItems')}
              />
            </View>
          </AppCard>
        </FadeInView>

        {/* Legal Help & Guidance Shortcut */}
        <FadeInView delay={230} style={styles.sectionGap}>
          <AppCard style={styles.quizCard}>
            <View style={styles.quizRow}>
              <IconBadge
                name="call-outline"
                size={24}
                containerSize={48}
                color={COLORS.secondary}
                backgroundColor={COLORS.surface}
              />
              <View style={styles.quizTextWrap}>
                <Text style={styles.quizTitle}>Legal Help & Guidance</Text>
                <Text style={styles.quizSubtitle}>
                  Official Indian helplines for ragging, cybercrime, harassment & legal aid.
                </Text>
              </View>
            </View>
            <View style={styles.quizButtonWrap}>
              <PrimaryButton
                label="Get Help & Resources"
                onPress={() => navigation.navigate('LegalHelp')}
              />
            </View>
          </AppCard>
        </FadeInView>

        {/* Categories */}
        <FadeInView delay={200} style={styles.sectionGap}>
          <View style={styles.sectionHeaderRow}>
            <Text style={commonStyles.sectionTitle}>Categories</Text>
            <Pressable
              onPress={() => navigation.navigate('Topics')}
              accessibilityRole="button"
            >
              <Text style={styles.seeAllText}>See All</Text>
            </Pressable>
          </View>
          <ScrollView
            horizontal
            showsHorizontalScrollIndicator={false}
            contentContainerStyle={styles.categoriesRow}
          >
            {categories.map((category) => (
              <CategoryBadge
                key={category}
                label={category}
                active={selectedCategory === category}
                onPress={() => setSelectedCategory(category)}
              />
            ))}
          </ScrollView>
        </FadeInView>

        {/* Popular Topics */}
        <FadeInView delay={230} style={styles.sectionGap}>
          <View style={styles.sectionHeaderRow}>
            <Text style={commonStyles.sectionTitle}>Popular Topics</Text>
            <Pressable
              onPress={() => navigation.navigate('Topics')}
              accessibilityRole="button"
            >
              <Text style={styles.seeAllText}>Browse All</Text>
            </Pressable>
          </View>
          {popularTopics.length > 0 ? (
            popularTopics.slice(0, 3).map((topic) => (
              <TopicCard
                key={topic.id}
                topic={topic}
                onPress={() => openTopic(topic)}
              />
            ))
          ) : (
            <EmptyState
              title="No matching topics"
              message="Try clearing your search or choosing another category."
            />
          )}
        </FadeInView>

        {/* Recently Viewed Topics */}
        <FadeInView delay={260}>
          <Text style={commonStyles.sectionTitle}>Recently Viewed</Text>
          {recentlyViewed.map((topic) => (
            <TopicCard
              key={`recent-${topic.id}`}
              topic={topic}
              onPress={() => openTopic(topic)}
            />
          ))}
        </FadeInView>
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  headerRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    marginBottom: SPACING.md,
  },
  welcomeWrap: {
    flex: 1,
  },
  greeting: {
    fontSize: FONT_SIZES.sm,
    color: COLORS.textSecondary,
    fontWeight: '500',
  },
  userName: {
    fontSize: FONT_SIZES.xxl,
    fontWeight: '800',
    color: COLORS.primary,
    letterSpacing: -0.3,
  },
  profileButton: {
    width: 44,
    height: 44,
    borderRadius: RADIUS.pill,
    backgroundColor: COLORS.surface,
    borderWidth: 1,
    borderColor: COLORS.skyBorder,
    alignItems: 'center',
    justifyContent: 'center',
    ...SHADOWS.sm,
  },
  pressed: {
    opacity: 0.8,
  },
  sectionGap: {
    marginBottom: SPACING.md + 4,
  },
  globalSearchLink: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    marginTop: SPACING.sm,
    paddingHorizontal: SPACING.xs,
  },
  globalSearchText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.secondary,
  },
  tipBanner: {
    backgroundColor: COLORS.primary,
    borderRadius: RADIUS.lg,
    padding: SPACING.lg,
    ...SHADOWS.md,
  },
  tipHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    marginBottom: SPACING.xs + 2,
  },
  tipLabel: {
    fontSize: 11,
    fontWeight: '700',
    color: COLORS.skyBorder,
    letterSpacing: 0.9,
  },
  tipText: {
    fontSize: FONT_SIZES.md,
    color: COLORS.surface,
    lineHeight: 23,
  },
  tipLink: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    marginTop: SPACING.md,
    alignSelf: 'flex-start',
    backgroundColor: COLORS.primaryLight,
    paddingHorizontal: SPACING.md,
    paddingVertical: SPACING.xs + 4,
    borderRadius: RADIUS.pill,
  },
  tipLinkText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.surface,
  },
  progressHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
  },
  cardTitle: {
    fontSize: FONT_SIZES.md,
    fontWeight: '700',
    color: COLORS.primary,
  },
  progressBadge: {
    fontSize: FONT_SIZES.sm,
    fontWeight: '800',
    color: COLORS.secondary,
  },
  progressSubtitle: {
    fontSize: FONT_SIZES.xs,
    color: COLORS.textSecondary,
    marginTop: SPACING.xs,
  },
  progressBarWrap: {
    marginTop: SPACING.sm + 2,
  },
  quizCard: {
    backgroundColor: COLORS.skySoft,
    borderColor: COLORS.skyBorder,
  },
  quizRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: SPACING.md,
  },
  quizTextWrap: {
    flex: 1,
  },
  quizTitle: {
    fontSize: FONT_SIZES.md,
    fontWeight: '700',
    color: COLORS.primary,
  },
  quizSubtitle: {
    fontSize: FONT_SIZES.xs,
    color: COLORS.textSecondary,
    marginTop: 2,
    lineHeight: 18,
  },
  quizButtonWrap: {
    marginTop: SPACING.md,
  },
  sectionHeaderRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
  },
  seeAllText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.secondary,
    marginBottom: SPACING.sm + 4,
  },
  categoriesRow: {
    gap: SPACING.sm,
    paddingBottom: 2,
  },
});
