# Deadly

A study planner for students: set goals with a deadline, plan study sessions
towards them, run a timer while you study and keep a daily streak going.
Offline-first — all study data lives on the device in Hive.

Ships on the App Store and Google Play as **Deadly** (`com.hendrikvdk.deadly`).

## Getting started

```bash
flutter pub get
flutter gen-l10n                                   # after editing lib/l10n/app_en.arb
dart run build_runner build --delete-conflicting-outputs   # after changing a Hive model
flutter run
```

Debug and profile runs always serve AdMob test ads. A release build serves
live ads unless it is built with `--dart-define=USE_TEST_ADS=true`.

Android release signing reads `android/key.properties` (gitignored); copy
`android/key.properties.example` to set it up.

## Tests

```bash
flutter test
```

`test/theme_tokens_test.dart` enforces the theming rules: no brightness
branches in widgets, every `AppTheme` token threaded through `copyWith`/`lerp`.

## Project layout

```
lib/
├── models/        Hive models (Goal, StudySession)
├── services/      Repositories, business logic, notifications, ads, purchases
├── providers/     Riverpod providers for the repositories and services
├── product/
│   ├── navigation/  Bottom-tab shell
│   ├── screens/     Stateful screens: state, data and callbacks
│   └── templates/   Stateless layouts the screens render
├── widgets/       Reusable widgets, one per file, grouped by feature
├── theme/         AppTheme extension (light/dark tokens), AppColors, accents
├── l10n/          app_en.arb and the generated localizations
└── utils/         Formatting, calendar maths, goal type helpers
docs/privacy.html  Privacy policy, served through GitHub Pages
```

See `CLAUDE.md` for the architecture and coding conventions in detail.
