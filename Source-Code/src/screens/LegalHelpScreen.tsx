import React from 'react';
import { Linking, Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { AppCard, FadeInView, IconBadge, ScreenHeader } from '../components';
import { COLORS, FONT_SIZES, RADIUS, SHADOWS, SPACING } from '../constants/theme';
import { LEGAL_HELP_RESOURCES } from '../data/legalHelpResources';
import { commonStyles } from '../styles';

export function LegalHelpScreen() {
  const openPhone = (number: string) => {
    void Linking.openURL(`tel:${number}`);
  };

  const openWebsite = (url: string) => {
    void Linking.openURL(url);
  };

  return (
    <ScrollView
      style={commonStyles.safeArea}
      contentContainerStyle={commonStyles.screenContainer}
      showsVerticalScrollIndicator={false}
    >
      <FadeInView>
        <ScreenHeader
          title="Legal Help & Guidance"
          subtitle="Verified official Indian government helplines and campus support channels."
        />
      </FadeInView>

      {/* Prominent Educational Disclaimer */}
      <FadeInView delay={60}>
        <View style={styles.disclaimerCard}>
          <Ionicons
            name="information-circle"
            size={22}
            color={COLORS.skySoft}
          />
          <View style={styles.disclaimerTextWrap}>
            <Text style={styles.disclaimerTitle}>Educational Disclaimer</Text>
            <Text style={styles.disclaimerBody}>
              Learna provides general legal awareness and educational information only. It is not a substitute for professional legal advice. For legal representation or urgent matters, please contact a qualified lawyer or an official authority below.
            </Text>
          </View>
        </View>
      </FadeInView>

      {/* Campus First Steps */}
      <FadeInView delay={100}>
        <AppCard style={styles.campusCard}>
          <Text style={styles.campusTitle}>Where to Start on Campus</Text>
          <Text style={styles.campusText}>
            • For discrimination or academic fairness: Student Grievance Redressal Committee (SGRC).
          </Text>
          <Text style={styles.campusText}>
            • For ragging: Campus Anti-Ragging Committee & 24x7 helpline (1800-180-5522).
          </Text>
          <Text style={styles.campusText}>
            • For workplace/campus harassment: Internal Complaints Committee (ICC).
          </Text>
          <Text style={styles.campusText}>
            • Always document dates, screenshots, emails, and receipts as factual records.
          </Text>
        </AppCard>
      </FadeInView>

      <Text style={commonStyles.sectionTitle}>Official Resources (India)</Text>

      {LEGAL_HELP_RESOURCES.map((resource, index) => (
        <FadeInView key={resource.id} delay={Math.min(120 + index * 40, 320)}>
          <AppCard style={styles.resourceCard}>
            <View style={styles.resourceHeader}>
              <IconBadge name={resource.icon} size={22} containerSize={46} />
              <View style={styles.resourceTitleWrap}>
                <Text style={styles.issueLabel}>{resource.issue}</Text>
                <Text style={styles.resourceTitle}>{resource.title}</Text>
              </View>
            </View>

            <Text style={styles.description}>{resource.description}</Text>

            <View style={styles.guidanceBox}>
              <Text style={styles.guidanceText}>
                <Text style={styles.guidanceLabel}>Guidance: </Text>
                {resource.guidance}
              </Text>
            </View>

            <View style={styles.actionsRow}>
              {resource.helpline ? (
                <Pressable
                  style={styles.callButton}
                  onPress={() => openPhone(resource.helpline!)}
                  accessibilityRole="button"
                >
                  <Ionicons name="call-outline" size={16} color={COLORS.surface} />
                  <Text style={styles.callText}>{resource.helpline}</Text>
                </Pressable>
              ) : null}

              {resource.website ? (
                <Pressable
                  style={styles.webButton}
                  onPress={() => openWebsite(resource.website!)}
                  accessibilityRole="button"
                >
                  <Ionicons name="globe-outline" size={16} color={COLORS.primary} />
                  <Text style={styles.webText}>Official Portal</Text>
                </Pressable>
              ) : null}
            </View>
          </AppCard>
        </FadeInView>
      ))}
    </ScrollView>
  );
}

const styles = StyleSheet.create({
  disclaimerCard: {
    flexDirection: 'row',
    alignItems: 'flex-start',
    gap: SPACING.sm + 2,
    backgroundColor: COLORS.primary,
    borderRadius: RADIUS.lg,
    padding: SPACING.md + 2,
    marginBottom: SPACING.md,
    ...SHADOWS.md,
  },
  disclaimerTextWrap: {
    flex: 1,
  },
  disclaimerTitle: {
    fontSize: FONT_SIZES.sm,
    fontWeight: '800',
    color: COLORS.surface,
    marginBottom: 4,
  },
  disclaimerBody: {
    fontSize: FONT_SIZES.xs,
    color: COLORS.skySoft,
    lineHeight: 19,
  },
  campusCard: {
    backgroundColor: COLORS.skySoft,
    borderColor: COLORS.skyBorder,
    marginBottom: SPACING.lg,
  },
  campusTitle: {
    fontSize: FONT_SIZES.md,
    fontWeight: '700',
    color: COLORS.primary,
    marginBottom: SPACING.xs + 2,
  },
  campusText: {
    fontSize: FONT_SIZES.xs,
    color: COLORS.textPrimary,
    lineHeight: 20,
    marginTop: 2,
  },
  resourceCard: {
    marginBottom: SPACING.sm + 4,
  },
  resourceHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: SPACING.md,
    marginBottom: SPACING.sm,
  },
  resourceTitleWrap: {
    flex: 1,
  },
  issueLabel: {
    fontSize: 10,
    fontWeight: '700',
    color: COLORS.secondary,
    textTransform: 'uppercase',
    letterSpacing: 0.6,
  },
  resourceTitle: {
    fontSize: FONT_SIZES.md,
    fontWeight: '700',
    color: COLORS.primary,
    marginTop: 2,
  },
  description: {
    fontSize: FONT_SIZES.sm,
    color: COLORS.textSecondary,
    lineHeight: 20,
  },
  guidanceBox: {
    marginTop: SPACING.sm + 2,
    backgroundColor: COLORS.skySoft,
    borderRadius: RADIUS.sm,
    padding: SPACING.sm + 2,
  },
  guidanceLabel: {
    fontWeight: '700',
    color: COLORS.primary,
  },
  guidanceText: {
    fontSize: FONT_SIZES.xs,
    color: COLORS.textPrimary,
    lineHeight: 18,
  },
  actionsRow: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: SPACING.sm,
    marginTop: SPACING.md,
  },
  callButton: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    backgroundColor: COLORS.primary,
    borderRadius: RADIUS.sm,
    paddingHorizontal: SPACING.md,
    paddingVertical: SPACING.sm,
  },
  callText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.surface,
  },
  webButton: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    backgroundColor: COLORS.surface,
    borderWidth: 1,
    borderColor: COLORS.skyBorder,
    borderRadius: RADIUS.sm,
    paddingHorizontal: SPACING.md,
    paddingVertical: SPACING.sm,
  },
  webText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.primary,
  },
});
