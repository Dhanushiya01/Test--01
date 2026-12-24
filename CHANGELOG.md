# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [6b5bcdb] - 2026-12-24 21:25:30 IST

- **Progression**: `0f8e7a7` --> `6b5bcdb`
- **Old Commit Hash**: `0f8e7a7`
- **New Commit Hash**: `6b5bcdb`
- **Timestamp (IST)**: `2026-12-24 21:25:30 IST`
- **Commit Message**: `feat: complete quizzes, persistent progress, expanded categories and reference`

### Progression Summary
Added a 3-set, 18-question interactive quiz bank with instant feedback, explanations, answer review, retake and best-score tracking wired into AppShell with official source citations.
Added `LearningProgressStore` / `SharedPreferencesProgressStore` for persistent bookmarks, completed topics, quiz results, search history (max 8) and theme mode, with JSON encode/decode helpers and in-memory fallback for tests.
Expanded categories to 10 (first 8 matching the requested focus areas plus preserved Women Safety and Anti-Ragging) and topics to 34 across consumer rights, workplace rights, cyber safety, education laws, women and child rights and legal aid; expanded verified official sources to 21 and added `LegalDetailExtras.glossaryEntries`.
Enhanced Home with a daily legal awareness tip, search bar and Continue learning section; Search with recent-search history, related-topic chips and expanded suggestions; Topic Detail with remedies, related topics, official references and a completion button; Profile with recent searches and dynamic focus-area count; replaced the Reference placeholder with verified official sources and searchable-by-tab legal glossary.
Updated existing tests and added unit/widget tests for quizzes, progress JSON persistence and storage, search history, topic detail sources/remedies and the Reference screen.

### Keylogger Report
Not included: no keylogger was run and no captured keystrokes were used for this session.

### Verification
`flutter analyze` and `flutter test` blocked: `The system cannot find the path specified.` / `Flutter SDK installation appears corrupted: expected to find the directory C:\Users\User\flutter\packages\flutter_tools but it does not exist! Please go to https://flutter.dev/setup for instructions on how to re-install Flutter.` (`ANALYZE_EXIT=1`, `TEST_EXIT=1`); `dart.exe --version`: `Dart SDK version: 3.14.4 (stable) (Tue Dec 15 00:00:34 2026 -0800) on "windows_x64"`, `DART_EXIT=0`. Static balance checks passed for all 28 modified/new Dart files (`Balance check done`, `BALANCE_EXIT=0`); screenshot not captured.

---

## [0b39d89] - 2026-12-24 20:51:28 IST

- **Progression**: `8b2bd6b` --> `0b39d89`
- **Old Commit Hash**: `8b2bd6b`
- **New Commit Hash**: `0b39d89`
- **Timestamp (IST)**: `2026-12-24 20:51:28 IST`
- **Commit Message**: `feat(content): add Fundamental Rights and Student Responsibilities modules`

### Progression Summary
Added an 8-article Fundamental Rights module covering Articles 14, 15, 16, 19, 21, 21A, 25 and 32 with simple definitions, everyday examples, who is protected and bound, explicit constitutional limits, and verified official references including Maneka Gandhi (1978), Association for Democratic Reforms (2024) and Satender Kumar Antil (2022).
Added a 7-chapter Student Responsibilities module covering discipline, respect, academic integrity, attendance, campus safety, respect for others and responsible technology use, with practical student-life examples, steps, scope and limits, and verified official sources including UGC Academic Integrity Regulations 2018, UGC Student Grievance Regulations 2023 and the Information Technology Act 2000.
Wired both modules into Home and Profile entry points and AppShell navigation, expanded the official source registry to 18 verified sources, and added unit and widget tests for both modules.

### Keylogger Report
Not included: no keylogger was run and no captured keystrokes were used for this session.

### Verification
`flutter analyze` and `flutter test` blocked: `The system cannot find the path specified.` / `Flutter SDK installation appears corrupted: expected to find the directory C:\Users\User\flutter\packages\flutter_tools but it does not exist!` (`ANALYZE_EXIT=1`, `TEST_EXIT=1`); `dart.exe --version`: `Dart SDK version: 3.14.4 (stable) (Tue Dec 15 00:00:34 2026 -0800) on "windows_x64"`, `DART_EXIT=0`. Static balance checks passed for all 9 modified/new Dart files (`Balance check done`, `BALANCE_EXIT=0`); screenshot not captured.

---

## [541ffb9] - 2026-12-24 13:14:42 IST

- **Progression**: `e919fc7` --> `541ffb9`
- **Old Commit Hash**: `f6d5391`
- **New Commit Hash**: `541ffb9`
- **Timestamp (IST)**: `2026-12-24 13:14:42 IST`
- **Commit Message**: `feat(search): add live legal search with suggestions and definitions`

### Progression Summary
Built the Home Dashboard with welcome hero, learning progress card, quick navigation, featured and recently viewed topics backed by in-memory LearningProgress state in AppShell.
Added eight Legal Categories (Student Rights, Fundamental Rights, Education Rights, Child Protection, Women Safety, Cyber Safety, Anti-Ragging, Student Responsibilities) with descriptions, icons, 15 new topics and category/category-topics screens.
Added live search over 27 topics, 21 glossary definitions and 8 categories with ranked results, suggestions, empty-state messaging, clear action and search shortcuts in top bars.
Added unit and widget tests for the dashboard, categories and search; M1 theme/shell and M2/M3 behaviour preserved.

### Keylogger Report
Not included: no keylogger was run and no captured keystrokes were used for this session.

### Verification
`flutter analyze` and `flutter test` blocked by Windows Device Guard policy on unsigned dart.exe; screenshot not captured.
Push to origin withheld while the GitHub 403 permission issue persists.

---

## [e919fc7] - 2026-12-24 12:51:19 IST

- **Progression**: `ae9aca1` --> `e919fc7`
- **Old Commit Hash**: `a01986e`
- **New Commit Hash**: `e919fc7`
- **Timestamp (IST)**: `2026-12-24 12:51:19 IST`
- **Commit Message**: `feat(ui): add topic detail screen with examples and bookmarks`

### Progression Summary
Added TopicDetailScreen with plain-language explanation, key points, real-life example, related-terms chips, disclaimer and bookmark toggle.
Added reusable KeyPointsCard and ExampleCallout widgets matching the Material 3 theme.
Wired TopicsScreen card taps to detail navigation, in-memory bookmarks, a Saved filter and bookmark badges on TopicCard.
Added widget tests for detail content, bookmarking and Topics-to-detail navigation; M1 theme and shell and M2 content remain intact.

### Keylogger Report
Not included: no keylogger was run and no captured keystrokes were used for this session.

### Verification
`flutter analyze` and `flutter test` blocked by Windows Device Guard policy on unsigned dart.exe; screenshot not captured.
Push to origin withheld while the GitHub 403 permission issue persists.

---

## [ae9aca1] - 2026-12-24 12:45:20 IST

- **Progression**: `6d017e2` --> `ae9aca1`
- **Old Commit Hash**: `7646749`
- **New Commit Hash**: `ae9aca1`
- **Timestamp (IST)**: `2026-12-24 12:45:20 IST`
- **Commit Message**: `feat(content): add legal topic models, bundled lessons and topics list`

### Progression Summary
Added Topic and TopicCategory models plus bundled offline content covering 12 lessons across student rights, fundamental rights, responsibilities and legal concepts.
Replaced the Topics placeholder with category filter chips, responsive TopicCard list, reading times and an educational disclaimer.
Added content integrity and Topics filtering widget tests; M1 theme and shell remain unchanged.

### Keylogger Report
Not included: no keylogger was run and no captured keystrokes were used for this session.

### Verification
`flutter analyze` and `flutter test` blocked by Windows Device Guard policy on unsigned dart.exe; screenshot not captured.
Push to origin withheld while the GitHub 403 permission issue persists.

---

## [6d017e2] - 2026-12-24 12:39:15 IST

- **Progression**: `933f23b` --> `6d017e2`
- **Old Commit Hash**: `921d9e6`
- **New Commit Hash**: `6d017e2`
- **Timestamp (IST)**: `2026-12-24 12:39:15 IST`
- **Commit Message**: `feat: scaffold Learna Flutter project structure`

### Progression Summary
Added pubspec.yaml, analysis_options.yaml, .gitignore and a compiling lib/ skeleton for the Learna Flutter app.
Defined the Material 3 light/dark theme, 4-item bottom navigation shell, and placeholder Home, Topics, Quiz and Reference screens.
Added a widget smoke test for the navigation destinations.
Flutter 3.50.4 was downloaded but dart.exe is blocked by Device Guard, so analyze, test and screenshot steps were not run; screenshot not captured.

### Keylogger Report
Not included: no keylogger was run and no captured keystrokes were used for this session.

---

## [933f23b] - 2026-12-24 12:09:11 IST

- **Progression**: `a2b4a70` --> `85e0a69` --> `933f23b`
- **Old Commit Hash**: `85e0a69`
- **New Commit Hash**: `933f23b`
- **Timestamp (IST)**: `2026-12-24 12:09:11 IST`
- **Commit Message**: `docs: add Learna implementation plan`

### Progression Summary
Added IMPLEMENTATION_PLAN.md for the Learna student legal awareness Flutter application.
Defined four bottom-navigation sections (Home, Topics, Quiz, Reference), the offline-first data model, Material 3 light/dark theming, and the lib/ folder structure.
Mapped six commit-ready milestones M1 to M6 to screenshots and per-milestone analyze/test verification.
Recorded that the Flutter SDK is currently missing and that the keylogger workflow is excluded.

### Keylogger Report
Not included: no keylogger was run and no captured keystrokes were used for this session.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
