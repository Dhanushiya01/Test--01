import React from 'react';
import { FlatList, Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import {
  AppCard,
  CategoryBadge,
  EmptyState,
  FadeInView,
  ScreenHeader,
  SearchBar,
} from '../components';
import { COLORS, FONT_SIZES, RADIUS, SPACING } from '../constants/theme';
import { useLegalDictionary } from '../hooks';
import { commonStyles } from '../styles';

export function LegalDictionaryScreen() {
  const {
    terms,
    categories,
    letters,
    searchQuery,
    setSearchQuery,
    selectedCategory,
    setSelectedCategory,
    selectedLetter,
    setSelectedLetter,
    resetFilters,
  } = useLegalDictionary();

  const hasActiveFilters =
    searchQuery.trim().length > 0 ||
    selectedCategory !== 'All' ||
    selectedLetter !== 'All';

  return (
    <FlatList
      style={commonStyles.safeArea}
      data={terms}
      keyExtractor={(item) => item.id}
      contentContainerStyle={commonStyles.screenContainer}
      showsVerticalScrollIndicator={false}
      ListHeaderComponent={
        <FadeInView>
          <ScreenHeader
            title="Legal Dictionary"
            subtitle="Simple, student-friendly definitions of key legal terms in India."
          />

          <SearchBar
            value={searchQuery}
            onChangeText={setSearchQuery}
            placeholder="Search legal terms or examples..."
          />

          <ScrollView
            horizontal
            showsHorizontalScrollIndicator={false}
            contentContainerStyle={styles.chipRow}
          >
            {categories.map((category) => (
              <CategoryBadge
                key={category}
                label={category}
                active={selectedCategory === category}
                onPress={() => setSelectedCategory(category)}
              />
            ))}
          </ScrollView>

          <ScrollView
            horizontal
            showsHorizontalScrollIndicator={false}
            contentContainerStyle={styles.letterRow}
          >
            {letters.map((letter) => {
              const active = selectedLetter === letter;
              return (
                <Pressable
                  key={letter}
                  onPress={() => setSelectedLetter(letter)}
                  style={[styles.letterChip, active && styles.letterChipActive]}
                  accessibilityRole="button"
                  accessibilityState={{ selected: active }}
                >
                  <Text style={[styles.letterText, active && styles.letterTextActive]}>
                    {letter}
                  </Text>
                </Pressable>
              );
            })}
          </ScrollView>

          <View style={styles.metaBar}>
            <Text style={styles.countText}>
              {terms.length === 1 ? '1 term' : `${terms.length} terms`}
            </Text>
            {hasActiveFilters ? (
              <Pressable onPress={resetFilters} accessibilityRole="button">
                <Text style={styles.resetText}>Clear Filters</Text>
              </Pressable>
            ) : null}
          </View>
        </FadeInView>
      }
      renderItem={({ item, index }) => (
        <FadeInView delay={Math.min(index * 45, 220)}>
          <AppCard style={styles.termCard}>
            <View style={styles.termHeader}>
              <Text style={styles.termTitle}>{item.term}</Text>
              <View style={styles.categoryPill}>
                <Text style={styles.categoryText}>{item.category}</Text>
              </View>
            </View>
            <Text style={styles.definition}>{item.definition}</Text>
            <View style={styles.exampleBox}>
              <Ionicons
                name="bulb-outline"
                size={15}
                color={COLORS.secondary}
              />
              <Text style={styles.exampleText}>
                <Text style={styles.exampleLabel}>Example: </Text>
                {item.example}
              </Text>
            </View>
          </AppCard>
        </FadeInView>
      )}
      ListEmptyComponent={
        <EmptyState
          icon="book-outline"
          title="No matching terms"
          message="Try a different keyword, category, or letter filter."
        />
      }
    />
  );
}

const styles = StyleSheet.create({
  chipRow: {
    gap: SPACING.sm,
    paddingTop: SPACING.md,
    paddingBottom: SPACING.sm,
  },
  letterRow: {
    gap: 6,
    paddingBottom: SPACING.md,
  },
  letterChip: {
    minWidth: 34,
    paddingHorizontal: SPACING.sm,
    paddingVertical: 6,
    borderRadius: RADIUS.sm,
    backgroundColor: COLORS.surface,
    borderWidth: 1,
    borderColor: COLORS.border,
    alignItems: 'center',
    justifyContent: 'center',
  },
  letterChipActive: {
    backgroundColor: COLORS.secondary,
    borderColor: COLORS.secondary,
  },
  letterText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.primary,
  },
  letterTextActive: {
    color: COLORS.surface,
  },
  metaBar: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    marginBottom: SPACING.sm,
  },
  countText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '600',
    color: COLORS.textMuted,
    textTransform: 'uppercase',
    letterSpacing: 0.6,
  },
  resetText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.secondary,
  },
  termCard: {
    marginBottom: SPACING.sm + 4,
  },
  termHeader: {
    flexDirection: 'row',
    alignItems: 'flex-start',
    justifyContent: 'space-between',
    gap: SPACING.sm,
    marginBottom: SPACING.xs + 2,
  },
  termTitle: {
    flex: 1,
    fontSize: FONT_SIZES.md,
    fontWeight: '700',
    color: COLORS.primary,
  },
  categoryPill: {
    backgroundColor: COLORS.skySoft,
    borderRadius: RADIUS.pill,
    borderWidth: 1,
    borderColor: COLORS.skyBorder,
    paddingHorizontal: SPACING.sm + 2,
    paddingVertical: 3,
  },
  categoryText: {
    fontSize: 10,
    fontWeight: '700',
    color: COLORS.secondary,
    textTransform: 'uppercase',
    letterSpacing: 0.4,
  },
  definition: {
    fontSize: FONT_SIZES.sm,
    color: COLORS.textSecondary,
    lineHeight: 21,
  },
  exampleBox: {
    marginTop: SPACING.sm + 2,
    flexDirection: 'row',
    alignItems: 'flex-start',
    gap: 6,
    backgroundColor: COLORS.skySoft,
    borderRadius: RADIUS.sm,
    padding: SPACING.sm + 2,
  },
  exampleLabel: {
    fontWeight: '700',
    color: COLORS.primary,
  },
  exampleText: {
    flex: 1,
    fontSize: FONT_SIZES.xs,
    color: COLORS.textPrimary,
    lineHeight: 18,
  },
});
