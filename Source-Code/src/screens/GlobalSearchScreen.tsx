import React from 'react';
import { FlatList, Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import { useNavigation } from '@react-navigation/native';
import { NativeStackNavigationProp } from '@react-navigation/native-stack';
import { Ionicons } from '@expo/vector-icons';
import {
  AppCard,
  CategoryBadge,
  EmptyState,
  FadeInView,
  IconBadge,
  SearchBar,
} from '../components';
import { COLORS, FONT_SIZES, RADIUS, SPACING } from '../constants/theme';
import { useGlobalSearch } from '../hooks';
import {
  awarenessCategoriesService,
  legalTopicsService,
  studentResponsibilitiesService,
  studentRightsService,
} from '../services';
import { commonStyles } from '../styles';
import { RootStackParamList, SearchResultItem, SearchResultType } from '../types';

type GlobalSearchNavProp = NativeStackNavigationProp<
  RootStackParamList,
  'GlobalSearch'
>;

const TYPE_ICONS: Record<SearchResultType, keyof typeof Ionicons.glyphMap> = {
  Topic: 'shield-checkmark-outline',
  Right: 'school-outline',
  Responsibility: 'checkmark-done-circle-outline',
  Term: 'book-outline',
  Resource: 'folder-open-outline',
};

export function GlobalSearchScreen() {
  const navigation = useNavigation<GlobalSearchNavProp>();
  const {
    query,
    setQuery,
    selectedType,
    setSelectedType,
    filterTypes,
    suggestions,
    recentSearches,
    applySearch,
    clearRecentSearches,
    results,
  } = useGlobalSearch();

  const handleOpenResult = (item: SearchResultItem) => {
    applySearch(item.title);
    switch (item.type) {
      case 'Topic': {
        const topic = legalTopicsService.getTopicById(item.targetId);
        if (topic) navigation.navigate('TopicDetail', { topic });
        break;
      }
      case 'Right': {
        const right = studentRightsService.getById(item.targetId);
        if (right) navigation.navigate('StudentRightDetail', { right });
        break;
      }
      case 'Responsibility': {
        const responsibility = studentResponsibilitiesService.getById(item.targetId);
        if (responsibility) {
          navigation.navigate('StudentResponsibilityDetail', { responsibility });
        }
        break;
      }
      case 'Term':
        navigation.navigate('LegalDictionary');
        break;
      case 'Resource': {
        const category = awarenessCategoriesService.getById(item.targetId);
        if (category) navigation.navigate('CategoryDetail', { category });
        break;
      }
    }
  };

  return (
    <FlatList
      style={commonStyles.safeArea}
      data={results}
      keyExtractor={(item) => item.id}
      contentContainerStyle={commonStyles.screenContainer}
      showsVerticalScrollIndicator={false}
      ListHeaderComponent={
        <FadeInView>
          <SearchBar
            value={query}
            onChangeText={setQuery}
            placeholder="Search topics, rights, terms, resources..."
          />

          <ScrollView
            horizontal
            showsHorizontalScrollIndicator={false}
            contentContainerStyle={styles.filterRow}
          >
            {filterTypes.map((type) => (
              <CategoryBadge
                key={type}
                label={type}
                active={selectedType === type}
                onPress={() => setSelectedType(type)}
              />
            ))}
          </ScrollView>

          {query.trim().length === 0 ? (
            <View style={styles.discoveryWrap}>
              {recentSearches.length > 0 ? (
                <View style={styles.sectionBlock}>
                  <View style={styles.sectionHeader}>
                    <Text style={styles.sectionLabel}>Recent Searches</Text>
                    <Pressable onPress={clearRecentSearches}>
                      <Text style={styles.clearText}>Clear</Text>
                    </Pressable>
                  </View>
                  <View style={styles.chipsWrap}>
                    {recentSearches.map((term) => (
                      <Pressable
                        key={term}
                        style={styles.recentChip}
                        onPress={() => applySearch(term)}
                      >
                        <Ionicons
                          name="time-outline"
                          size={14}
                          color={COLORS.textMuted}
                        />
                        <Text style={styles.recentText}>{term}</Text>
                      </Pressable>
                    ))}
                  </View>
                </View>
              ) : null}

              <View style={styles.sectionBlock}>
                <Text style={styles.sectionLabel}>Popular Suggestions</Text>
                <View style={styles.chipsWrap}>
                  {suggestions.map((suggestion) => (
                    <Pressable
                      key={suggestion}
                      style={styles.suggestionChip}
                      onPress={() => applySearch(suggestion)}
                    >
                      <Text style={styles.suggestionText}>{suggestion}</Text>
                    </Pressable>
                  ))}
                </View>
              </View>
            </View>
          ) : null}

          <Text style={styles.resultCount}>
            {results.length === 1 ? '1 result' : `${results.length} results`}
          </Text>
        </FadeInView>
      }
      renderItem={({ item, index }) => (
        <FadeInView delay={Math.min(index * 40, 200)}>
          <Pressable
            onPress={() => handleOpenResult(item)}
            accessibilityRole="button"
          >
            <AppCard style={styles.resultCard}>
              <IconBadge
                name={TYPE_ICONS[item.type]}
                size={20}
                containerSize={42}
              />
              <View style={styles.resultContent}>
                <View style={styles.badgeRow}>
                  <Text style={styles.typeLabel}>{item.type}</Text>
                  <Text style={styles.categoryLabel}>{item.category}</Text>
                </View>
                <Text style={styles.resultTitle}>{item.title}</Text>
                <Text style={styles.resultSubtitle} numberOfLines={2}>
                  {item.subtitle}
                </Text>
              </View>
              <Ionicons
                name="chevron-forward"
                size={18}
                color={COLORS.primary}
              />
            </AppCard>
          </Pressable>
        </FadeInView>
      )}
      ListEmptyComponent={
        <EmptyState
          icon="search-outline"
          title="No results found"
          message="Try a different keyword or switch the category filter to All."
        />
      }
    />
  );
}

const styles = StyleSheet.create({
  filterRow: {
    gap: SPACING.sm,
    paddingVertical: SPACING.md,
  },
  discoveryWrap: {
    marginBottom: SPACING.sm,
  },
  sectionBlock: {
    marginBottom: SPACING.md,
  },
  sectionHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    marginBottom: SPACING.xs + 2,
  },
  sectionLabel: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.primary,
    textTransform: 'uppercase',
    letterSpacing: 0.6,
    marginBottom: SPACING.xs + 2,
  },
  clearText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '700',
    color: COLORS.secondary,
  },
  chipsWrap: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: SPACING.sm,
  },
  recentChip: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 5,
    backgroundColor: COLORS.surface,
    borderWidth: 1,
    borderColor: COLORS.border,
    borderRadius: RADIUS.pill,
    paddingHorizontal: SPACING.sm + 4,
    paddingVertical: 6,
  },
  recentText: {
    fontSize: FONT_SIZES.xs,
    color: COLORS.textSecondary,
    fontWeight: '600',
  },
  suggestionChip: {
    backgroundColor: COLORS.skySoft,
    borderWidth: 1,
    borderColor: COLORS.skyBorder,
    borderRadius: RADIUS.pill,
    paddingHorizontal: SPACING.sm + 4,
    paddingVertical: 6,
  },
  suggestionText: {
    fontSize: FONT_SIZES.xs,
    color: COLORS.primary,
    fontWeight: '700',
  },
  resultCount: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '600',
    color: COLORS.textMuted,
    textTransform: 'uppercase',
    letterSpacing: 0.6,
    marginBottom: SPACING.sm,
  },
  resultCard: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: SPACING.md,
    marginBottom: SPACING.sm + 4,
  },
  resultContent: {
    flex: 1,
  },
  badgeRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: SPACING.sm,
    marginBottom: 2,
  },
  typeLabel: {
    fontSize: 10,
    fontWeight: '800',
    color: COLORS.secondary,
    textTransform: 'uppercase',
  },
  categoryLabel: {
    fontSize: 10,
    color: COLORS.textMuted,
    fontWeight: '600',
  },
  resultTitle: {
    fontSize: FONT_SIZES.md,
    fontWeight: '700',
    color: COLORS.primary,
  },
  resultSubtitle: {
    marginTop: 2,
    fontSize: FONT_SIZES.xs,
    color: COLORS.textSecondary,
    lineHeight: 18,
  },
});
