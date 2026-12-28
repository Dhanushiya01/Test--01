import React from 'react';
import { FlatList, Pressable, StyleSheet, Text, View } from 'react-native';
import { useNavigation } from '@react-navigation/native';
import { NativeStackNavigationProp } from '@react-navigation/native-stack';
import { Ionicons } from '@expo/vector-icons';
import {
  AppCard,
  EmptyState,
  FadeInView,
  IconBadge,
  ScreenHeader,
  SearchBar,
} from '../components';
import { COLORS, FONT_SIZES, RADIUS, SPACING } from '../constants/theme';
import { useBookmarks } from '../hooks';
import { legalTopicsService } from '../services';
import { commonStyles } from '../styles';
import { BookmarkItem, RootStackParamList } from '../types';

type SavedItemsNavProp = NativeStackNavigationProp<
  RootStackParamList,
  'SavedItems'
>;

const TYPE_META: Record<
  BookmarkItem['type'],
  { label: string; icon: keyof typeof Ionicons.glyphMap }
> = {
  topic: { label: 'Topic', icon: 'shield-checkmark-outline' },
  definition: { label: 'Definition', icon: 'book-outline' },
  material: { label: 'Material', icon: 'document-text-outline' },
};

export function SavedItemsScreen() {
  const navigation = useNavigation<SavedItemsNavProp>();
  const {
    filteredBookmarks,
    searchQuery,
    setSearchQuery,
    removeBookmark,
  } = useBookmarks();

  const handleView = (item: BookmarkItem) => {
    if (item.type === 'definition') {
      navigation.navigate('LegalDictionary');
      return;
    }
    const topic = legalTopicsService.getTopicById(item.id);
    if (topic) {
      navigation.navigate('TopicDetail', { topic });
    }
  };

  return (
    <FlatList
      style={commonStyles.safeArea}
      data={filteredBookmarks}
      keyExtractor={(item) => item.id}
      contentContainerStyle={commonStyles.screenContainer}
      showsVerticalScrollIndicator={false}
      ListHeaderComponent={
        <FadeInView>
          <ScreenHeader
            title="Saved Items"
            subtitle="Quickly access your bookmarked topics, definitions, and study materials."
          />
          <SearchBar
            value={searchQuery}
            onChangeText={setSearchQuery}
            placeholder="Search saved items..."
          />
          <View style={styles.countRow}>
            <Text style={styles.countText}>
              {filteredBookmarks.length === 1
                ? '1 saved item'
                : `${filteredBookmarks.length} saved items`}
            </Text>
          </View>
        </FadeInView>
      }
      renderItem={({ item, index }) => {
        const meta = TYPE_META[item.type];
        return (
          <FadeInView delay={Math.min(index * 50, 200)}>
            <AppCard style={styles.card}>
              <View style={styles.topRow}>
                <IconBadge name={meta.icon} size={20} containerSize={42} />
                <View style={styles.textWrap}>
                  <View style={styles.badgeRow}>
                    <View style={styles.typePill}>
                      <Text style={styles.typeText}>{meta.label}</Text>
                    </View>
                    <Text style={styles.savedAt}>{item.savedAt}</Text>
                  </View>
                  <Text style={styles.title}>{item.title}</Text>
                  <Text style={styles.subtitle} numberOfLines={2}>
                    {item.subtitle}
                  </Text>
                </View>
              </View>

              <View style={styles.actionsRow}>
                <Pressable
                  style={styles.viewButton}
                  onPress={() => handleView(item)}
                  accessibilityRole="button"
                >
                  <Ionicons name="eye-outline" size={16} color={COLORS.primary} />
                  <Text style={styles.viewText}>View</Text>
                </Pressable>
                <Pressable
                  style={styles.removeButton}
                  onPress={() => removeBookmark(item.id)}
                  accessibilityRole="button"
                >
                  <Ionicons
                    name="trash-outline"
                    size={16}
                    color={COLORS.danger}
                  />
                  <Text style={styles.removeText}>Remove</Text>
                </Pressable>
              </View>
            </AppCard>
          </FadeInView>
        );
      }}
      ListEmptyComponent={
        <EmptyState
          icon="bookmark-outline"
          title="No saved items"
          message="Bookmark legal topics, dictionary definitions, or learning materials to see them here."
        />
      }
    />
  );
}

const styles = StyleSheet.create({
  countRow: {
    marginTop: SPACING.md,
    marginBottom: SPACING.sm,
  },
  countText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '600',
    color: COLORS.textMuted,
    textTransform: 'uppercase',
    letterSpacing: 0.6,
  },
  card: {
    marginBottom: SPACING.sm + 4,
  },
  topRow: {
    flexDirection: 'row',
    alignItems: 'flex-start',
    gap: SPACING.md,
  },
  textWrap: {
    flex: 1,
  },
  badgeRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    marginBottom: 4,
  },
  typePill: {
    backgroundColor: COLORS.skySoft,
    borderRadius: RADIUS.pill,
    borderWidth: 1,
    borderColor: COLORS.skyBorder,
    paddingHorizontal: SPACING.sm + 2,
    paddingVertical: 2,
  },
  typeText: {
    fontSize: 10,
    fontWeight: '700',
    color: COLORS.secondary,
    textTransform: 'uppercase',
  },
  savedAt: {
    fontSize: FONT_SIZES.xs,
    color: COLORS.textMuted,
  },
  title: {
    fontSize: FONT_SIZES.md,
    fontWeight: '700',
    color: COLORS.primary,
  },
  subtitle: {
    marginTop: 3,
    fontSize: FONT_SIZES.sm,
    color: COLORS.textSecondary,
    lineHeight: 19,
  },
  actionsRow: {
    flexDirection: 'row',
    justifyContent: 'flex-end',
    gap: SPACING.sm,
    marginTop: SPACING.md,
    paddingTop: SPACING.sm + 2,
    borderTopWidth: 1,
    borderTopColor: COLORS.border,
  },
  viewButton: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 5,
    backgroundColor: COLORS.skySoft,
    paddingHorizontal: SPACING.md,
    paddingVertical: SPACING.xs + 4,
    borderRadius: RADIUS.sm,
  },
  viewText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.primary,
  },
  removeButton: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 5,
    backgroundColor: '#FEF2F2',
    paddingHorizontal: SPACING.md,
    paddingVertical: SPACING.xs + 4,
    borderRadius: RADIUS.sm,
  },
  removeText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.danger,
  },
});
