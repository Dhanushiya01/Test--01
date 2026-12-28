import React from 'react';
import { Pressable, StyleSheet, Text } from 'react-native';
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
      style={[styles.badge, active && styles.badgeActive]}
      accessibilityRole={onPress ? 'button' : 'text'}
      accessibilityState={{ selected: active }}
    >
      <Text style={[styles.label, active && styles.labelActive]}>{label}</Text>
    </Pressable>
  );
}

const styles = StyleSheet.create({
  badge: {
    paddingHorizontal: SPACING.sm + 4,
    paddingVertical: SPACING.xs + 2,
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
    fontWeight: '600',
    color: COLORS.textSecondary,
  },
  labelActive: {
    color: COLORS.surface,
  },
});
