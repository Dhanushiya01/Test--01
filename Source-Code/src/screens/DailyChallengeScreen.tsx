import React from 'react';
import { Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { AppCard, FadeInView, PrimaryButton } from '../components';
import { COLORS, FONT_SIZES, RADIUS, SHADOWS, SPACING } from '../constants/theme';
import { useDailyChallenge } from '../hooks';
import { commonStyles } from '../styles';

const OPTION_LETTERS = ['A', 'B', 'C', 'D'] as const;

export function DailyChallengeScreen() {
  const {
    challenge,
    selectedOption,
    setSelectedOption,
    isSubmitted,
    isCorrect,
    streak,
    submitAnswer,
  } = useDailyChallenge();

  return (
    <ScrollView
      style={commonStyles.safeArea}
      contentContainerStyle={commonStyles.screenContainer}
      showsVerticalScrollIndicator={false}
    >
      <FadeInView>
        <View style={styles.heroCard}>
          <View style={styles.heroTopRow}>
            <View style={styles.streakBadge}>
              <Ionicons name="flame" size={16} color={COLORS.skySoft} />
              <Text style={styles.streakText}>{streak} Day Streak</Text>
            </View>
            <View
              style={[
                styles.statusBadge,
                isSubmitted ? styles.statusDone : styles.statusPending,
              ]}
            >
              <Ionicons
                name={isSubmitted ? 'checkmark-circle' : 'time-outline'}
                size={14}
                color={isSubmitted ? COLORS.surface : COLORS.skySoft}
              />
              <Text style={styles.statusText}>
                {isSubmitted ? 'Completed' : 'Pending'}
              </Text>
            </View>
          </View>
          <Text style={styles.heroTitle}>{challenge.title}</Text>
          <Text style={styles.heroCategory}>{challenge.category}</Text>
        </View>
      </FadeInView>

      <FadeInView delay={80}>
        <AppCard style={styles.questionCard}>
          <Text style={styles.questionLabel}>TODAY&apos;S QUESTION</Text>
          <Text style={styles.questionText}>{challenge.question}</Text>

          <View style={styles.optionsList}>
            {challenge.options.map((option, index) => {
              const isSelected = selectedOption === index;
              const isRight = index === challenge.correctIndex;

              let buttonStyle = styles.optionButton;
              if (isSubmitted) {
                if (isRight) {
                  buttonStyle = { ...styles.optionButton, ...styles.optionCorrect };
                } else if (isSelected && !isRight) {
                  buttonStyle = { ...styles.optionButton, ...styles.optionWrong };
                }
              } else if (isSelected) {
                buttonStyle = { ...styles.optionButton, ...styles.optionSelected };
              }

              return (
                <Pressable
                  key={index}
                  style={buttonStyle}
                  disabled={isSubmitted}
                  onPress={() => setSelectedOption(index)}
                  accessibilityRole="button"
                  accessibilityState={{ selected: isSelected }}
                >
                  <View style={styles.letterWrap}>
                    <Text style={styles.letterText}>
                      {OPTION_LETTERS[index]}
                    </Text>
                  </View>
                  <Text style={styles.optionText}>{option}</Text>
                </Pressable>
              );
            })}
          </View>

          {!isSubmitted ? (
            <View style={styles.submitWrap}>
              <PrimaryButton
                label="Submit Answer"
                onPress={submitAnswer}
              />
            </View>
          ) : null}
        </AppCard>
      </FadeInView>

      {isSubmitted ? (
        <FadeInView delay={60}>
          <AppCard
            style={[
              styles.resultCard,
              isCorrect ? styles.resultCorrect : styles.resultWrong,
            ]}
          >
            <View style={styles.resultHeader}>
              <Ionicons
                name={isCorrect ? 'checkmark-circle' : 'information-circle'}
                size={20}
                color={isCorrect ? COLORS.success : COLORS.danger}
              />
              <Text
                style={[
                  styles.resultTitle,
                  { color: isCorrect ? COLORS.success : COLORS.danger },
                ]}
              >
                {isCorrect ? 'Great job! Correct answer.' : 'Good try! Here is the answer:'}
              </Text>
            </View>
            <Text style={styles.explanationText}>{challenge.explanation}</Text>
          </AppCard>
        </FadeInView>
      ) : null}

      <FadeInView delay={140}>
        <AppCard style={styles.factCard}>
          <View style={styles.factHeader}>
            <Ionicons name="bulb-outline" size={18} color={COLORS.secondary} />
            <Text style={styles.factLabel}>DAILY LEGAL FACT</Text>
          </View>
          <Text style={styles.factText}>{challenge.legalFact}</Text>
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
  heroTopRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    marginBottom: SPACING.md,
  },
  streakBadge: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    backgroundColor: COLORS.primaryLight,
    paddingHorizontal: SPACING.sm + 4,
    paddingVertical: SPACING.xs + 2,
    borderRadius: RADIUS.pill,
  },
  streakText: {
    color: COLORS.skySoft,
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
  },
  statusBadge: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
    paddingHorizontal: SPACING.sm + 4,
    paddingVertical: SPACING.xs + 2,
    borderRadius: RADIUS.pill,
  },
  statusDone: {
    backgroundColor: COLORS.success,
  },
  statusPending: {
    backgroundColor: 'rgba(191, 219, 254, 0.2)',
  },
  statusText: {
    color: COLORS.surface,
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
  },
  heroTitle: {
    fontSize: FONT_SIZES.xxl,
    fontWeight: '800',
    color: COLORS.surface,
    letterSpacing: -0.3,
  },
  heroCategory: {
    marginTop: SPACING.xs,
    fontSize: FONT_SIZES.xs,
    fontWeight: '600',
    color: COLORS.skyBorder,
    textTransform: 'uppercase',
    letterSpacing: 0.7,
  },
  questionCard: {
    marginBottom: SPACING.md,
  },
  questionLabel: {
    fontSize: 11,
    fontWeight: '700',
    color: COLORS.secondary,
    letterSpacing: 0.8,
    marginBottom: SPACING.xs,
  },
  questionText: {
    fontSize: FONT_SIZES.lg,
    fontWeight: '700',
    color: COLORS.primary,
    lineHeight: 26,
    marginBottom: SPACING.md,
  },
  optionsList: {
    gap: SPACING.sm + 2,
  },
  optionButton: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: SPACING.sm + 2,
    padding: SPACING.md,
    borderRadius: RADIUS.md,
    borderWidth: 1.5,
    borderColor: COLORS.border,
    backgroundColor: COLORS.surface,
  },
  optionSelected: {
    borderColor: COLORS.secondary,
    backgroundColor: COLORS.skySoft,
  },
  optionCorrect: {
    borderColor: COLORS.success,
    backgroundColor: '#ECFDF5',
  },
  optionWrong: {
    borderColor: COLORS.danger,
    backgroundColor: '#FEF2F2',
  },
  letterWrap: {
    width: 28,
    height: 28,
    borderRadius: RADIUS.pill,
    backgroundColor: COLORS.skySoft,
    alignItems: 'center',
    justifyContent: 'center',
  },
  letterText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '800',
    color: COLORS.primary,
  },
  optionText: {
    flex: 1,
    fontSize: FONT_SIZES.sm,
    color: COLORS.textPrimary,
    fontWeight: '500',
  },
  submitWrap: {
    marginTop: SPACING.md,
  },
  resultCard: {
    marginBottom: SPACING.md,
  },
  resultCorrect: {
    backgroundColor: '#ECFDF5',
    borderColor: '#A7F3D0',
  },
  resultWrong: {
    backgroundColor: '#FEF2F2',
    borderColor: '#FECACA',
  },
  resultHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    marginBottom: SPACING.xs,
  },
  resultTitle: {
    fontSize: FONT_SIZES.sm,
    fontWeight: '700',
  },
  explanationText: {
    fontSize: FONT_SIZES.sm,
    color: COLORS.textPrimary,
    lineHeight: 20,
  },
  factCard: {
    backgroundColor: COLORS.skySoft,
    borderColor: COLORS.skyBorder,
  },
  factHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    marginBottom: SPACING.xs,
  },
  factLabel: {
    fontSize: 11,
    fontWeight: '700',
    color: COLORS.secondary,
    letterSpacing: 0.8,
  },
  factText: {
    fontSize: FONT_SIZES.sm,
    color: COLORS.textPrimary,
    lineHeight: 21,
  },
});
