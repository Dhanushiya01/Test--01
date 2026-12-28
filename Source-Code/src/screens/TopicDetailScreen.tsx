import React from 'react';
import { ScrollView, StyleSheet, Text, View } from 'react-native';
import { RouteProp, useRoute } from '@react-navigation/native';
import { Ionicons } from '@expo/vector-icons';
import { AppCard, FadeInView, IconBadge } from '../components';
import { COLORS, FONT_SIZES, RADIUS, SHADOWS, SPACING } from '../constants/theme';
import { commonStyles } from '../styles';
import { RootStackParamList } from '../types';

type TopicDetailRouteProp = RouteProp<RootStackParamList, 'TopicDetail'>;

export function TopicDetailScreen() {
  const route = useRoute<TopicDetailRouteProp>();
  const { topic } = route.params;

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

      <FadeInView delay={100}>
        <AppCard style={styles.takeawaysCard}>
          <Text style={commonStyles.sectionTitle}>Key Takeaways</Text>
          {topic.keyPoints.map((point, index) => (
            <View key={index} style={styles.pointRow}>
              <View style={styles.checkWrap}>
                <Ionicons name="checkmark" size={14} color={COLORS.secondary} />
              </View>
              <Text style={styles.pointText}>{point}</Text>
            </View>
          ))}
        </AppCard>
      </FadeInView>

      <FadeInView delay={180}>
        <View style={styles.disclaimerCard}>
          <Ionicons name="information-circle-outline" size={18} color={COLORS.secondary} />
          <Text style={styles.disclaimer}>
            This guide is provided for general legal awareness only and does not constitute formal legal advice.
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
  takeawaysCard: {
    marginBottom: SPACING.md,
  },
  pointRow: {
    flexDirection: 'row',
    alignItems: 'flex-start',
    marginBottom: SPACING.sm + 4,
    gap: SPACING.sm + 2,
  },
  checkWrap: {
    width: 24,
    height: 24,
    borderRadius: RADIUS.pill,
    backgroundColor: COLORS.skySoft,
    borderWidth: 1,
    borderColor: COLORS.skyBorder,
    alignItems: 'center',
    justifyContent: 'center',
    marginTop: 1,
  },
  pointText: {
    flex: 1,
    fontSize: FONT_SIZES.sm,
    color: COLORS.textSecondary,
    lineHeight: 21,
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
