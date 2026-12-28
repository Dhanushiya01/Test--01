import React from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { A11Y } from '../constants/accessibility';
import { COLORS, FONT_SIZES, RADIUS, SPACING } from '../constants/theme';

type EmptyStateProps = {
  icon?: keyof typeof Ionicons.glyphMap;
  title: string;
  message: string;
};

export function EmptyState({
  icon = 'search-outline',
  title,
  message,
}: EmptyStateProps) {
  return (
    <View
      style={styles.container}
      accessible
      accessibilityRole="text"
      accessibilityLabel={`${title}. ${message}`}
    >
      <Ionicons
        name={icon}
        size={36}
        color={COLORS.textSecondary}
        importantForAccessibility="no"
      />
      <Text
        style={styles.title}
        allowFontScaling
        maxFontSizeMultiplier={A11Y.maxFontSizeMultiplier}
      >
        {title}
      </Text>
      <Text
        style={styles.message}
        allowFontScaling
        maxFontSizeMultiplier={A11Y.maxFontSizeMultiplier}
      >
        {message}
      </Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: COLORS.surface,
    borderRadius: RADIUS.md,
    borderWidth: 1,
    borderColor: COLORS.border,
    padding: SPACING.xl,
  },
  title: {
    marginTop: SPACING.sm,
    fontSize: FONT_SIZES.md,
    fontWeight: '700',
    color: COLORS.textPrimary,
    textAlign: 'center',
  },
  message: {
    marginTop: SPACING.xs,
    fontSize: FONT_SIZES.sm,
    color: COLORS.textSecondary,
    textAlign: 'center',
    lineHeight: 20,
  },
});
