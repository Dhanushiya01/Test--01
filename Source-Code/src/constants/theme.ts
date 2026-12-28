import { Platform } from 'react-native';

export const COLORS = {
  // Navy Blue, White & Light Blue Palette
  primary: '#0F2A4A',       // Deep navy
  primaryLight: '#1D4373',  // Medium navy
  primaryDark: '#091A30',   // Midnight navy
  secondary: '#2563EB',     // Crisp royal blue accent
  sky: '#3B82F6',           // Bright light blue
  skySoft: '#EBF4FF',       // Soft light blue tint
  skyBorder: '#BFDBFE',     // Subtle light blue border
  background: '#F4F8FC',    // Cool off-white canvas
  surface: '#FFFFFF',       // Pure white card surface
  textPrimary: '#0F172A',   // Slate dark
  textSecondary: '#475569', // Slate medium
  textMuted: '#64748B',     // Slate muted
  border: '#E2E8F0',        // Soft divider
  success: '#0F766E',       // Calm teal-green
  danger: '#B91C1C',
} as const;

export const SPACING = {
  xs: 4,
  sm: 8,
  md: 16,
  lg: 24,
  xl: 32,
} as const;

export const RADIUS = {
  sm: 10,
  md: 16,
  lg: 22,
  pill: 999,
} as const;

export const FONT_SIZES = {
  xs: 12,
  sm: 14,
  md: 16,
  lg: 18,
  xl: 22,
  xxl: 28,
} as const;

export const SHADOWS = {
  sm: Platform.select({
    ios: {
      shadowColor: '#0F2A4A',
      shadowOffset: { width: 0, height: 2 },
      shadowOpacity: 0.06,
      shadowRadius: 6,
    },
    android: { elevation: 2 },
    default: {
      shadowColor: '#0F2A4A',
      shadowOffset: { width: 0, height: 2 },
      shadowOpacity: 0.06,
      shadowRadius: 6,
    },
  }),
  md: Platform.select({
    ios: {
      shadowColor: '#0F2A4A',
      shadowOffset: { width: 0, height: 6 },
      shadowOpacity: 0.1,
      shadowRadius: 14,
    },
    android: { elevation: 4 },
    default: {
      shadowColor: '#0F2A4A',
      shadowOffset: { width: 0, height: 6 },
      shadowOpacity: 0.1,
      shadowRadius: 14,
    },
  }),
} as const;
