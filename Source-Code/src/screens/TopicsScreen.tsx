import React from 'react';
import { FlatList, ScrollView, StyleSheet, Text, View } from 'react-native';
import { useNavigation } from '@react-navigation/native';
import { NativeStackNavigationProp } from '@react-navigation/native-stack';
import { SafeAreaView } from 'react-native-safe-area-context';
import {
  CategoryBadge,
  EmptyState,
  FadeInView,
  ScreenHeader,
  SearchBar,
  TopicCard,
} from '../components';
import { COLORS, FONT_SIZES, SPACING } from '../constants/theme';
import { useLegalTopics } from '../hooks';
import { commonStyles } from '../styles';
import { RootStackParamList } from '../types';
import { formatTopicCount } from '../utilities';

type TopicsNavProp = NativeStackNavigationProp<RootStackParamList>;

export function TopicsScreen() {
  const navigation = useNavigation<TopicsNavProp>();
  const {
    topics,
    categories,
    searchQuery,
    setSearchQuery,
    selectedCategory,
    setSelectedCategory,
  } = useLegalTopics();

  return (
    <SafeAreaView style={commonStyles.safeArea} edges={['top']}>
      <FlatList
        data={topics}
        keyExtractor={(item) => item.id}
        contentContainerStyle={commonStyles.screenContainer}
        showsVerticalScrollIndicator={false}
        ListHeaderComponent={
          <FadeInView>
            <ScreenHeader
              title="Legal Topics"
              subtitle="Browse essential guides covering everyday rights and responsibilities."
            />
            <SearchBar value={searchQuery} onChangeText={setSearchQuery} />
            <ScrollView
              horizontal
              showsHorizontalScrollIndicator={false}
              contentContainerStyle={styles.filterRow}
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
            <View style={styles.resultRow}>
              <Text style={styles.resultText}>{formatTopicCount(topics.length)}</Text>
            </View>
          </FadeInView>
        }
        renderItem={({ item, index }) => (
          <FadeInView delay={Math.min(index * 60, 240)}>
            <TopicCard
              topic={item}
              onPress={() => navigation.navigate('TopicDetail', { topic: item })}
            />
          </FadeInView>
        )}
        ListEmptyComponent={
          <EmptyState
            title="No topics found"
            message="Try adjusting your search query or selecting another legal category."
          />
        }
      />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  filterRow: {
    gap: SPACING.sm,
    paddingVertical: SPACING.md,
  },
  resultRow: {
    marginBottom: SPACING.sm,
  },
  resultText: {
    fontSize: FONT_SIZES.xs,
    fontWeight: '600',
    color: COLORS.textMuted,
    textTransform: 'uppercase',
    letterSpacing: 0.6,
  },
});
