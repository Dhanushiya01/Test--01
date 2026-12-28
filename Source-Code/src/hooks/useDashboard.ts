import { useMemo, useState } from 'react';
import { legalTopicsService } from '../services';
import { LegalTopic } from '../types';

export function useDashboard() {
  const allTopics = useMemo(() => legalTopicsService.getAllTopics(), []);
  const categories = useMemo(
    () => ['All', ...legalTopicsService.getCategories()],
    [],
  );

  const [searchQuery, setSearchQuery] = useState('');
  const [selectedCategory, setSelectedCategory] = useState('All');
  const [recentlyViewed, setRecentlyViewed] = useState<LegalTopic[]>(() =>
    allTopics.slice(0, 2),
  );

  const popularTopics = useMemo(
    () => legalTopicsService.filterTopics(searchQuery, selectedCategory),
    [searchQuery, selectedCategory],
  );

  const recordTopicView = (topic: LegalTopic) => {
    setRecentlyViewed((prev) => {
      const deduped = prev.filter((item) => item.id !== topic.id);
      return [topic, ...deduped].slice(0, 4);
    });
  };

  const progressRatio = allTopics.length
    ? recentlyViewed.length / allTopics.length
    : 0;

  return {
    allTopics,
    categories,
    searchQuery,
    setSearchQuery,
    selectedCategory,
    setSelectedCategory,
    popularTopics,
    recentlyViewed,
    recordTopicView,
    progressRatio,
  };
}
