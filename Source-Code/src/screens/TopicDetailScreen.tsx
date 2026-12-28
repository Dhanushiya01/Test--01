import React from 'react';
import { Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import { RouteProp, useNavigation, useRoute } from '@react-navigation/native';
import { NativeStackNavigationProp } from '@react-navigation/native-stack';
import { Ionicons } from '@expo/vector-icons';
import { AppCard, FadeInView, IconBadge } from '../components';
import { COLORS, FONT_SIZES, RADIUS, SHADOWS, SPACING } from '../constants/theme';
import { legalTopicsService } from '../services';
import { commonStyles } from '../styles';
import { RootStackParamList } from '../types';

type TopicDetailRouteProp = RouteProp<RootStackParamList, 'TopicDetail'>;
type TopicDetailNavProp = NativeStackNavigationProp<
  RootStackParamList,
  'TopicDetail'
>;

export function TopicDetailScreen() {
  const route = useRoute<TopicDetailRouteProp>();
  const navigation = useNavigation<TopicDetailNavProp>();
  const { topic } = route.params;

  const relatedTopics = topic.relatedTopicIds
    .map((id) => legalTopicsService.getTopicById(id))
    .filter((item): item is NonNullable<typeof item> => Boolean(item));

  return (
    <ScrollView
      style={commonStyles.safeArea}
      contentContainerStyle={commonStyles.screenContainer}
      showsVerticalScrollIndicator={false}
    >
      <FadeInView>
        <View style={styles.heroCard}>
          <View style={styles.heroTopRow}>
            <IconBadge
              name={topic.icon}
              size={24}
              containerSize={48}
              color={COLORS.skySoft}
              backgroundColor={COLORS.primaryLight}
            />
            <View style={styles.categoryPill}>
              <Text style={styles.categoryText}>{topic.category}</Text>
            </View>
          </View>
          <Text style={styles.title}>{topic.title}</Text>
          <View style={styles.metaRow}>
            <Ionicons name="time-outline" size={14} color={COLORS.skyBorder} />
            <Text style={styles.meta}>{topic.readTime}</Text>
          </View>
          <Text style={styles.summary}>{topic.summary}</Text>
        </View>
      </FadeInView>

      <FadeInView delay={60}>
        <AppCard style={styles.sectionCard}>
          <Text style={styles.sectionTitle}>Topic Introduction</Text>
          <Text style={styles.bodyText}>{topic.introduction}</Text>
        </AppCard>
      </FadeInView>

      <FadeInView delay={100}>
        <AppCard style={styles.sectionCard}>
          <Text style={styles.sectionTitle}>Meaning</Text>
          <Text style={styles.bodyText}>{topic.meaning}</Text>
        </AppCard>
      </FadeInView>

      <FadeInView delay={140}>
        <AppCard style={styles.sectionCard}>
          <Text style={styles.sectionTitle}>Important Points</Text>
          {topic.keyPoints.map((point, index) => (
            <View key={index} style={styles.listRow}>
              <View style={styles.bulletDot} />
              <Text style={styles.listText}>{point}</Text>
            </View>
          ))}
        </AppCard>
      </FadeInView>

      <FadeInView delay={170}>
        <AppCard style={styles.sectionCard}>
          <Text style={styles.sectionTitle}>Student Examples</Text>
          {topic.studentExamples.map((example, index) => (
            <View key={index} style={styles.listRow}>
              <Ionicons name="school-outline" size={16} color={COLORS.secondary} />
              <Text style={styles.listText}>{example}</Text>
            </View>
          ))}
        </AppCard>
      </FadeInView>

      <FadeInView delay={200}>
        <AppCard style={styles.sectionCard}>
          <Text style={styles.sectionTitle}>Practical Situations</Text>
          {topic.practicalSituations.map((situation, index) => (
            <View key={index} style={styles.listRow}>
              <Ionicons name="briefcase-outline" size={16} color={COLORS.primary} />
              <Text style={styles.listText}>{situation}</Text>
            </View>
          ))}
        </AppCard>
      </FadeInView>

      <FadeInView delay={230}>
        <AppCard style={styles.takeawaysCard}>
          <Text style={styles.sectionTitle}>Key Takeaways</Text>
          {topic.keyTakeaways.map((takeaway, index) => (
            <View key={index} style={styles.listRow}>
              <View style={styles.checkWrap}>
                <Ionicons name="checkmark" size={13} color={COLORS.secondary} />
              </View>
              <Text style={styles.listText}>{takeaway}</Text>
            </View>
          ))}
        </AppCard>
      </FadeInView>

      {relatedTopics.length > 0 ? (
        <FadeInView delay={260}>
          <Text style={commonStyles.sectionTitle}>Related Topics</Text>
          <View style={styles.relatedWrap}>
            {relatedTopics.map((related) => (
              <Pressable
                key={related.id}
                style={({ pressed }) => [
                  styles.relatedChip,
                  pressed && styles.pressed,
                ]}
                onPress={() =>
                  navigation.push('TopicDetail', { topic: related })
                }
                accessibilityRole="button"
              >
                <Ionicons
                  name={related.icon}
                  size={15}
                  color={COLORS.primary}
                />
                <Text style={styles.relatedText}>{related.title}</Text>
              </Pressable>
            ))}
          </View>
        </FadeInView>
      ) : null}

      <FadeInView delay={290}>
        <AppCard style={styles.sourcesCard}>
          <Text style={styles.sourcesTitle}>Source References</Text>
          {topic.sources.map((source, index) => (
            <Text key={index} style={styles.sourceItem}>
              • {source}
            </Text>
          ))}
        </AppCard>
      </FadeInView>

      <FadeInView delay={310}>
        <View style={styles.disclaimerCard}>
          <Ionicons
            name="information-circle-outline"
            size={18}
            color={COLORS.secondary}
          />
          <Text style={styles.disclaimer}>
            This guide is provided for general legal awareness in India and does not constitute formal legal advice.
          </Text>
        </View>
      </FadeInView>
    </ScrollView>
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
    alignItems: 'center',
    justifyContent: 'space-between',
    marginBottom: SPACING.md,
  },
  categoryPill: {
    backgroundColor: COLORS.primaryLight,
    paddingHorizontal: SPACING.sm + 4,
    paddingVertical: SPACING.xs + 1,
    borderRadius: RADIUS.pill,
  },
  categoryText: {
    fontSize: 11,
    fontWeight: '700',
    color: COLORS.skySoft,
    textTransform: 'uppercase',
    letterSpacing: 0.6,
  },
  title: {
    fontSize: FONT_SIZES.xxl,
    fontWeight: '800',
    color: COLORS.surface,
    letterSpacing: -0.3,
  },
  metaRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 5,
    marginTop: SPACING.xs + 2,
  },
  meta: {
    fontSize: FONT_SIZES.xs,
    color: COLORS.skyBorder,
    fontWeight: '600',
  },
  summary: {
    marginTop: SPACING.md,
    fontSize: FONT_SIZES.md,
    color: COLORS.skySoft,
    lineHeight: 24,
  },
  sectionCard: {
    marginBottom: SPACING.md,
  },
  takeawaysCard: {
    backgroundColor: COLORS.skySoft,
    borderColor: COLORS.skyBorder,
    marginBottom: SPACING.md,
  },
  sectionTitle: {
    fontSize: FONT_SIZES.lg,
    fontWeight: '700',
    color: COLORS.primary,
    marginBottom: SPACING.sm,
  },
  bodyText: {
    fontSize: FONT_SIZES.sm,
    color: COLORS.textSecondary,
    lineHeight: 22,
  },
  listRow: {
    flexDirection: 'row',
    alignItems: 'flex-start',
    marginBottom: SPACING.sm + 2,
    gap: SPACING.sm + 2,
  },
  bulletDot: {
    width: 7,
    height: 7,
    borderRadius: RADIUS.pill,
    backgroundColor: COLORS.secondary,
    marginTop: 7,
  },
  checkWrap: {
    width: 22,
    height: 22,
    borderRadius: RADIUS.pill,
    backgroundColor: COLORS.surface,
    borderWidth: 1,
    borderColor: COLORS.skyBorder,
    alignItems: 'center',
    justifyContent: 'center',
    marginTop: 1,
  },
  listText: {
    flex: 1,
    fontSize: FONT_SIZES.sm,
    color: COLORS.textSecondary,
    lineHeight: 21,
  },
  relatedWrap: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: SPACING.sm,
    marginBottom: SPACING.md,
  },
  relatedChip: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    backgroundColor: COLORS.surface,
    borderWidth: 1,
    borderColor: COLORS.skyBorder,
    borderRadius: RADIUS.pill,
    paddingHorizontal: SPACING.md,
    paddingVertical: SPACING.sm,
    ...SHADOWS.sm,
  },
  relatedText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.primary,
  },
  pressed: {
    opacity: 0.85,
  },
  sourcesCard: {
    marginBottom: SPACING.md,
    backgroundColor: COLORS.surface,
  },
  sourcesTitle: {
    fontSize: FONT_SIZES.sm,
    fontWeight: '700',
    color: COLORS.primary,
    marginBottom: SPACING.xs + 2,
  },
  sourceItem: {
    fontSize: FONT_SIZES.xs,
    color: COLORS.textMuted,
    lineHeight: 19,
    marginTop: 2,
  },
  disclaimerCard: {
    flexDirection: 'row',
    alignItems: 'flex-start',
    gap: SPACING.sm,
    backgroundColor: COLORS.skySoft,
    borderRadius: RADIUS.md,
    borderWidth: 1,
    borderColor: COLORS.skyBorder,
    padding: SPACING.md,
  },
  disclaimer: {
    flex: 1,
    fontSize: FONT_SIZES.xs,
    color: COLORS.textSecondary,
    lineHeight: 18,
  },
});
