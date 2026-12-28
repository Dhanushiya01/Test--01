import React from 'react';
import { StyleSheet, View } from 'react-native';
import { COLORS, RADIUS } from '../constants/theme';

type ProgressBarProps = {
  progress: number; // 0 to 1
  height?: number;
  trackColor?: string;
  fillColor?: string;
  accessibilityLabel?: string;
};

export function ProgressBar({
  progress,
  height = 8,
  trackColor = COLORS.skySoft,
  fillColor = COLORS.secondary,
  accessibilityLabel = 'Progress',
}: ProgressBarProps) {
  const clamped = Math.max(0, Math.min(1, progress));
  const percent = Math.round(clamped * 100);

  return (
    <View
      style={[styles.track, { height, backgroundColor: trackColor }]}
      accessibilityRole="progressbar"
      accessibilityLabel={accessibilityLabel}
      accessibilityValue={{ min: 0, max: 100, now: percent }}
    >
      <View
        style={[
          styles.fill,
          { width: `${percent}%`, backgroundColor: fillColor },
        ]}
      />
    </View>
  );
}

const styles = StyleSheet.create({
  track: {
    width: '100%',
    borderRadius: RADIUS.pill,
    overflow: 'hidden',
  },
  fill: {
    height: '100%',
    borderRadius: RADIUS.pill,
  },
});
