import { useMemo, useState } from 'react';
import { legalDictionaryService } from '../services';

export function useLegalDictionary() {
  const [searchQuery, setSearchQuery] = useState('');
  const [selectedCategory, setSelectedCategory] = useState('All');
  const [selectedLetter, setSelectedLetter] = useState('All');

  const categories = useMemo(
    () => ['All', ...legalDictionaryService.getCategories()],
    [],
  );

  const letters = useMemo(
    () => ['All', ...legalDictionaryService.getLetters()],
    [],
  );

  const terms = useMemo(
    () =>
      legalDictionaryService.filterTerms(
        searchQuery,
        selectedCategory,
        selectedLetter,
      ),
    [searchQuery, selectedCategory, selectedLetter],
  );

  const resetFilters = () => {
    setSearchQuery('');
    setSelectedCategory('All');
    setSelectedLetter('All');
  };

  return {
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
  };
}
