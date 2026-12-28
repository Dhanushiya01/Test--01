import React, { useEffect, useRef } from 'react';
import { Animated, Easing, StyleSheet, Text, View } from 'react-native';
import { useNavigation } from '@react-navigation/native';
import { NativeStackNavigationProp } from '@react-navigation/native-stack';
import { StatusBar } from 'expo-status-bar';
import { Ionicons } from '@expo/vector-icons';
import { COLORS, FONT_SIZES, RADIUS, SHADOWS, SPACING } from '../constants/theme';
import { RootStackParamList } from '../types';

type SplashNavProp = NativeStackNavigationProp<RootStackParamList, 'Splash'>;

const SPLASH_DURATION_MS = 2400;

export function SplashScreen() {
  const navigation = useNavigation<SplashNavProp>();

  const logoScale = useRef(new Animated.Value(0.7)).current;
  const logoOpacity = useRef(new Animated.Value(0)).current;
  const textOpacity = useRef(new Animated.Value(0)).current;
  const textTranslateY = useRef(new Animated.Value(16)).current;
  const progress = useRef(new Animated.Value(0)).current;

  useEffect(() => {
    Animated.sequence([
      Animated.parallel([
        Animated.spring(logoScale, {
          toValue: 1,
          friction: 6,
          tension: 60,
          useNativeDriver: true,
        }),
        Animated.timing(logoOpacity, {
          toValue: 1,
          duration: 500,
          useNativeDriver: true,
        }),
      ]),
      Animated.parallel([
        Animated.timing(textOpacity, {
          toValue: 1,
          duration: 450,
          useNativeDriver: true,
        }),
        Animated.timing(textTranslateY, {
          toValue: 0,
          duration: 450,
          easing: Easing.out(Easing.cubic),
          useNativeDriver: true,
        }),
      ]),
    ]).start();

    Animated.timing(progress, {
      toValue: 1,
      duration: SPLASH_DURATION_MS - 250,
      easing: Easing.inOut(Easing.ease),
      useNativeDriver: false,
    }).start();

    const timer = setTimeout(() => {
      navigation.replace('Onboarding');
    }, SPLASH_DURATION_MS);

    return () => clearTimeout(timer);
  }, [logoOpacity, logoScale, navigation, progress, textOpacity, textTranslateY]);

  const progressWidth = progress.interpolate({
    inputRange: [0, 1],
    outputRange: ['0%', '100%'],
  });

  return (
    <View style={styles.container}>
      <StatusBar style="light" />
      <View style={styles.decorCircleTop} />
      <View style={styles.decorCircleBottom} />

      <Animated.View
        style={[
          styles.logoContainer,
          { opacity: logoOpacity, transform: [{ scale: logoScale }] },
        ]}
      >
        <View style={styles.logoOuterRing}>
          <View style={styles.logoInner}>
            <Ionicons name="shield-checkmark" size={52} color={COLORS.primary} />
          </View>
        </View>
      </Animated.View>

      <Animated.View
        style={[
          styles.textContainer,
          { opacity: textOpacity, transform: [{ translateY: textTranslateY }] },
        ]}
      >
        <Text style={styles.appName}>Learna</Text>
        <Text style={styles.tagline}>Know Your Rights. Build Your Future.</Text>
      </Animated.View>

      <View style={styles.loaderSection}>
        <View style={styles.progressTrack}>
          <Animated.View style={[styles.progressFill, { width: progressWidth }]} />
        </View>
        <Text style={styles.loadingText}>Preparing legal awareness guides...</Text>
      </View>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: COLORS.primary,
    alignItems: 'center',
    justifyContent: 'center',
    padding: SPACING.lg,
    overflow: 'hidden',
  },
  decorCircleTop: {
    position: 'absolute',
    top: -90,
    right: -90,
    width: 240,
    height: 240,
    borderRadius: 120,
    backgroundColor: COLORS.primaryLight,
    opacity: 0.45,
  },
  decorCircleBottom: {
    position: 'absolute',
    bottom: -110,
    left: -100,
    width: 280,
    height: 280,
    borderRadius: 140,
    backgroundColor: COLORS.secondary,
    opacity: 0.16,
  },
  logoContainer: {
    marginBottom: SPACING.lg,
  },
  logoOuterRing: {
    width: 126,
    height: 126,
    borderRadius: 63,
    backgroundColor: 'rgba(191, 219, 254, 0.16)',
    alignItems: 'center',
    justifyContent: 'center',
    borderWidth: 1.5,
    borderColor: 'rgba(191, 219, 254, 0.35)',
  },
  logoInner: {
    width: 96,
    height: 96,
    borderRadius: 48,
    backgroundColor: COLORS.surface,
    alignItems: 'center',
    justifyContent: 'center',
    ...SHADOWS.md,
  },
  textContainer: {
    alignItems: 'center',
  },
  appName: {
    fontSize: 40,
    fontWeight: '800',
    color: COLORS.surface,
    letterSpacing: 1,
  },
  tagline: {
    marginTop: SPACING.sm,
    fontSize: FONT_SIZES.md,
    fontWeight: '500',
    color: COLORS.skyBorder,
    textAlign: 'center',
    letterSpacing: 0.2,
  },
  loaderSection: {
    position: 'absolute',
    bottom: 64,
    width: '72%',
    maxWidth: 280,
    alignItems: 'center',
  },
  progressTrack: {
    width: '100%',
    height: 5,
    borderRadius: RADIUS.pill,
    backgroundColor: COLORS.primaryLight,
    overflow: 'hidden',
  },
  progressFill: {
    height: '100%',
    borderRadius: RADIUS.pill,
    backgroundColor: COLORS.sky,
  },
  loadingText: {
    marginTop: SPACING.sm + 2,
    fontSize: FONT_SIZES.xs,
    color: COLORS.skyBorder,
    opacity: 0.85,
  },
});
