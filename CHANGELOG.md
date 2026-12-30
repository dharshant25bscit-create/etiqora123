# Changelog

All notable progression entries for this repository are recorded here.

---

## [823bf2f] - 2026-12-30 14:50:24 IST

- **Progression**: `eb8a4c4` --> `d7d3533` --> `823bf2f`
- **Old Commit Hash**: `d7d3533`
- **New Commit Hash**: `823bf2f`
- **Timestamp (IST)**: `2026-12-30 14:50:24 IST`
- **Commit Message**: `ci: add GitHub Actions workflow to build and release APK with Temurin 17`

### Progression Summary
Added `.github/workflows/build-apk.yml` using Eclipse Temurin JDK 17 and Flutter stable on `ubuntu-latest` to build `etiqora-release.apk` automatically without Android Studio.
Configured the workflow to set Android `minSdk` to `23` for Firebase compatibility, upload the APK as a workflow artifact, and publish it directly to GitHub Releases (`v1.0.0-latest`).
Updated `EtiqoraTheme` from `CardTheme` to `CardThemeData` for Flutter 3.27+ / 3.29+ / stable compilation compatibility.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [eb8a4c4] - 2026-12-30 14:45:58 IST

- **Progression**: `eafded4` --> `5253d50` --> `eb8a4c4`
- **Old Commit Hash**: `5253d50`
- **New Commit Hash**: `eb8a4c4`
- **Timestamp (IST)**: `2026-12-30 14:45:58 IST`
- **Commit Message**: `docs: add Android release APK guide and root README for prompt 25`

### Progression Summary
Verified all 41 Dart source files contain zero `TODO`, `FIXME`, `UnimplementedError`, placeholder, or empty `onPressed`/`onTap` callbacks.
Added `Source-Code/ANDROID_RELEASE_GUIDE.md` with step-by-step FlutterFire/Firebase setup, security rules deployment, verification commands, and release APK build instructions.
Updated the root `README.md` summarizing the complete Etiqora feature set and recorded Prompt 25 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [eafded4] - 2026-12-30 14:38:36 IST

- **Progression**: `fe1d9cd` --> `39cecad` --> `eafded4`
- **Old Commit Hash**: `39cecad`
- **New Commit Hash**: `eafded4`
- **Timestamp (IST)**: `2026-12-30 14:38:36 IST`
- **Commit Message**: `test: add comprehensive feature tests and fix state/logout bugs for prompt 23`

### Progression Summary
Verified all 41 Dart source files and relative imports, fixing three real bugs: `IndexedStack` rebuild bug inside `AnimatedSwitcher` in `MainShellScreen`, safe logout cleanup via `LearningStatsManager.clearLocal()` in `AuthService.signOut()`, and a divide-by-zero guard in `FadeSlideIn`.
Added `auth_validators_test.dart` and `features_test.dart`, and expanded `widget_test.dart` to cover splash, onboarding, login, guest entry, and all 5 bottom navigation tabs.
Recorded Prompt 23 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [fe1d9cd] - 2026-12-30 12:56:56 IST

- **Progression**: `ab1f344` --> `3bce5ed` --> `fe1d9cd`
- **Old Commit Hash**: `3bce5ed`
- **New Commit Hash**: `fe1d9cd`
- **Timestamp (IST)**: `2026-12-30 12:56:56 IST`
- **Commit Message**: `perf: optimize Etiqora for Android startup, caching, and error handling for prompt 24`

### Progression Summary
Added `AppErrorBoundary` and `SafeErrorView` for graceful branded error recovery instead of raw Flutter red error screens.
Optimized `FirestoreService` with offline persistence, a 10-minute in-memory TTL cache, and 8-second network timeouts for faster, resilient Android reads.
Updated `main.dart` with portrait orientation lock, transparent Android status bar styling, and deferred startup seeding/notification initialization, and recorded Prompt 24 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [ab1f344] - 2026-12-30 12:49:37 IST

- **Progression**: `71db1c7` --> `b4f4934` --> `ab1f344`
- **Old Commit Hash**: `b4f4934`
- **New Commit Hash**: `ab1f344`
- **Timestamp (IST)**: `2026-12-30 12:49:37 IST`
- **Commit Message**: `feat: elevate cultural design system, typography, motion, and responsive layout for prompt 22`

### Progression Summary
Upgraded `EtiqoraTheme` with refined cultural colors (`parchment`, `champagneGold`, `midnightInkSoft`), `EtiqoraRadii`, polished button/snackbar/input themes, and smooth platform page transitions.
Created `design_system.dart` with `ResponsivePageBody`, `FadeSlideIn` motion helper, and `EtiqoraBrandBadge`.
Updated `MainShellScreen` with responsive max-width framing and smooth `AnimatedSwitcher` tab transitions, and recorded Prompt 22 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [71db1c7] - 2026-12-30 12:45:17 IST

- **Progression**: `bb2de4f` --> `7a668d5` --> `71db1c7`
- **Old Commit Hash**: `7a668d5`
- **New Commit Hash**: `71db1c7`
- **Timestamp (IST)**: `2026-12-30 12:45:17 IST`
- **Commit Message**: `feat: add bottom navigation shell with home, explore, learn, favorites, and profile for prompt 21`

### Progression Summary
Added `MainShellScreen` with a Material 3 bottom `NavigationBar` backed by `IndexedStack` for **Home**, **Explore**, **Learn**, **Favorites**, and **Profile** sections.
Created `LearnHubScreen` gathering Cultural Categories, Etiquette Learning Guide, Do's & Don'ts, Interactive Quiz, Learning Checklist, and Daily Cultural Tip into one hub.
Updated `SplashScreen`, `LoginScreen`, `RegisterScreen`, and `AuthSessionGate` to route into `MainShellScreen`, and recorded Prompt 21 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [bb2de4f] - 2026-12-30 12:42:10 IST

- **Progression**: `f92c65e` --> `f89249a` --> `bb2de4f`
- **Old Commit Hash**: `f89249a`
- **New Commit Hash**: `bb2de4f`
- **Timestamp (IST)**: `2026-12-30 12:42:10 IST`
- **Commit Message**: `feat: add local notification reminders for tips, checklist, and guides for prompt 20`

### Progression Summary
Added `flutter_local_notifications` and `timezone` dependencies and created `NotificationService` to schedule and preview reminders for Daily Cultural Tips, Etiquette Checklist nudges, and Weekly New Cultural Guides.
Created `NotificationsScreen` with active reminder counters, on/off toggles, `showTimePicker` customization, and instant preview notifications.
Wired reminder entry points into `ProfileScreen`, `DailyTipScreen`, `LearningChecklistScreen`, initialized safely in `main.dart`, and recorded Prompt 20 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [f92c65e] - 2026-12-30 12:37:10 IST

- **Progression**: `ee33dd1` --> `6ad8379` --> `f92c65e`
- **Old Commit Hash**: `6ad8379`
- **New Commit Hash**: `f92c65e`
- **Timestamp (IST)**: `2026-12-30 12:37:10 IST`
- **Commit Message**: `feat: complete Firebase auth session management and hydration for prompt 19`

### Progression Summary
Upgraded `AuthService` with `currentUser`, reactive `authStateChanges` stream, user reload after registration, email verification helper, automatic Firestore hydration on sign-in, and clean session teardown on sign-out.
Created `AuthSessionGate` and updated `SplashScreen` to resume active authenticated sessions directly into `HomeScreen` with the user's display name.
Updated `LoginScreen` and `RegisterScreen` to pass user names cleanly and reset the navigation stack, and recorded Prompt 19 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [ee33dd1] - 2026-12-30 12:35:03 IST

- **Progression**: `3e40f9d` --> `e9e7418` --> `ee33dd1`
- **Old Commit Hash**: `e9e7418`
- **New Commit Hash**: `ee33dd1`
- **Timestamp (IST)**: `2026-12-30 12:35:03 IST`
- **Commit Message**: `feat: connect Etiqora to Firebase Firestore for prompt 18`

### Progression Summary
Added `cloud_firestore` to `pubspec.yaml` and created `FirestoreService` managing `countries`, `cultural_categories`, `etiquette_guides`, `quiz_questions`, and per-user `favorites` and `learning_progress` collections.
Added idempotent catalog seeding triggered after Firebase initialization in `main.dart` and documented access controls in `Source-Code/firestore.rules`.
Wired `FavoritesManager` and `LearningStatsManager` to sync automatically with Firestore when signed in, and recorded Prompt 18 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [3e40f9d] - 2026-12-30 12:32:12 IST

- **Progression**: `9fbdedf` --> `21b36e3` --> `3e40f9d`
- **Old Commit Hash**: `21b36e3`
- **New Commit Hash**: `3e40f9d`
- **Timestamp (IST)**: `2026-12-30 12:32:12 IST`
- **Commit Message**: `feat: add user profile page with stats, saved guides, and progress for prompt 17`

### Progression Summary
Added `LearningStatsManager` (`ChangeNotifier`) to synchronize checklist completion and quiz score history across the app.
Created `ProfileScreen` showing the user's name, email, profile photo (with monogram fallback), summary stats, learning progress bar, quiz scores, saved guides preview, and sign-in/sign-out actions.
Connected `QuizScreen`, `LearningChecklistScreen`, and the `HomeScreen` profile avatar to `ProfileScreen`, and recorded Prompt 17 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [9fbdedf] - 2026-12-30 12:40:15 IST

- **Progression**: `b80c81b` --> `e9bff3d` --> `9fbdedf`
- **Old Commit Hash**: `e9bff3d`
- **New Commit Hash**: `9fbdedf`
- **Timestamp (IST)**: `2026-12-30 12:40:15 IST`
- **Commit Message**: `feat: add favorites feature for countries, guides, and tips for prompt 16`

### Progression Summary
Added `FavoritesManager` (`ChangeNotifier`) to save, toggle, filter, and remove favorite countries, cultural guides, and etiquette tips.
Created `FavoritesScreen` with `All`, `Countries`, `Guides`, and `Tips` filter chips, empty state, remove actions, and tap-to-open navigation.
Wired bookmark toggle buttons into `CountryDetailScreen`, `DailyTipScreen`, and `HomeScreen` (guides and app bar), and recorded Prompt 16 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [b80c81b] - 2026-12-30 12:22:30 IST

- **Progression**: `68d35da` --> `baf0e5a` --> `b80c81b`
- **Old Commit Hash**: `baf0e5a`
- **New Commit Hash**: `b80c81b`
- **Timestamp (IST)**: `2026-12-30 12:22:30 IST`
- **Commit Message**: `feat: add interactive learning checklist and progress tracker for prompt 15`

### Progression Summary
Added `learning_checklist_data.dart` with 12 bite-sized cultural etiquette topics across greetings, dining, sacred spaces, homes, gifts, festivals, and social customs.
Created `LearningChecklistScreen` with a live progress hero card, milestone status, `All`/`Left`/`Done` filters, interactive checkboxes, reset action, and Completed Activities summary.
Linked `LearningChecklistScreen` from the `HomeScreen` app bar and recorded Prompt 15 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [68d35da] - 2026-12-30 12:18:08 IST

- **Progression**: `7938639` --> `2d94eaf` --> `68d35da`
- **Old Commit Hash**: `2d94eaf`
- **New Commit Hash**: `68d35da`
- **Timestamp (IST)**: `2026-12-30 12:18:08 IST`
- **Commit Message**: `feat: add interactive cultural etiquette MCQ quiz for prompt 14`

### Progression Summary
Added `quiz_data.dart` with 10 multiple-choice questions on cultural traditions and etiquette spanning Japan, France, India, China, South Korea, Italy, Morocco, Mexico, and USA.
Created `QuizScreen` with a progress bar, live score tracking, instant correct/incorrect answer highlighting, explanations, final results summary, full answer review, and retake support.
Linked `QuizScreen` from the `HomeScreen` app bar and recorded Prompt 14 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [7938639] - 2026-12-30 12:13:18 IST

- **Progression**: `058693b` --> `4ef6139` --> `7938639`
- **Old Commit Hash**: `4ef6139`
- **New Commit Hash**: `7938639`
- **Timestamp (IST)**: `2026-12-30 12:13:18 IST`
- **Commit Message**: `feat: add daily cultural tip detail screen and date badge for prompt 13`

### Progression Summary
Extended `daily_facts_data.dart` with `whyItMatters`, `actionTip`, and `formatTipDate()` so each daily cultural tip explains context and a practical action.
Created `DailyTipScreen` highlighting today's tip alongside a browsable list of additional cultural etiquette tips.
Updated the Home Screen daily tip card with the current date badge and tap-to-open navigation to `DailyTipScreen`, and recorded Prompt 13 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [058693b] - 2026-12-30 12:10:49 IST

- **Progression**: `b3e04f0` --> `d3dd49a` --> `058693b`
- **Old Commit Hash**: `d3dd49a`
- **New Commit Hash**: `058693b`
- **Timestamp (IST)**: `2026-12-30 12:10:49 IST`
- **Commit Message**: `feat: add country dos/donts directory and daily etiquette fact card for prompt 12`

### Progression Summary
Added `daily_facts_data.dart` with rotating, accurate daily cultural etiquette facts selected deterministically by day of year.
Created `DosDontsScreen` displaying every country's Do's and Don'ts side-by-side with country filter chips and links to full country guides.
Added the Daily Etiquette Fact banner card to `HomeScreen` with quick navigation to `DosDontsScreen` and recorded Prompt 12 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [b3e04f0] - 2026-12-30 12:04:41 IST

- **Progression**: `15b698e` --> `b2811ea` --> `b3e04f0`
- **Old Commit Hash**: `b2811ea`
- **New Commit Hash**: `b3e04f0`
- **Timestamp (IST)**: `2026-12-30 12:04:41 IST`
- **Commit Message**: `feat: add etiquette learning guide with situational dos and donts for prompt 11`

### Progression Summary
Added `etiquette_guide_data.dart` covering six real-world cultural situations: Greeting Someone New, Dining as a Guest, Visiting Sacred Places, Entering Someone’s Home, Giving & Receiving Gifts, and Public Spaces & Transit.
Created `EtiquetteGuideScreen` with filter chips, plain-English **What to Do** and **What to Avoid** checklists, quick takeaways, and country examples.
Linked `HomeScreen` to open `EtiquetteGuideScreen` from the Popular Etiquette Guides section and recorded Prompt 11 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [15b698e] - 2026-12-30 12:01:25 IST

- **Progression**: `7fa7da1` --> `48c94b1` --> `15b698e`
- **Old Commit Hash**: `48c94b1`
- **New Commit Hash**: `15b698e`
- **Timestamp (IST)**: `2026-12-30 12:01:25 IST`
- **Commit Message**: `feat: add bespoke cultural illustrations and visual showcase for prompt 10`

### Progression Summary
Added `cultural_visuals.dart` with custom vector `CustomPainter` cultural motifs (lotus, waves, arches, stars, lattice, rings), illustrated showcase cards, and icon medallions.
Added a Cultural Moments showcase carousel to `HomeScreen` featuring Festivals, Traditional Clothing, Food, and Cultural Activities.
Upgraded `CountryDetailScreen` hero header with bespoke country-matched pattern banners and recorded Prompt 10 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [7fa7da1] - 2026-12-30 11:57:53 IST

- **Progression**: `1833319` --> `8575ee2` --> `7fa7da1`
- **Old Commit Hash**: `8575ee2`
- **New Commit Hash**: `7fa7da1`
- **Timestamp (IST)**: `2026-12-30 11:57:53 IST`
- **Commit Message**: `feat: add unified search for countries, traditions, rules, festivals, and customs for prompt 9`

### Progression Summary
Added `CulturalSearchService` indexing countries, traditions, festivals, etiquette rules (including Do's & Don'ts), customs, examples, and cultural categories.
Created `SearchScreen` with instant multi-term filtering, type filter chips, popular search suggestions, badged result cards, and direct detail navigation.
Connected `HomeScreen` to open `SearchScreen` from the app bar and search bar, and recorded Prompt 9 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [1833319] - 2026-12-30 11:55:19 IST

- **Progression**: `8b5d353` --> `e6cb0ed` --> `1833319`
- **Old Commit Hash**: `e6cb0ed`
- **New Commit Hash**: `1833319`
- **Timestamp (IST)**: `2026-12-30 11:55:19 IST`
- **Commit Message**: `feat: enrich country detail page with rules, examples, and facts for prompt 8`

### Progression Summary
Extended `CountryCulture` with `culturalExamples` and `interestingFacts` fields.
Added situational cultural examples and authentic interesting facts across all 9 countries in `cultures_data.dart`.
Updated `CountryDetailScreen` to display Important Rules, Cultural Examples, and numbered Interesting Facts alongside traditions, customs, and heritage, and recorded Prompt 8 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [8b5d353] - 2026-12-30 11:51:57 IST

- **Progression**: `7d90e6a` --> `db926ca` --> `8b5d353`
- **Old Commit Hash**: `db926ca`
- **New Commit Hash**: `8b5d353`
- **Timestamp (IST)**: `2026-12-30 11:51:57 IST`
- **Commit Message**: `feat: add 8 cultural categories and detail views for prompt 7`

### Progression Summary
Added `cultural_categories_data.dart` covering Greetings, Food Etiquette, Clothing, Festivals, Communication, Family Traditions, Religion, and Social Behavior with cross-country examples and respect tips.
Created `CategoriesScreen` and `CategoryDetailScreen` with a two-column category grid and detailed cultural breakdowns.
Updated `home_content_data.dart` and `HomeScreen` to expose all 8 categories and link to `CategoriesScreen`, and recorded Prompt 7 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [7d90e6a] - 2026-12-30 11:48:52 IST

- **Progression**: `feb8b5e` --> `d696350` --> `7d90e6a`
- **Old Commit Hash**: `d696350`
- **New Commit Hash**: `7d90e6a`
- **Timestamp (IST)**: `2026-12-30 11:48:52 IST`
- **Commit Message**: `feat: add country selection page with China, USA, and South Korea for prompt 6`

### Progression Summary
Added cultural guides for China, USA, and South Korea in `cultures_data.dart` alongside India, Japan, France, Morocco, Italy, and Mexico.
Created `CountrySelectionScreen` with a search bar, region filter chips, and a two-column cultural grid linking directly to `CountryDetailScreen`.
Wired `HomeScreen` to open `CountrySelectionScreen` from the app bar and Featured Cultures header, and recorded Prompt 6 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [feb8b5e] - 2026-12-30 11:43:41 IST

- **Progression**: `a4af442` --> `b80ef56` --> `feb8b5e`
- **Old Commit Hash**: `b80ef56`
- **New Commit Hash**: `feb8b5e`
- **Timestamp (IST)**: `2026-12-30 11:43:41 IST`
- **Commit Message**: `feat: redesign home screen with featured cultures, guides, and articles for prompt 5`

### Progression Summary
Redesigned `HomeScreen` with a personalized welcome header, clearable search bar, horizontal Featured Cultures carousel, and interactive Explore Categories tiles.
Added `home_content_data.dart` with curated Popular Etiquette Guides and Recommended Articles featuring an in-app modal reading sheet.
Updated `test/widget_test.dart` for the new home sections and recorded Prompt 5 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [a4af442] - 2026-12-30 11:06:21 IST

- **Progression**: `9c0f025` --> `58694e2` --> `a4af442`
- **Old Commit Hash**: `58694e2`
- **New Commit Hash**: `a4af442`
- **Timestamp (IST)**: `2026-12-30 11:06:21 IST`
- **Commit Message**: `feat: add Firebase auth login, registration, and reset screens for prompt 4`

### Progression Summary
Added `firebase_core`, `firebase_auth`, and `google_sign_in` dependencies along with `AuthService` and `AuthValidators`.
Created `LoginScreen`, `RegisterScreen`, and `ForgotPasswordScreen` with email/password validation, Google Sign-In support checks, error banners, and a guest browse option.
Updated `main.dart` for safe Firebase init, routed `OnboardingScreen` to `LoginScreen`, updated `test/widget_test.dart`, and recorded Prompt 4 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [9c0f025] - 2026-12-30 11:00:38 IST

- **Progression**: `7c7d423` --> `275c8bf` --> `9c0f025`
- **Old Commit Hash**: `275c8bf`
- **New Commit Hash**: `9c0f025`
- **Timestamp (IST)**: `2026-12-30 11:00:38 IST`
- **Commit Message**: `feat: add three-screen onboarding flow for prompt 3`

### Progression Summary
Added `OnboardingScreen` with three editorial cultural slides covering discovering traditions, learning etiquette, and respecting different cultures.
Included animated page indicators, `Skip` and `Next` controls, and a `Get Started` button transitioning smoothly to `HomeScreen`.
Updated `SplashScreen` to flow into onboarding, extended `test/widget_test.dart`, and recorded Prompt 3 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [7c7d423] - 2026-12-30 10:55:35 IST

- **Progression**: `6c7b795` --> `ea4d3b6` --> `7c7d423`
- **Old Commit Hash**: `ea4d3b6`
- **New Commit Hash**: `7c7d423`
- **Timestamp (IST)**: `2026-12-30 10:55:35 IST`
- **Commit Message**: `feat: add animated cultural splash screen for prompt 2`

### Progression Summary
Added `SplashScreen` with a midnight-ink gradient backdrop, ambient heritage-gold glow, and custom geometric cultural rosette rings.
Designed a custom mandala emblem logo, animated `Etiqora` wordmark, and pulsing dots plus shimmering progress bar loader transitioning smoothly to `HomeScreen`.
Updated `main.dart`, `test/widget_test.dart`, and recorded Prompt 2 in `PROMPT.md`.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---

## [6c7b795] - 2026-12-30 10:52:56 IST

- **Progression**: `53ab3ab` --> `6c7b795`
- **Old Commit Hash**: `53ab3ab`
- **New Commit Hash**: `6c7b795`
- **Timestamp (IST)**: `2026-12-30 10:52:56 IST`
- **Commit Message**: `feat: scaffold Etiqora Flutter app for prompt 1`

### Progression Summary
Scaffolded the initial Etiqora Flutter application inside `Source-Code/` with a warm editorial cultural Material 3 theme.
Added models, curated cultural guides for 6 countries across regions, discovery home screen with search and filtering, and detail guide screens.
Recorded Prompt 1 in `PROMPT.md` and added a root `.gitignore` to keep build outputs, logs, and compiled keylogger binaries untracked.

### Keylogger Report
No keylogger log directory (`setup/keylogger/Windows/logs`) was found for this session.
No keylogger log was recorded or read during this commit.

---
