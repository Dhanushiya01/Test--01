import { useMemo, useState } from 'react';
import { bookmarksStorage } from '../services';
import { BookmarkItem } from '../types';
import { matchesQuery } from '../utilities/formatters';

export function useBookmarks() {
  const [bookmarks, setBookmarks] = useState<BookmarkItem[]>(() =>
    bookmarksStorage.load(),
  );
  const [searchQuery, setSearchQuery] = useState('');

  const persist = (next: BookmarkItem[]) => {
    setBookmarks(next);
    bookmarksStorage.save(next);
  };

  const isBookmarked = (id: string) => bookmarks.some((item) => item.id === id);

  const addBookmark = (item: BookmarkItem) => {
    if (isBookmarked(item.id)) {
      return;
    }
    persist([item, ...bookmarks]);
  };

  const removeBookmark = (id: string) => {
    persist(bookmarks.filter((item) => item.id !== id));
  };

  const toggleBookmark = (item: BookmarkItem) => {
    if (isBookmarked(item.id)) {
      removeBookmark(item.id);
    } else {
      addBookmark(item);
    }
  };

  const filteredBookmarks = useMemo(
    () =>
      bookmarks.filter(
        (item) =>
          matchesQuery(item.title, searchQuery) ||
          matchesQuery(item.subtitle, searchQuery) ||
          matchesQuery(item.type, searchQuery),
      ),
    [bookmarks, searchQuery],
  );

  return {
    bookmarks,
    filteredBookmarks,
    searchQuery,
    setSearchQuery,
    isBookmarked,
    addBookmark,
    removeBookmark,
    toggleBookmark,
  };
}
