import { useMemo, useState } from 'react';
import { legalTopicsService } from '../services';

export function useLegalTopics() {
  const [searchQuery, setSearchQuery] = useState('');
  const [selectedCategory, setSelectedCategory] = useState('All');

  const categories = useMemo(
    () => ['All', ...legalTopicsService.getCategories()],
    [],
  );

  const topics = useMemo(
    () => legalTopicsService.filterTopics(searchQuery, selectedCategory),
    [searchQuery, selectedCategory],
  );

  const resetFilters = () => {
    setSearchQuery('');
    setSelectedCategory('All');
  };

  return {
    topics,
    categories,
    searchQuery,
    setSearchQuery,
    selectedCategory,
    setSelectedCategory,
    resetFilters,
  };
}
