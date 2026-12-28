import { LEGAL_TOPICS } from '../data/legalTopics';
import { LegalTopic } from '../types';
import { matchesQuery } from '../utilities/formatters';

export const legalTopicsService = {
  getAllTopics(): LegalTopic[] {
    return LEGAL_TOPICS;
  },

  getTopicById(id: string): LegalTopic | undefined {
    return LEGAL_TOPICS.find((topic) => topic.id === id);
  },

  getCategories(): string[] {
    return Array.from(new Set(LEGAL_TOPICS.map((topic) => topic.category)));
  },

  filterTopics(query: string, category?: string): LegalTopic[] {
    return LEGAL_TOPICS.filter((topic) => {
      const matchesCategory = !category || category === 'All' || topic.category === category;
      const matchesSearch =
        matchesQuery(topic.title, query) ||
        matchesQuery(topic.summary, query) ||
        matchesQuery(topic.category, query);
      return matchesCategory && matchesSearch;
    });
  },
};
