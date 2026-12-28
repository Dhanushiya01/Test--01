import { AWARENESS_CATEGORIES } from '../data/awarenessCategories';
import { AwarenessCategory } from '../types';

export const awarenessCategoriesService = {
  getAll(): AwarenessCategory[] {
    return AWARENESS_CATEGORIES;
  },

  getById(id: string): AwarenessCategory | undefined {
    return AWARENESS_CATEGORIES.find((item) => item.id === id);
  },
};
