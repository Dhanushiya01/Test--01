# Learna – Legal Awareness

A scalable **React Native + Expo (TypeScript)** mobile application designed to make everyday legal awareness clear, simple, and accessible.

## Project Structure

```text
Source-Code/
├── App.tsx                     # Root entry point (SafeAreaProvider, NavigationContainer)
├── app.json                    # Expo app configuration & metadata
├── babel.config.js             # Babel configuration for Expo
├── package.json                # Dependencies and npm scripts
├── tsconfig.json               # Strict TypeScript configuration
├── assets/                     # App icons, splash screens, and static media
└── src/
    ├── components/             # Reusable UI components
    │   ├── CategoryBadge.tsx
    │   ├── EmptyState.tsx
    │   ├── PrimaryButton.tsx
    │   ├── ScreenHeader.tsx
    │   ├── SearchBar.tsx
    │   ├── TopicCard.tsx
    │   └── index.ts
    ├── constants/              # Design tokens and static app constants
    │   └── theme.ts
    ├── data/                   # Local seed data and static datasets
    │   └── legalTopics.ts
    ├── hooks/                  # Custom React hooks
    │   ├── useLegalTopics.ts
    │   └── index.ts
    ├── navigation/             # Stack and bottom-tab navigators
    │   └── AppNavigator.tsx
    ├── screens/                # Screen-level components
    │   ├── HomeScreen.tsx
    │   ├── ProfileScreen.tsx
    │   ├── QuizScreen.tsx
    │   ├── TopicDetailScreen.tsx
    │   └── TopicsScreen.tsx
    ├── services/               # Data access & business logic layer
    │   ├── legalTopicsService.ts
    │   └── index.ts
    ├── styles/                 # Shared StyleSheet definitions
    │   ├── commonStyles.ts
    │   └── index.ts
    ├── types/                  # Shared TypeScript types and navigation params
    │   └── index.ts
    └── utilities/              # Pure helper and formatting functions
        ├── formatters.ts
        └── index.ts
```

## Architecture & Layer Responsibilities

- **`screens/`**: Compose layouts and connect UI components to hooks and navigation. Keep business logic out of screens.
- **`components/`**: Small, reusable, accessible UI building blocks with typed props.
- **`navigation/`**: Centralized React Navigation setup (`MainTabs` bottom tabs + `TopicDetail` stack screen).
- **`services/`**: Abstracts data retrieval and filtering (`legalTopicsService`) so local data can later be replaced by a REST/GraphQL API with minimal refactoring.
- **`data/`**: Static starter datasets used by services before a backend is attached.
- **`hooks/`**: Reusable stateful logic (e.g., `useLegalTopics` for search and category filtering).
- **`styles/`**: Shared `StyleSheet` rules built from `constants/theme.ts`.
- **`utilities/`**: Stateless helper functions (e.g., `matchesQuery`, `formatTopicCount`).
- **`assets/`**: Production app icons, splash screens, and images.

## Naming Conventions

- **Screens & Components**: `PascalCase` (e.g., `HomeScreen.tsx`, `TopicCard.tsx`).
- **Hooks**: `camelCase` prefixed with `use` (e.g., `useLegalTopics.ts`).
- **Services, Styles & Utilities**: `camelCase` (e.g., `legalTopicsService.ts`, `commonStyles.ts`, `formatters.ts`).
- **Barrel Exports**: Each shared folder exports its public API through `index.ts`.
- **Types**: `PascalCase` type aliases and navigation param lists in `src/types/index.ts`.

## Getting Started

```powershell
cd Source-Code
npm install
npx expo start
```

Available scripts:

- `npm start` — Start the Expo dev server
- `npm run android` — Launch on Android emulator/device
- `npm run ios` — Launch on iOS simulator/device
- `npm run web` — Launch in the browser
- `npm run typecheck` — Run TypeScript type checking (`tsc --noEmit`)
