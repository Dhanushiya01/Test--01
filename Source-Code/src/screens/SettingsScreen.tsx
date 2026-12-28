import React from 'react';
import {
  Alert,
  Pressable,
  ScrollView,
  StyleSheet,
  Switch,
  Text,
  View,
} from 'react-native';
import { useNavigation } from '@react-navigation/native';
import { NativeStackNavigationProp } from '@react-navigation/native-stack';
import { Ionicons } from '@expo/vector-icons';
import { FadeInView } from '../components';
import { COLORS, FONT_SIZES, RADIUS, SHADOWS, SPACING } from '../constants/theme';
import { useSettings } from '../hooks';
import { notificationService } from '../services';
import { FontSizePreference, RootStackParamList } from '../types';

type SettingsNavProp = NativeStackNavigationProp<RootStackParamList, 'Settings'>;

const FONT_SIZE_OPTIONS: { key: FontSizePreference; label: string; preview: number }[] = [
  { key: 'small', label: 'Small', preview: 13 },
  { key: 'medium', label: 'Medium', preview: 15 },
  { key: 'large', label: 'Large', preview: 18 },
];

export function SettingsScreen() {
  const navigation = useNavigation<SettingsNavProp>();
  const {
    settings,
    setThemeMode,
    setNotificationsEnabled,
    setDailyLegalFactsEnabled,
    setDailyReminderEnabled,
    setQuizRemindersEnabled,
    setFontSize,
  } = useSettings();

  const handlePreviewNotification = () => {
    const preview = notificationService.getPreviewCopy('daily_legal_fact');
    Alert.alert(preview.title, preview.body);
  };

  const isDark = settings.themeMode === 'dark';
  const bg = isDark ? '#0B192C' : COLORS.background;
  const surface = isDark ? '#142742' : COLORS.surface;
  const border = isDark ? '#243B5E' : COLORS.border;
  const textPrimary = isDark ? '#F8FAFC' : COLORS.primary;
  const textSecondary = isDark ? '#CBD5E1' : COLORS.textSecondary;

  const activePreviewSize =
    FONT_SIZE_OPTIONS.find((item) => item.key === settings.fontSize)?.preview ?? 15;

  const handleLogout = () => {
    Alert.alert(
      'Log Out',
      'Return to the welcome screen? Your saved preferences and progress remain stored locally.',
      [
        { text: 'Cancel', style: 'cancel' },
        {
          text: 'Log Out',
          style: 'destructive',
          onPress: () =>
            navigation.reset({
              index: 0,
              routes: [{ name: 'Onboarding' }],
            }),
        },
      ],
    );
  };

  return (
    <ScrollView
      style={[styles.screen, { backgroundColor: bg }]}
      contentContainerStyle={styles.content}
      showsVerticalScrollIndicator={false}
    >
      {/* Appearance */}
      <FadeInView>
        <Text style={[styles.sectionTitle, { color: textPrimary }]}>Appearance</Text>
        <View style={[styles.card, { backgroundColor: surface, borderColor: border }]}>
          <Text style={[styles.cardSubtitle, { color: textSecondary }]}>
            Theme Mode
          </Text>
          <View style={styles.segmentRow}>
            <Pressable
              style={[
                styles.segmentButton,
                { borderColor: border },
                !isDark && styles.segmentActive,
              ]}
              onPress={() => setThemeMode('light')}
              accessibilityRole="button"
            >
              <Ionicons
                name="sunny-outline"
                size={18}
                color={!isDark ? COLORS.surface : textPrimary}
              />
              <Text
                style={[
                  styles.segmentText,
                  { color: !isDark ? COLORS.surface : textPrimary },
                ]}
              >
                Light Mode
              </Text>
            </Pressable>

            <Pressable
              style={[
                styles.segmentButton,
                { borderColor: border },
                isDark && styles.segmentActive,
              ]}
              onPress={() => setThemeMode('dark')}
              accessibilityRole="button"
            >
              <Ionicons
                name="moon-outline"
                size={18}
                color={isDark ? COLORS.surface : textPrimary}
              />
              <Text
                style={[
                  styles.segmentText,
                  { color: isDark ? COLORS.surface : textPrimary },
                ]}
              >
                Dark Mode
              </Text>
            </Pressable>
          </View>

          <Text style={[styles.cardSubtitle, styles.topGap, { color: textSecondary }]}>
            Reading Font Size
          </Text>
          <View style={styles.segmentRow}>
            {FONT_SIZE_OPTIONS.map((option) => {
              const active = settings.fontSize === option.key;
              return (
                <Pressable
                  key={option.key}
                  style={[
                    styles.segmentButton,
                    { borderColor: border },
                    active && styles.segmentActive,
                  ]}
                  onPress={() => setFontSize(option.key)}
                  accessibilityRole="button"
                >
                  <Text
                    style={[
                      styles.segmentText,
                      { color: active ? COLORS.surface : textPrimary },
                    ]}
                  >
                    {option.label}
                  </Text>
                </Pressable>
              );
            })}
          </View>
          <Text
            style={[
              styles.previewText,
              { fontSize: activePreviewSize, color: textSecondary },
            ]}
          >
            Preview: Know Your Rights. Build Your Future.
          </Text>
        </View>
      </FadeInView>

      {/* Notifications */}
      <FadeInView delay={80}>
        <Text style={[styles.sectionTitle, { color: textPrimary }]}>
          Notifications
        </Text>
        <View style={[styles.card, { backgroundColor: surface, borderColor: border }]}>
          <View style={styles.switchRow}>
            <View style={styles.switchTextWrap}>
              <Text style={[styles.rowTitle, { color: textPrimary }]}>
                Push Notifications
              </Text>
              <Text style={[styles.rowDesc, { color: textSecondary }]}>
                Receive updates about new legal awareness guides.
              </Text>
            </View>
            <Switch
              value={settings.notificationsEnabled}
              onValueChange={setNotificationsEnabled}
              trackColor={{ false: COLORS.border, true: COLORS.sky }}
              thumbColor={COLORS.surface}
            />
          </View>

          <View style={[styles.divider, { backgroundColor: border }]} />

          <View style={styles.switchRow}>
            <View style={styles.switchTextWrap}>
              <Text style={[styles.rowTitle, { color: textPrimary }]}>
                Daily Legal Facts
              </Text>
              <Text style={[styles.rowDesc, { color: textSecondary }]}>
                Receive one concise Indian legal fact every day.
              </Text>
            </View>
            <Switch
              value={settings.dailyLegalFactsEnabled}
              disabled={!settings.notificationsEnabled}
              onValueChange={setDailyLegalFactsEnabled}
              trackColor={{ false: COLORS.border, true: COLORS.sky }}
              thumbColor={COLORS.surface}
            />
          </View>

          <View style={[styles.divider, { backgroundColor: border }]} />

          <View style={styles.switchRow}>
            <View style={styles.switchTextWrap}>
              <Text style={[styles.rowTitle, { color: textPrimary }]}>
                Learning & Daily Challenge Reminders
              </Text>
              <Text style={[styles.rowDesc, { color: textSecondary }]}>
                Gentle reminder to keep your daily streak active.
              </Text>
            </View>
            <Switch
              value={settings.dailyReminderEnabled}
              disabled={!settings.notificationsEnabled}
              onValueChange={setDailyReminderEnabled}
              trackColor={{ false: COLORS.border, true: COLORS.sky }}
              thumbColor={COLORS.surface}
            />
          </View>

          <View style={[styles.divider, { backgroundColor: border }]} />

          <View style={styles.switchRow}>
            <View style={styles.switchTextWrap}>
              <Text style={[styles.rowTitle, { color: textPrimary }]}>
                Quiz Reminders
              </Text>
              <Text style={[styles.rowDesc, { color: textSecondary }]}>
                Practice reminders for the 50-question legal quiz.
              </Text>
            </View>
            <Switch
              value={settings.quizRemindersEnabled}
              disabled={!settings.notificationsEnabled}
              onValueChange={setQuizRemindersEnabled}
              trackColor={{ false: COLORS.border, true: COLORS.sky }}
              thumbColor={COLORS.surface}
            />
          </View>

          <Pressable
            style={[styles.segmentButton, styles.topGap, { borderColor: COLORS.skyBorder, backgroundColor: COLORS.skySoft }]}
            onPress={handlePreviewNotification}
            accessibilityRole="button"
          >
            <Ionicons name="notifications-outline" size={16} color={COLORS.primary} />
            <Text style={[styles.segmentText, { color: COLORS.primary }]}>
              Preview Notification
            </Text>
          </Pressable>
        </View>
      </FadeInView>

      {/* Privacy Information */}
      <FadeInView delay={140}>
        <Text style={[styles.sectionTitle, { color: textPrimary }]}>
          Privacy Information
        </Text>
        <View style={[styles.card, { backgroundColor: surface, borderColor: border }]}>
          <Text style={[styles.infoText, { color: textSecondary }]}>
            Learna stores your profile details, bookmarks, quiz progress, and settings locally on your device. No personal information is sold or shared with third parties.
          </Text>
        </View>
      </FadeInView>

      {/* App Information */}
      <FadeInView delay={180}>
        <Text style={[styles.sectionTitle, { color: textPrimary }]}>
          App Information
        </Text>
        <View style={[styles.card, { backgroundColor: surface, borderColor: border }]}>
          <View style={styles.infoRow}>
            <Text style={[styles.rowTitle, { color: textPrimary }]}>App Name</Text>
            <Text style={[styles.infoValue, { color: textSecondary }]}>
              Learna – Legal Awareness
            </Text>
          </View>
          <View style={[styles.divider, { backgroundColor: border }]} />
          <View style={styles.infoRow}>
            <Text style={[styles.rowTitle, { color: textPrimary }]}>Version</Text>
            <Text style={[styles.infoValue, { color: textSecondary }]}>1.0.0</Text>
          </View>
          <View style={[styles.divider, { backgroundColor: border }]} />
          <View style={styles.infoRow}>
            <Text style={[styles.rowTitle, { color: textPrimary }]}>Jurisdiction</Text>
            <Text style={[styles.infoValue, { color: textSecondary }]}>India</Text>
          </View>
        </View>
      </FadeInView>

      {/* Logout */}
      <FadeInView delay={220}>
        <Pressable
          style={({ pressed }) => [styles.logoutButton, pressed && styles.pressed]}
          onPress={handleLogout}
          accessibilityRole="button"
        >
          <Ionicons name="log-out-outline" size={20} color={COLORS.danger} />
          <Text style={styles.logoutText}>Log Out</Text>
        </Pressable>
      </FadeInView>
    </ScrollView>
  );
}

const styles = StyleSheet.create({
  screen: {
    flex: 1,
  },
  content: {
    padding: SPACING.md,
    paddingBottom: SPACING.xl,
  },
  sectionTitle: {
    fontSize: FONT_SIZES.sm,
    fontWeight: '700',
    textTransform: 'uppercase',
    letterSpacing: 0.7,
    marginBottom: SPACING.sm,
    marginTop: SPACING.xs,
  },
  card: {
    borderRadius: RADIUS.md,
    padding: SPACING.md,
    borderWidth: 1,
    marginBottom: SPACING.md,
    ...SHADOWS.sm,
  },
  cardSubtitle: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    marginBottom: SPACING.sm,
  },
  topGap: {
    marginTop: SPACING.md,
  },
  segmentRow: {
    flexDirection: 'row',
    gap: SPACING.sm,
  },
  segmentButton: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: 6,
    borderWidth: 1,
    borderRadius: RADIUS.sm,
    paddingVertical: SPACING.sm + 2,
  },
  segmentActive: {
    backgroundColor: COLORS.secondary,
    borderColor: COLORS.secondary,
  },
  segmentText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
  },
  previewText: {
    marginTop: SPACING.sm + 2,
    fontStyle: 'italic',
    lineHeight: 24,
  },
  switchRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    gap: SPACING.md,
  },
  switchTextWrap: {
    flex: 1,
  },
  rowTitle: {
    fontSize: FONT_SIZES.sm,
    fontWeight: '700',
  },
  rowDesc: {
    fontSize: FONT_SIZES.xs,
    marginTop: 2,
    lineHeight: 18,
  },
  divider: {
    height: 1,
    marginVertical: SPACING.md - 2,
  },
  infoText: {
    fontSize: FONT_SIZES.sm,
    lineHeight: 21,
  },
  infoRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
  },
  infoValue: {
    fontSize: FONT_SIZES.sm,
    fontWeight: '600',
  },
  logoutButton: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: SPACING.sm,
    backgroundColor: '#FEF2F2',
    borderWidth: 1,
    borderColor: '#FECACA',
    borderRadius: RADIUS.md,
    paddingVertical: SPACING.md - 2,
    marginTop: SPACING.xs,
  },
  logoutText: {
    fontSize: FONT_SIZES.md,
    fontWeight: '700',
    color: COLORS.danger,
  },
  pressed: {
    opacity: 0.85,
  },
});
