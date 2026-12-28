import { useMemo, useState } from 'react';
import {
  globalSearchService,
  SEARCH_FILTER_TYPES,
  SEARCH_SUGGESTIONS,
} from '../services/globalSearchService';
import { SearchResultType } from '../types';

export function useGlobalSearch() {
  const [query, setQuery] = useState('');
  const [selectedType, setSelectedType] = useState<'All' | SearchResultType>('All');
  const [recentSearches, setRecentSearches] = useState<string[]>([
    'Fundamental Rights',
    'Anti-Ragging',
  ]);

  const results = useMemo(
    () => globalSearchService.search(query, selectedType),
    [query, selectedType],
  );

  const applySearch = (term: string) => {
    const clean = term.trim();
    setQuery(term);
    if (!clean) {
      return;
    }
    setRecentSearches((prev) => {
      const next = [clean, ...prev.filter((item) => item.toLowerCase() !== clean.toLowerCase())];
      return next.slice(0, 6);
    });
  };

  const clearRecentSearches = () => {
    setRecentSearches([]);
  };

  return {
    query,
    setQuery,
    selectedType,
    setSelectedType,
    filterTypes: SEARCH_FILTER_TYPES,
    suggestions: SEARCH_SUGGESTIONS,
    recentSearches,
    applySearch,
    clearRecentSearches,
    results,
  };
}
