# Learna – Legal Awareness

> **Know Your Rights. Build Your Future.**

Learna is a mobile legal awareness application built with **React Native**, **Expo**, and **TypeScript**, designed to make everyday legal knowledge simple, accessible, and engaging for students in India.

---

## Introduction

Many students graduate from school and university without a clear understanding of their fundamental rights, digital safety laws, anti-ragging protections, or everyday responsibilities. **Learna** bridges this gap with bite-sized guides, an interactive 50-question quiz, a daily challenge, a student-friendly legal dictionary, and verified Indian government support resources—all in a clean, accessible mobile interface.

## Problem Statement

- Legal language is often dense, technical, and intimidating for students.
- Awareness of student rights, anti-ragging rules, cyber safety, and campus grievance channels is uneven.
- Existing legal information is scattered across multiple portals without a unified, mobile-first learning experience.

## Proposed Solution

Learna delivers a structured, offline-friendly educational app that presents Indian legal concepts in plain language with practical student examples, real-life scenarios, interactive quizzes, streak tracking, local progress persistence, and direct links to official helplines.

## Objectives

1. Simplify core Indian laws and constitutional rights for students.
2. Promote awareness of both **Student Rights** and **Student Responsibilities**.
3. Encourage daily learning habits through challenges, streaks, and progress tracking.
4. Provide quick access to verified official Indian helplines and grievance portals.
5. Maintain an accessible, responsive, and easy-to-navigate mobile experience.

---

## Features

- **Animated Splash & Onboarding** — Navy and light blue welcome experience with smooth transitions.
- **Home Dashboard** — Welcome header, search bar, daily legal tip, learning progress bar, quiz shortcut, categories, popular topics, recently viewed topics, and quick module links.
- **Student Rights Module** — 6 core rights with definitions, explanations, examples, and practical guidance.
- **Student Responsibilities Module** — 7 everyday responsibilities with explanations and real-life examples.
- **Legal Awareness Categories** — 8 organized categories (Education Rights, Constitutional Rights, Cyber Safety, Anti-Ragging Awareness, Women & Child Safety, Consumer Rights, Privacy Rights, Student Responsibilities) with individual detail screens.
- **Detailed Topic Learning Pages** — Introduction, meaning, important points, student examples, practical situations, key takeaways, related topics, and Indian law source references.
- **Legal Dictionary** — 15 beginner-friendly Indian legal terms with search, category filters, alphabetical filtering, and examples.
- **Interactive Legal Quiz** — 50 multiple-choice questions across 8 categories with 4 options, next/previous navigation, live score, answer explanations, and final results summary.
- **Daily Legal Awareness Challenge** — Daily rotating question, legal fact, streak tracking, and completion status.
- **Bookmark System (Saved Items)** — Save topics, definitions, and materials with search, view, and remove actions persisted locally.
- **Global Search** — Unified search across topics, rights, responsibilities, terms, and resources with suggestions, recent searches, and type filters.
- **User Profile & Learning Progress Dashboard** — Editable name, email, and avatar with validation; stats grid, weekly activity bar chart, achievements, bookmarks preview, and learning history.
- **Settings & Notifications** — Light/Dark mode toggle, reading font size selector (`Small`, `Medium`, `Large`), granular notification toggles (Expo-ready), privacy info, app info, and logout option.
- **Legal Help & Guidance** — Official Indian helplines (`1800-180-5522`, `1930`, `181`, `1098`, `112`, `1915`), portals, campus first steps, and a prominent educational disclaimer.
- **Accessibility & Responsiveness** — Screen-reader labels, hints, `progressbar` roles, minimum `44–48px` touch targets, `hitSlop`, high-contrast palette, controlled font scaling, centered `maxWidth: 720` layout container, and Android status bar/keyboard configuration (`#0F2A4A`, `pan`).

---

## Technology Stack

| Layer | Technology |
| --- | --- |
| Framework | React Native (`0.76.5`) with Expo (`~52.0.0`) |
| Language | TypeScript (`^5.3.3`, strict mode) |
| Navigation | React Navigation v7 (`native-stack`, `bottom-tabs`) |
| Icons | `@expo/vector-icons` (`Ionicons`) |
| Testing | Node.js built-in test runner (`node:test` + `node:assert/strict`) |
| Persistence | Local storage (`localStorage` on web with safe in-memory fallback on native) |

---

## Application Architecture

Learna follows a clean, layered architecture that separates UI, state, business logic, and data:

- **`screens/`** — Screen-level layouts wired to hooks and navigation.
- **`components/`** — Reusable, accessible UI building blocks (`AppCard`, `CategoryBadge`, `EmptyState`, `FadeInView`, `IconBadge`, `PrimaryButton`, `ProgressBar`, `ScreenHeader`, `SearchBar`, `TopicCard`).
- **`navigation/`** — Centralized `AppNavigator` with bottom tabs (`MainTabs`) and stack routes.
- **`services/`** — Data access, search indexing, notifications, and local storage abstractions.
- **`data/`** — Curated Indian legal awareness datasets, 50-question quiz bank, dictionary terms, and verified helplines.
- **`hooks/`** — Stateful feature hooks (`useDashboard`, `useLegalTopics`, `useLegalDictionary`, `useQuiz`, `useDailyChallenge`, `useLearningProgress`, `useBookmarks`, `useGlobalSearch`, `useUserProfile`, `useSettings`).
- **`constants/`** — Design tokens (`theme.ts`) and accessibility constants (`accessibility.ts`).
- **`styles/`** — Shared `StyleSheet` rules (`commonStyles.ts`).
- **`types/`** — Shared TypeScript types and navigation param lists.
- **`utilities/`** — Pure helper functions (`formatters.ts`).

---

## Folder Structure

```text
Source-Code/
├── App.tsx
├── app.json
├── babel.config.js
├── package.json
├── tsconfig.json
├── assets/
└── src/
    ├── __tests__/
    │   └── learna.test.ts
    ├── components/
    ├── constants/
    │   ├── accessibility.ts
    │   └── theme.ts
    ├── data/
    │   ├── awarenessCategories.ts
    │   ├── dailyChallenges.ts
    │   ├── legalDictionary.ts
    │   ├── legalHelpResources.ts
    │   ├── legalTopics.ts
    │   ├── quizQuestions.ts
    │   ├── studentResponsibilities.ts
    │   └── studentRights.ts
    ├── hooks/
    ├── navigation/
    │   └── AppNavigator.tsx
    ├── screens/
    ├── services/
    ├── styles/
    ├── types/
    └── utilities/
```

---

## Installation Instructions

1. **Navigate to the app folder:**
   ```powershell
   cd Source-Code
   ```
2. **Install dependencies:**
   ```powershell
   npm install
   ```
3. **Add visual assets (optional for local dev, required for store builds):**
   Place `icon.png`, `adaptive-icon.png`, `splash-icon.png`, and `favicon.png` inside `Source-Code/assets/`.

## How to Run the App

```powershell
npx expo start          # Start Expo dev server
npm run android         # Launch on Android emulator / device
npm run ios             # Launch on iOS simulator / device
npm run web             # Launch in a web browser
npm run typecheck       # Run TypeScript type checking (tsc --noEmit)
npm test                # Run unit tests via Node.js test runner
```

---

## Screenshots

| Screen | Preview |
| --- | --- |
| Splash Screen | `assets/screenshots/splash.png` *(placeholder)* |
| Home Dashboard | `assets/screenshots/home.png` *(placeholder)* |
| Student Rights | `assets/screenshots/student-rights.png` *(placeholder)* |
| Legal Dictionary | `assets/screenshots/dictionary.png` *(placeholder)* |
| Legal Quiz | `assets/screenshots/quiz.png` *(placeholder)* |
| Learning Progress | `assets/screenshots/progress.png` *(placeholder)* |
| Settings | `assets/screenshots/settings.png` *(placeholder)* |

---

## Testing Information

Unit tests live in `src/__tests__/learna.test.ts` and run with Node's built-in test runner:

```powershell
npm test
```

Current test coverage verifies:
- Search matching and topic count formatting utilities.
- All 50 quiz questions (unique IDs, 4 options, valid `correctIndex`, explanations, and categories).
- Daily challenges structure and legal facts.
- Presence of verified official Indian helplines (`1800-180-5522`, `1930`, `112`).

---

## Future Enhancements

- Persist data on native iOS/Android using `@react-native-async-storage/async-storage`.
- Connect `notificationService.ts` directly to `expo-notifications` for scheduled local alerts.
- Apply `themeMode` and `fontSize` globally via a React Context provider.
- Add Hindi and regional Indian language support.
- Expand quiz bank and add downloadable PDF study guides.

---

## Contribution Guidelines

Contributions are welcome! Please see [CONTRIBUTING.md](./CONTRIBUTING.md) for branch naming, commit message conventions, and testing expectations before opening a pull request.

## GitHub Repository Information

- **Repository:** Local Git repository (`Common-Template`, branch `main`) — add your GitHub remote URL here when published.
- **Educational Disclaimer:** Learna provides general legal awareness for educational purposes only and is **not** a substitute for professional legal advice.

## License

This project is released under the **MIT License**. See [LICENSE](./LICENSE) for details.
