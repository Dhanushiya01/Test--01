import React from 'react';
import { FlatList, StyleSheet } from 'react-native';
import { useNavigation } from '@react-navigation/native';
import { NativeStackNavigationProp } from '@react-navigation/native-stack';
import { SafeAreaView } from 'react-native-safe-area-context';
import { ScreenHeader, TopicCard } from '../components';
import { COLORS, SPACING } from '../constants/theme';
import { LEGAL_TOPICS } from '../data/legalTopics';
import { RootStackParamList } from '../types';

type TopicsNavProp = NativeStackNavigationProp<RootStackParamList>;

export function TopicsScreen() {
  const navigation = useNavigation<TopicsNavProp>();

  return (
    <SafeAreaView style={styles.safeArea} edges={['top']}>
      <FlatList
        data={LEGAL_TOPICS}
        keyExtractor={(item) => item.id}
        contentContainerStyle={styles.container}
        ListHeaderComponent={
          <ScreenHeader
            title="Legal Topics"
            subtitle="Browse essential guides covering everyday rights and responsibilities."
          />
        }
        renderItem={({ item }) => (
          <TopicCard
            topic={item}
            onPress={() => navigation.navigate('TopicDetail', { topic: item })}
          />
        )}
      />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  safeArea: {
    flex: 1,
    backgroundColor: COLORS.background,
  },
  container: {
    padding: SPACING.md,
    paddingBottom: SPACING.xl,
  },
});
