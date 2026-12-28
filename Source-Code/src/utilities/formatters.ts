export function matchesQuery(value: string, query: string): boolean {
  const normalizedQuery = query.trim().toLowerCase();
  if (!normalizedQuery) {
    return true;
  }
  return value.toLowerCase().includes(normalizedQuery);
}

export function formatTopicCount(count: number): string {
  return count === 1 ? '1 topic' : `${count} topics`;
}
