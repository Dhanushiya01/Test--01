import React from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { ScreenHeader } from '../components';
import { COLORS, FONT_SIZES, RADIUS, SPACING } from '../constants/theme';

export function QuizScreen() {
  return (
    <SafeAreaView style={styles.safeArea} edges={['top']}>
      <View style={styles.container}>
        <ScreenHeader
          title="Knowledge Check"
          subtitle="Test your understanding of everyday legal rights."
        />
        <View style={styles.card}>
          <Ionicons name="school-outline" size={40} color={COLORS.primary} />
          <Text style={styles.cardTitle}>Interactive Quizzes Coming Soon</Text>
          <Text style={styles.cardText}>
            Practice real-world scenarios on consumer rights, cyber safety, and constitutional law.
          </Text>
        </View>
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  safeArea: {
    flex: 1,
    backgroundColor: COLORS.background,
  },
  container: {
    flex: 1,
    padding: SPACING.md,
  },
  card: {
    backgroundColor: COLORS.surface,
    borderRadius: RADIUS.lg,
    padding: SPACING.xl,
    alignItems: 'center',
    borderWidth: 1,
    borderColor: COLORS.border,
    marginTop: SPACING.md,
  },
  cardTitle: {
    marginTop: SPACING.md,
    fontSize: FONT_SIZES.lg,
    fontWeight: '700',
    color: COLORS.primary,
    textAlign: 'center',
  },
  cardText: {
    marginTop: SPACING.sm,
    fontSize: FONT_SIZES.sm,
    color: COLORS.textSecondary,
    textAlign: 'center',
    lineHeight: 20,
  },
});
