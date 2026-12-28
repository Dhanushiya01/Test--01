import { LEGAL_DICTIONARY } from '../data/legalDictionary';
import { LegalTerm } from '../types';
import { matchesQuery } from '../utilities/formatters';

export const legalDictionaryService = {
  getAllTerms(): LegalTerm[] {
    return [...LEGAL_DICTIONARY].sort((a, b) => a.term.localeCompare(b.term));
  },

  getCategories(): string[] {
    return Array.from(new Set(LEGAL_DICTIONARY.map((item) => item.category))).sort();
  },

  getLetters(): string[] {
    return Array.from(
      new Set(LEGAL_DICTIONARY.map((item) => item.term.charAt(0).toUpperCase())),
    ).sort();
  },

  filterTerms(query: string, category: string, letter: string): LegalTerm[] {
    return this.getAllTerms().filter((item) => {
      const matchesCategory = category === 'All' || item.category === category;
      const matchesLetter =
        letter === 'All' || item.term.charAt(0).toUpperCase() === letter;
      const matchesSearch =
        matchesQuery(item.term, query) ||
        matchesQuery(item.definition, query) ||
        matchesQuery(item.example, query) ||
        matchesQuery(item.category, query);
      return matchesCategory && matchesLetter && matchesSearch;
    });
  },
};
