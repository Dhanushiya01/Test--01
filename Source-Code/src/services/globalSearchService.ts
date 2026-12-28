import { AWARENESS_CATEGORIES } from '../data/awarenessCategories';
import { LEGAL_DICTIONARY } from '../data/legalDictionary';
import { LEGAL_TOPICS } from '../data/legalTopics';
import { STUDENT_RESPONSIBILITIES } from '../data/studentResponsibilities';
import { STUDENT_RIGHTS } from '../data/studentRights';
import { SearchResultItem, SearchResultType } from '../types';
import { matchesQuery } from '../utilities/formatters';

export const SEARCH_SUGGESTIONS = [
  'Article 21A',
  'Anti-Ragging',
  'Cyber Safety',
  'Privacy',
  'Consumer',
  'Academic Integrity',
  'RTI',
  'FIR',
] as const;

export const SEARCH_FILTER_TYPES: ('All' | SearchResultType)[] = [
  'All',
  'Topic',
  'Right',
  'Responsibility',
  'Term',
  'Resource',
];

function buildSearchIndex(): SearchResultItem[] {
  const topics: SearchResultItem[] = LEGAL_TOPICS.map((item) => ({
    id: `topic-${item.id}`,
    title: item.title,
    subtitle: item.summary,
    type: 'Topic',
    category: item.category,
    targetId: item.id,
  }));

  const rights: SearchResultItem[] = STUDENT_RIGHTS.map((item) => ({
    id: `right-${item.id}`,
    title: item.title,
    subtitle: item.subtitle,
    type: 'Right',
    category: 'Student Rights',
    targetId: item.id,
  }));

  const responsibilities: SearchResultItem[] = STUDENT_RESPONSIBILITIES.map(
    (item) => ({
      id: `resp-${item.id}`,
      title: item.title,
      subtitle: item.subtitle,
      type: 'Responsibility',
      category: 'Student Responsibilities',
      targetId: item.id,
    }),
  );

  const terms: SearchResultItem[] = LEGAL_DICTIONARY.map((item) => ({
    id: `term-${item.id}`,
    title: item.term,
    subtitle: item.definition,
    type: 'Term',
    category: item.category,
    targetId: item.id,
  }));

  const resources: SearchResultItem[] = AWARENESS_CATEGORIES.map((item) => ({
    id: `res-${item.id}`,
    title: item.title,
    subtitle: item.summary,
    type: 'Resource',
    category: 'Awareness Category',
    targetId: item.id,
  }));

  return [...topics, ...rights, ...responsibilities, ...terms, ...resources];
}

const SEARCH_INDEX = buildSearchIndex();

export const globalSearchService = {
  search(query: string, typeFilter: 'All' | SearchResultType): SearchResultItem[] {
    const trimmed = query.trim();
    const filtered = SEARCH_INDEX.filter((item) => {
      const matchesType = typeFilter === 'All' || item.type === typeFilter;
      const matchesText =
        !trimmed ||
        matchesQuery(item.title, trimmed) ||
        matchesQuery(item.subtitle, trimmed) ||
        matchesQuery(item.category, trimmed);
      return matchesType && matchesText;
    });

    if (!trimmed) {
      return filtered;
    }

    const lower = trimmed.toLowerCase();
    return filtered.sort((a, b) => {
      const aStarts = a.title.toLowerCase().startsWith(lower) ? 1 : 0;
      const bStarts = b.title.toLowerCase().startsWith(lower) ? 1 : 0;
      return bStarts - aStarts;
    });
  },
};
