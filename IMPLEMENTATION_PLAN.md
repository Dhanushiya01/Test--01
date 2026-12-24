# Learna — Implementation Plan

## Goal
A legal awareness application for students that explains fundamental rights, student rights and
responsibilities, and key legal concepts in plain language with structured lessons, real-life
examples, interactive quizzes, and a concise legal reference. Offline-first, so all content is
available without a network connection.

**App name:** Learna
**Package id:** `com.example.learna`
**Working folder:** `Source-Code/`

## Screens and bottom navigation
Bottom navigation (4 items):

1. **Home** — welcome banner, learning progress summary, featured topic cards, quick "Take a quiz" action.
2. **Topics** — category-filtered topic list (Student Rights, Fundamental Rights, Responsibilities, Legal Concepts) and topic detail with simple explanation, key points, real-life example, and bookmark toggle.
3. **Quiz** — topic selection, one-question-at-a-time MCQ with instant feedback, score and results summary with retry.
4. **Reference** — searchable glossary of legal terms, key rights checklist, and concise article summaries.

Additional routes: `TopicDetailScreen`, `QuizResultScreen` (pushed from Topics/Quiz).

## Data model and local persistence
- `Topic` — id, category, title, summary, explanation, keyPoints, example, relatedTerms.
- `QuizQuestion` — id, topicId, prompt, options, correctIndex, explanation.
- `GlossaryEntry` — id, term, definition, category, relatedTopicIds.
- `QuizAttempt` — topicId, score, total, timestamp.
- `UserProgress` — completedTopicIds, bookmarkedTopicIds, attempts, themeMode.

Content is bundled as static Dart data in `lib/data/` (offline-first). `ProgressStore` persists
progress, bookmarks, quiz attempts, and theme choice locally via `shared_preferences` (JSON).
No account, login, analytics, or network calls.

## Theme
Material 3, light and dark themes with a deep-blue seed color and warm accent, readable body text
(>= 14sp), generous spacing, semantic icons alongside labels, and responsive layouts using
`LayoutBuilder` with a max content width of 760dp (single column on phones, centered card grid on
wide screens).

## lib/ folder structure
```
lib/
  main.dart
  app/
    learna_app.dart
    theme.dart
  models/
    topic.dart
    quiz_question.dart
    glossary_entry.dart
    user_progress.dart
  data/
    legal_content.dart
    quiz_bank.dart
    glossary.dart
  services/
    progress_store.dart
  widgets/
    app_shell.dart
    section_header.dart
    topic_card.dart
    quiz_option_card.dart
  screens/
    home_screen.dart
    topics_screen.dart
    topic_detail_screen.dart
    quiz_screen.dart
    quiz_result_screen.dart
    reference_screen.dart
test/
  quiz_logic_test.dart
  content_test.dart
  widget_test.dart
```

## Milestones
| Milestone | Delivers | Screenshot |
|---|---|---|
| M1 | Flutter scaffold, Material 3 light/dark theme, app shell with 4-item bottom navigation and Home placeholder | `01-home.png` |
| M2 | Data models + bundled legal content, Topics category list and topic cards | `02-topics.png` |
| M3 | Topic detail: simple explanation, key points, real-life example, glossary links, bookmarks | `03-topic-detail.png` |
| M4 | Interactive quiz engine, quiz screen with instant feedback, result screen and retry | `04-quiz.png` |
| M5 | Searchable legal reference, rights checklist, Home dashboard wired to real content | `05-reference.png` |
| M6 | `ProgressStore` persistence, theme toggle, responsive polish and widget/unit tests | `06-dark-home.png` |

## Verification per milestone
- `flutter analyze` — 0 errors.
- `flutter test` — all tests pass (real output pasted each checkpoint).
- `flutter run -d chrome --web-port=8080` — real screenshot captured into `assets/screenshots/NN-name.png`;
  on failure, record "screenshot not captured" rather than fabricating one.
- Manual check: navigation between all 4 tabs, content visibility, quiz scoring, responsive layout,
  no runtime errors in console.

## Commit checkpoints
Each milestone is one checkpoint of two commits (primary commit with approved message, then
`docs(changelog): record progression for <hash>`), plus checkpoints for Step 1 audit, this plan,
project structure, and final verification — 10 checkpoints / 20 commits total. Every checkpoint
waits for user approval before committing or pushing.

## Risks / open questions
- **Flutter SDK is not installed** on this machine (verified in Step 1). Scaffolding, `flutter analyze`,
  `flutter test`, Chrome run, screenshots, and APK/AAB builds are blocked until Flutter is installed.
  Ask before installing anything system-wide; Dart sources can be authored in the meantime, but
  cannot be verified without the SDK.
- **Python is a Microsoft Store stub**, so `update_changelog.py` is unavailable; changelog entries
  are written directly.
- **Keylogger excluded:** `setup/keylogger/Windows/klog_main.exe` is a global keyboard hook and the
  commit skill publishes its captured keystrokes into `CHANGELOG.md` pushed to `origin`. No keylogger
  will be run and no keystroke log content will be included in commits or pushes.
- Legal content is general educational information, not legal advice; include a short disclaimer.
- Confirm jurisdiction focus for the content (default: general constitutional/student-rights framing).
