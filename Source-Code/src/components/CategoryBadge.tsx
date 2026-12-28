import React from 'react';
import { Pressable, StyleSheet, Text } from 'react-native';
import { A11Y } from '../constants/accessibility';
import { COLORS, FONT_SIZES, RADIUS, SPACING } from '../constants/theme';

type CategoryBadgeProps = {
  label: string;
  active?: boolean;
  onPress?: () => void;
};

export function CategoryBadge({ label, active = false, onPress }: CategoryBadgeProps) {
  return (
    <Pressable
      onPress={onPress}
      disabled={!onPress}
      hitSlop={A11Y.hitSlop}
      style={[styles.badge, active && styles.badgeActive]}
      accessibilityRole={onPress ? 'button' : 'text'}
      accessibilityLabel={onPress ? `Filter by ${label}` : label}
      accessibilityState={{ selected: active }}
    >
      <Text
        style={[styles.label, active && styles.labelActive]}
        allowFontScaling
        maxFontSizeMultiplier={A11Y.maxFontSizeMultiplier}
      >
        {label}
      </Text>
    </Pressable>
  );
}

const styles = StyleSheet.create({
  badge: {
    minHeight: A11Y.minCompactTarget - 4,
    justifyContent: 'center',
    paddingHorizontal: SPACING.md - 2,
    paddingVertical: SPACING.xs + 4,
    borderRadius: RADIUS.pill,
    backgroundColor: COLORS.surface,
    borderWidth: 1,
    borderColor: COLORS.border,
  },
  badgeActive: {
    backgroundColor: COLORS.primary,
    borderColor: COLORS.primary,
  },
  label: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.textPrimary,
  },
  labelActive: {
    color: COLORS.surface,
  },
});
