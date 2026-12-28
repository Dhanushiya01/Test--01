import { BookmarkItem } from '../types';

const STORAGE_KEY = 'learna_bookmarks_v1';

export const DEFAULT_BOOKMARKS: BookmarkItem[] = [
  {
    id: 'fundamental-rights',
    title: 'Fundamental Rights',
    subtitle: 'Core freedoms and protections guaranteed to every citizen of India.',
    type: 'topic',
    savedAt: 'Today',
  },
  {
    id: 'article-21a',
    title: 'Article 21A (Right to Education)',
    subtitle: 'Free and compulsory education for children aged 6 to 14 years.',
    type: 'definition',
    savedAt: 'Today',
  },
  {
    id: 'cyber-law',
    title: 'Cyber Law & Online Safety',
    subtitle: 'Protect your identity, privacy, and data in the digital world.',
    type: 'material',
    savedAt: 'Yesterday',
  },
];

let memoryBookmarks: BookmarkItem[] = [...DEFAULT_BOOKMARKS];

export const bookmarksStorage = {
  load(): BookmarkItem[] {
    try {
      if (typeof globalThis !== 'undefined' && 'localStorage' in globalThis) {
        const raw = globalThis.localStorage?.getItem(STORAGE_KEY);
        if (raw) {
          return JSON.parse(raw) as BookmarkItem[];
        }
      }
    } catch {
      // Fallback to in-memory store
    }
    return memoryBookmarks;
  },

  save(items: BookmarkItem[]): void {
    memoryBookmarks = items;
    try {
      if (typeof globalThis !== 'undefined' && 'localStorage' in globalThis) {
        globalThis.localStorage?.setItem(STORAGE_KEY, JSON.stringify(items));
      }
    } catch {
      // Ignore storage errors in restricted environments
    }
  },
};
