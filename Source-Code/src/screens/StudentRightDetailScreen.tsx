import React from 'react';
import { ScrollView, StyleSheet, Text, View } from 'react-native';
import { RouteProp, useRoute } from '@react-navigation/native';
import { Ionicons } from '@expo/vector-icons';
import { AppCard, FadeInView, IconBadge } from '../components';
import { COLORS, FONT_SIZES, RADIUS, SHADOWS, SPACING } from '../constants/theme';
import { commonStyles } from '../styles';
import { RootStackParamList } from '../types';

type DetailRouteProp = RouteProp<RootStackParamList, 'StudentRightDetail'>;

export function StudentRightDetailScreen() {
  const route = useRoute<DetailRouteProp>();
  const { right } = route.params;

  return (
    <ScrollView
      style={commonStyles.safeArea}
      contentContainerStyle={commonStyles.screenContainer}
      showsVerticalScrollIndicator={false}
    >
      <FadeInView>
        <View style={styles.heroCard}>
          <IconBadge
            name={right.icon}
            size={26}
            containerSize={52}
            color={COLORS.skySoft}
            backgroundColor={COLORS.primaryLight}
          />
          <Text style={styles.heroTitle}>{right.title}</Text>
          <Text style={styles.heroSubtitle}>{right.subtitle}</Text>
          <View style={styles.metaRow}>
            <Ionicons name="time-outline" size={14} color={COLORS.skyBorder} />
            <Text style={styles.metaText}>{right.readTime}</Text>
          </View>
        </View>
      </FadeInView>

      <FadeInView delay={80}>
        <AppCard style={styles.sectionCard}>
          <Text style={styles.sectionTitle}>Definition</Text>
          <Text style={styles.bodyText}>{right.definition}</Text>
        </AppCard>
      </FadeInView>

      <FadeInView delay={130}>
        <AppCard style={styles.sectionCard}>
          <Text style={styles.sectionTitle}>Explanation</Text>
          <Text style={styles.bodyText}>{right.explanation}</Text>
        </AppCard>
      </FadeInView>

      <FadeInView delay={180}>
        <AppCard style={styles.sectionCard}>
          <Text style={styles.sectionTitle}>Real-World Examples</Text>
          {right.examples.map((example, index) => (
            <View key={index} style={styles.listRow}>
              <View style={styles.bulletDot} />
              <Text style={styles.listText}>{example}</Text>
            </View>
          ))}
        </AppCard>
      </FadeInView>

      <FadeInView delay={230}>
        <AppCard style={styles.guidanceCard}>
          <Text style={styles.sectionTitle}>Practical Guidance</Text>
          {right.practicalGuidance.map((step, index) => (
            <View key={index} style={styles.listRow}>
              <View style={styles.checkWrap}>
                <Ionicons name="checkmark" size={13} color={COLORS.secondary} />
              </View>
              <Text style={styles.listText}>{step}</Text>
            </View>
          ))}
        </AppCard>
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
  heroTitle: {
    marginTop: SPACING.md,
    fontSize: FONT_SIZES.xxl,
    fontWeight: '800',
    color: COLORS.surface,
    letterSpacing: -0.3,
  },
  heroSubtitle: {
    marginTop: SPACING.xs + 2,
    fontSize: FONT_SIZES.sm,
    color: COLORS.skySoft,
    lineHeight: 21,
  },
  metaRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 5,
    marginTop: SPACING.md,
  },
  metaText: {
    fontSize: FONT_SIZES.xs,
    color: COLORS.skyBorder,
    fontWeight: '600',
  },
  sectionCard: {
    marginBottom: SPACING.md,
  },
  guidanceCard: {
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
    gap: SPACING.sm + 2,
    marginBottom: SPACING.sm + 2,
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
});
