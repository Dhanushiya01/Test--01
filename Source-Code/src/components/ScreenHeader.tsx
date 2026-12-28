import React from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { A11Y } from '../constants/accessibility';
import { COLORS, FONT_SIZES, SPACING } from '../constants/theme';

type ScreenHeaderProps = {
  title: string;
  subtitle?: string;
};

export function ScreenHeader({ title, subtitle }: ScreenHeaderProps) {
  return (
    <View style={styles.container}>
      <Text
        style={styles.title}
        accessibilityRole="header"
        allowFontScaling
        maxFontSizeMultiplier={A11Y.maxFontSizeMultiplier}
      >
        {title}
      </Text>
      {subtitle ? (
        <Text
          style={styles.subtitle}
          allowFontScaling
          maxFontSizeMultiplier={A11Y.maxFontSizeMultiplier}
        >
          {subtitle}
        </Text>
      ) : null}
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    marginBottom: SPACING.md,
  },
  title: {
    fontSize: FONT_SIZES.xxl,
    fontWeight: '800',
    color: COLORS.primary,
  },
  subtitle: {
    marginTop: SPACING.xs,
    fontSize: FONT_SIZES.sm,
    color: COLORS.textSecondary,
    lineHeight: 21,
  },
});
