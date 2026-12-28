import React from 'react';
import { Pressable, StyleSheet, Text } from 'react-native';
import { A11Y } from '../constants/accessibility';
import { COLORS, FONT_SIZES, RADIUS, SPACING } from '../constants/theme';

type PrimaryButtonProps = {
  label: string;
  onPress: () => void;
  accessibilityHint?: string;
  disabled?: boolean;
};

export function PrimaryButton({
  label,
  onPress,
  accessibilityHint,
  disabled = false,
}: PrimaryButtonProps) {
  return (
    <Pressable
      style={({ pressed }) => [
        styles.button,
        pressed && !disabled && styles.pressed,
        disabled && styles.disabled,
      ]}
      onPress={onPress}
      disabled={disabled}
      hitSlop={A11Y.hitSlop}
      accessibilityRole="button"
      accessibilityLabel={label}
      accessibilityHint={accessibilityHint}
      accessibilityState={{ disabled }}
    >
      <Text
        style={styles.label}
        allowFontScaling
        maxFontSizeMultiplier={A11Y.maxFontSizeMultiplier}
      >
        {label}
      </Text>
    </Pressable>
  );
}

const styles = StyleSheet.create({
  button: {
    minHeight: A11Y.minTouchTarget,
    backgroundColor: COLORS.primary,
    paddingVertical: SPACING.md - 2,
    paddingHorizontal: SPACING.lg,
    borderRadius: RADIUS.md,
    alignItems: 'center',
    justifyContent: 'center',
  },
  pressed: {
    backgroundColor: COLORS.primaryLight,
  },
  disabled: {
    opacity: 0.55,
  },
  label: {
    color: COLORS.surface,
    fontSize: FONT_SIZES.md,
    fontWeight: '700',
  },
});
