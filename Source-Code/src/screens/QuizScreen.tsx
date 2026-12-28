import React from 'react';
import { Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import {
  AppCard,
  FadeInView,
  PrimaryButton,
  ProgressBar,
  ScreenHeader,
} from '../components';
import { COLORS, FONT_SIZES, RADIUS, SHADOWS, SPACING } from '../constants/theme';
import { useQuiz } from '../hooks';
import { commonStyles } from '../styles';

const OPTION_LETTERS = ['A', 'B', 'C', 'D'] as const;

export function QuizScreen() {
  const {
    totalQuestions,
    currentIndex,
    currentQuestion,
    selectedOption,
    hasAnsweredCurrent,
    answeredCount,
    score,
    isFinished,
    selectOption,
    goNext,
    goPrevious,
    restartQuiz,
  } = useQuiz();

  if (isFinished) {
    const percentage = Math.round((score / totalQuestions) * 100);
    const badgeLabel =
      percentage >= 80
        ? 'Legal Champion'
        : percentage >= 50
          ? 'Strong Awareness'
          : 'Keep Learning';

    return (
      <SafeAreaView style={commonStyles.safeArea} edges={['top']}>
        <ScrollView
          contentContainerStyle={commonStyles.screenContainer}
          showsVerticalScrollIndicator={false}
        >
          <FadeInView>
            <View style={styles.resultHero}>
              <Ionicons name="trophy" size={54} color={COLORS.skySoft} />
              <Text style={styles.resultBadge}>{badgeLabel}</Text>
              <Text style={styles.resultScore}>
                {score} / {totalQuestions}
              </Text>
              <Text style={styles.resultPercent}>{percentage}% Score</Text>
            </View>
          </FadeInView>

          <FadeInView delay={100}>
            <AppCard style={styles.summaryCard}>
              <Text style={styles.summaryTitle}>Quiz Summary</Text>
              <View style={styles.summaryRow}>
                <Text style={styles.summaryLabel}>Questions Answered</Text>
                <Text style={styles.summaryValue}>
                  {answeredCount} / {totalQuestions}
                </Text>
              </View>
              <View style={styles.summaryRow}>
                <Text style={styles.summaryLabel}>Correct Answers</Text>
                <Text style={[styles.summaryValue, { color: COLORS.success }]}>
                  {score}
                </Text>
              </View>
              <View style={styles.summaryRow}>
                <Text style={styles.summaryLabel}>Incorrect / Unanswered</Text>
                <Text style={[styles.summaryValue, { color: COLORS.danger }]}>
                  {totalQuestions - score}
                </Text>
              </View>
              <View style={styles.retakeWrap}>
                <PrimaryButton label="Retake Quiz" onPress={restartQuiz} />
              </View>
            </AppCard>
          </FadeInView>
        </ScrollView>
      </SafeAreaView>
    );
  }

  const isCorrect =
    hasAnsweredCurrent && selectedOption === currentQuestion.correctIndex;
  const progress = (currentIndex + 1) / totalQuestions;

  return (
    <SafeAreaView style={commonStyles.safeArea} edges={['top']}>
      <ScrollView
        contentContainerStyle={commonStyles.screenContainer}
        showsVerticalScrollIndicator={false}
      >
        <ScreenHeader
          title="Legal Awareness Quiz"
          subtitle="Test your knowledge across Indian rights, safety, and responsibilities."
        />

        <View style={styles.progressMeta}>
          <Text style={styles.progressText}>
            Question {currentIndex + 1} of {totalQuestions}
          </Text>
          <Text style={styles.scorePill}>Score: {score}</Text>
        </View>
        <View style={styles.progressWrap}>
          <ProgressBar progress={progress} height={8} />
        </View>

        <FadeInView key={currentQuestion.id}>
          <AppCard style={styles.questionCard}>
            <View style={styles.categoryPill}>
              <Text style={styles.categoryText}>{currentQuestion.category}</Text>
            </View>
            <Text style={styles.questionText}>{currentQuestion.question}</Text>

            <View style={styles.optionsList}>
              {currentQuestion.options.map((option, index) => {
                const isSelected = selectedOption === index;
                const isRightOption = index === currentQuestion.correctIndex;

                let optionStyle = styles.optionButton;
                if (hasAnsweredCurrent) {
                  if (isRightOption) {
                    optionStyle = {
                      ...styles.optionButton,
                      ...styles.optionCorrect,
                    };
                  } else if (isSelected && !isRightOption) {
                    optionStyle = {
                      ...styles.optionButton,
                      ...styles.optionWrong,
                    };
                  }
                } else if (isSelected) {
                  optionStyle = {
                    ...styles.optionButton,
                    ...styles.optionSelected,
                  };
                }

                return (
                  <Pressable
                    key={index}
                    style={optionStyle}
                    onPress={() => selectOption(index)}
                    accessibilityRole="button"
                    accessibilityState={{ selected: isSelected }}
                  >
                    <View style={styles.optionLetterWrap}>
                      <Text style={styles.optionLetter}>
                        {OPTION_LETTERS[index]}
                      </Text>
                    </View>
                    <Text style={styles.optionLabel}>{option}</Text>
                  </Pressable>
                );
              })}
            </View>
          </AppCard>
        </FadeInView>

        {hasAnsweredCurrent ? (
          <FadeInView delay={60}>
            <View
              style={[
                styles.explanationCard,
                isCorrect ? styles.explanationCorrect : styles.explanationWrong,
              ]}
            >
              <View style={styles.explanationHeader}>
                <Ionicons
                  name={isCorrect ? 'checkmark-circle' : 'information-circle'}
                  size={20}
                  color={isCorrect ? COLORS.success : COLORS.danger}
                />
                <Text
                  style={[
                    styles.explanationTitle,
                    { color: isCorrect ? COLORS.success : COLORS.danger },
                  ]}
                >
                  {isCorrect ? 'Correct Answer!' : 'Not quite right'}
                </Text>
              </View>
              <Text style={styles.explanationText}>
                {currentQuestion.explanation}
              </Text>
            </View>
          </FadeInView>
        ) : null}

        <View style={styles.navRow}>
          <Pressable
            style={[
              styles.secondaryButton,
              currentIndex === 0 && styles.buttonDisabled,
            ]}
            onPress={goPrevious}
            disabled={currentIndex === 0}
            accessibilityRole="button"
          >
            <Ionicons name="arrow-back" size={18} color={COLORS.primary} />
            <Text style={styles.secondaryButtonText}>Previous</Text>
          </Pressable>

          <Pressable
            style={styles.nextButton}
            onPress={goNext}
            accessibilityRole="button"
          >
            <Text style={styles.nextButtonText}>
              {currentIndex === totalQuestions - 1 ? 'Finish Quiz' : 'Next'}
            </Text>
            <Ionicons name="arrow-forward" size={18} color={COLORS.surface} />
          </Pressable>
        </View>
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  progressMeta: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    marginBottom: SPACING.xs + 2,
  },
  progressText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.textSecondary,
  },
  scorePill: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.primary,
    backgroundColor: COLORS.skySoft,
    paddingHorizontal: SPACING.sm + 4,
    paddingVertical: 3,
    borderRadius: RADIUS.pill,
  },
  progressWrap: {
    marginBottom: SPACING.md,
  },
  questionCard: {
    marginBottom: SPACING.md,
  },
  categoryPill: {
    alignSelf: 'flex-start',
    backgroundColor: COLORS.skySoft,
    borderRadius: RADIUS.pill,
    borderWidth: 1,
    borderColor: COLORS.skyBorder,
    paddingHorizontal: SPACING.sm + 4,
    paddingVertical: 3,
    marginBottom: SPACING.sm,
  },
  categoryText: {
    fontSize: 11,
    fontWeight: '700',
    color: COLORS.secondary,
    textTransform: 'uppercase',
    letterSpacing: 0.5,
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
  optionLetterWrap: {
    width: 28,
    height: 28,
    borderRadius: RADIUS.pill,
    backgroundColor: COLORS.skySoft,
    alignItems: 'center',
    justifyContent: 'center',
  },
  optionLetter: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '800',
    color: COLORS.primary,
  },
  optionLabel: {
    flex: 1,
    fontSize: FONT_SIZES.sm,
    color: COLORS.textPrimary,
    fontWeight: '500',
    lineHeight: 20,
  },
  explanationCard: {
    borderRadius: RADIUS.md,
    borderWidth: 1,
    padding: SPACING.md,
    marginBottom: SPACING.md,
  },
  explanationCorrect: {
    backgroundColor: '#ECFDF5',
    borderColor: '#A7F3D0',
  },
  explanationWrong: {
    backgroundColor: '#FEF2F2',
    borderColor: '#FECACA',
  },
  explanationHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 6,
    marginBottom: SPACING.xs,
  },
  explanationTitle: {
    fontSize: FONT_SIZES.sm,
    fontWeight: '700',
  },
  explanationText: {
    fontSize: FONT_SIZES.sm,
    color: COLORS.textPrimary,
    lineHeight: 20,
  },
  navRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    gap: SPACING.sm + 4,
    marginTop: SPACING.xs,
  },
  secondaryButton: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: 6,
    backgroundColor: COLORS.surface,
    borderWidth: 1.5,
    borderColor: COLORS.skyBorder,
    borderRadius: RADIUS.md,
    paddingVertical: SPACING.md - 2,
  },
  buttonDisabled: {
    opacity: 0.45,
  },
  secondaryButtonText: {
    fontSize: FONT_SIZES.sm,
    fontWeight: '700',
    color: COLORS.primary,
  },
  nextButton: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: 6,
    backgroundColor: COLORS.primary,
    borderRadius: RADIUS.md,
    paddingVertical: SPACING.md - 2,
    ...SHADOWS.sm,
  },
  nextButtonText: {
    fontSize: FONT_SIZES.sm,
    fontWeight: '700',
    color: COLORS.surface,
  },
  resultHero: {
    backgroundColor: COLORS.primary,
    borderRadius: RADIUS.lg,
    padding: SPACING.xl,
    alignItems: 'center',
    marginBottom: SPACING.md,
    ...SHADOWS.md,
  },
  resultBadge: {
    marginTop: SPACING.sm,
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.skyBorder,
    textTransform: 'uppercase',
    letterSpacing: 1,
  },
  resultScore: {
    marginTop: SPACING.xs,
    fontSize: 42,
    fontWeight: '800',
    color: COLORS.surface,
  },
  resultPercent: {
    marginTop: 2,
    fontSize: FONT_SIZES.md,
    color: COLORS.skySoft,
    fontWeight: '600',
  },
  summaryCard: {
    gap: SPACING.sm + 2,
  },
  summaryTitle: {
    fontSize: FONT_SIZES.lg,
    fontWeight: '700',
    color: COLORS.primary,
    marginBottom: SPACING.xs,
  },
  summaryRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    paddingVertical: SPACING.xs + 2,
    borderBottomWidth: 1,
    borderBottomColor: COLORS.border,
  },
  summaryLabel: {
    fontSize: FONT_SIZES.sm,
    color: COLORS.textSecondary,
  },
  summaryValue: {
    fontSize: FONT_SIZES.sm,
    fontWeight: '700',
    color: COLORS.primary,
  },
  retakeWrap: {
    marginTop: SPACING.md,
  },
});
