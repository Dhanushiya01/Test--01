import React from 'react';
import { FlatList, Pressable, StyleSheet, Text, View } from 'react-native';
import { useNavigation } from '@react-navigation/native';
import { NativeStackNavigationProp } from '@react-navigation/native-stack';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { FadeInView, IconBadge, ScreenHeader } from '../components';
import { COLORS, FONT_SIZES, RADIUS, SHADOWS, SPACING } from '../constants/theme';
import { awarenessCategoriesService } from '../services';
import { commonStyles } from '../styles';
import { RootStackParamList } from '../types';

type TopicsNavProp = NativeStackNavigationProp<RootStackParamList>;

export function TopicsScreen() {
  const navigation = useNavigation<TopicsNavProp>();
  const categories = awarenessCategoriesService.getAll();

  return (
    <SafeAreaView style={commonStyles.safeArea} edges={['top']}>
      <FlatList
        data={categories}
        keyExtractor={(item) => item.id}
        contentContainerStyle={commonStyles.screenContainer}
        showsVerticalScrollIndicator={false}
        ListHeaderComponent={
          <FadeInView>
            <ScreenHeader
              title="Legal Categories"
              subtitle="Explore 8 organized legal awareness areas tailored for students in India."
            />
          </FadeInView>
        }
        renderItem={({ item, index }) => (
          <FadeInView delay={Math.min(index * 50, 250)}>
            <Pressable
              style={({ pressed }) => [styles.card, pressed && styles.cardPressed]}
              onPress={() =>
                navigation.navigate('CategoryDetail', { category: item })
              }
              accessibilityRole="button"
              accessibilityLabel={`Open ${item.title}`}
            >
              <IconBadge name={item.icon} size={23} containerSize={48} />
              <View style={styles.content}>
                <Text style={styles.title}>{item.title}</Text>
                <Text style={styles.summary} numberOfLines={2}>
                  {item.summary}
                </Text>
                <View style={styles.metaRow}>
                  <Ionicons
                    name="time-outline"
                    size={13}
                    color={COLORS.textMuted}
                  />
                  <Text style={styles.meta}>{item.readTime}</Text>
                </View>
              </View>
              <View style={styles.arrowWrap}>
                <Ionicons
                  name="chevron-forward"
                  size={18}
                  color={COLORS.primary}
                />
              </View>
            </Pressable>
          </FadeInView>
        )}
      />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  card: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: COLORS.surface,
    borderRadius: RADIUS.md,
    padding: SPACING.md,
    marginBottom: SPACING.sm + 4,
    borderWidth: 1,
    borderColor: COLORS.border,
    gap: SPACING.md,
    ...SHADOWS.sm,
  },
  cardPressed: {
    opacity: 0.92,
    transform: [{ scale: 0.985 }],
  },
  content: {
    flex: 1,
  },
  title: {
    fontSize: FONT_SIZES.md,
    fontWeight: '700',
    color: COLORS.primary,
  },
  summary: {
    fontSize: FONT_SIZES.sm,
    color: COLORS.textSecondary,
    marginTop: 4,
    lineHeight: 19,
  },
  metaRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
    marginTop: 8,
  },
  meta: {
    fontSize: FONT_SIZES.xs,
    color: COLORS.textMuted,
    fontWeight: '500',
  },
  arrowWrap: {
    width: 30,
    height: 30,
    borderRadius: RADIUS.pill,
    backgroundColor: COLORS.skySoft,
    alignItems: 'center',
    justifyContent: 'center',
  },
});
