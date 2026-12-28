# Contributing to Learna – Legal Awareness

Thank you for helping make legal awareness more accessible for students in India!

## How to Contribute

1. Fork or branch from `main` using a descriptive branch name (e.g., `feat/new-topic`, `fix/quiz-typo`).
2. Follow existing naming conventions:
   - Screens & Components: `PascalCase`
   - Hooks: `camelCase` prefixed with `use`
   - Services, Styles & Utilities: `camelCase`
3. Keep legal content accurate, beginner-friendly, and supported by official Indian legal references.
4. Use `import type` when importing TypeScript types into data modules.
5. Run `npm test` and `npm run typecheck` before submitting changes.
6. Write clear, meaningful Git commit messages.

## Pull Request Checklist

- [ ] Changes follow the layered `src/` architecture.
- [ ] New UI elements include accessible labels and minimum touch targets.
- [ ] Unit tests pass (`npm test`).
- [ ] README updated if adding new features or scripts.
