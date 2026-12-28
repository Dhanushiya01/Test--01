import React from 'react';
import { StyleSheet, View } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { COLORS, RADIUS } from '../constants/theme';

type IconBadgeProps = {
  name: keyof typeof Ionicons.glyphMap;
  size?: number;
  containerSize?: number;
  color?: string;
  backgroundColor?: string;
};

export function IconBadge({
  name,
  size = 22,
  containerSize = 46,
  color = COLORS.primary,
  backgroundColor = COLORS.skySoft,
}: IconBadgeProps) {
  return (
    <View
      style={[
        styles.container,
        {
          width: containerSize,
          height: containerSize,
          borderRadius: RADIUS.sm + 2,
          backgroundColor,
        },
      ]}
    >
      <Ionicons name={name} size={size} color={color} />
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    alignItems: 'center',
    justifyContent: 'center',
    borderWidth: 1,
    borderColor: COLORS.skyBorder,
  },
});
