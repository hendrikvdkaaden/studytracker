# Deadly (StudyTracker) — Architecture & Development Guide

## Project Overview

Flutter study planner, shipped on the App Store and Google Play as **Deadly**
(`com.hendrikvdk.deadly`, Dart package `deadly`). Students set goals with a
deadline, plan study sessions towards them, run a timer while studying and
keep a daily streak. Offline-first: all study data lives on the device in Hive.

- Dart/Flutter (SDK ^3.9.2)
- Screens + stateless templates, repositories and services underneath
- Hive for storage, Riverpod for dependency injection, local `setState` for UI state
- gen_l10n localization (`context.l10n`)
- Monetisation: RevenueCat subscription (premium) and AdMob rewarded ads

---

## Features

- **Goals** — title, subject, deadline, type (exam, test, assignment,
  presentation, project, paper, quiz, other), target study time, completion.
  Free users are capped (`SubscriptionService.freeGoalLimit`, `freeSubjectLimit`).
- **Study sessions** — planned sessions with date, start time, duration and
  notes; completed when the timer finishes or the user stops near the end.
- **Auto planner** — `AutoPlannerService` spreads sessions before a deadline,
  avoiding busy blocks from the user's calendar. Premium, or unlocked once a day
  by a rewarded ad.
- **Study timer** — countdown with pause/resume/stop and a progress ring.
- **Streaks** — consecutive study days, streak freezes, celebration dialog.
- **Calendar** — custom month grid (Plan tab) plus optional sync of goals and
  sessions to the device calendar (`CalendarSyncService`).
- **Dashboard** — overdue / upcoming / completed goals, weekly progress and
  study consistency.
- **Notifications** — session and deadline reminders; tapping one opens the
  timer through `SessionNavigator`.
- **Onboarding, paywall, profile** — name, subjects, accent colour, theme mode,
  reminder offsets, calendar sync, premium status.
- **Update prompt** — `UpdateService` checks the store for a newer version.

---

## Architecture

### Layers

```
product/screens   → state, data loading, callbacks
product/templates → pure layout, receives data + callbacks
widgets/          → reusable pieces, one widget per file
services/         → repositories (Hive access) and business logic
models/           → Hive models
```

Dependencies only point down this list. Widgets never touch Hive directly.

### Screens and templates

Each screen (`*_screen.dart`, a `ConsumerStatefulWidget`) owns its state and
renders a matching stateless `*_template.dart`. Templates get data and
callbacks in their constructor and do no data access.

Screens: `home`, `plan` (calendar), `dashboard`, `add_goal`, `goal_details`,
`study_timer`, `profile`, `onboarding`, `paywall`, `splash`. The bottom-tab
shell is `product/navigation/home_page.dart` (an `IndexedStack`, so tabs keep
their state).

### Repositories and services

Repositories and services are exposed through Riverpod providers in
`lib/providers/app_providers.dart`; screens get them with
`ref.read(goalRepositoryProvider)` etc. rather than constructing them.

- `GoalRepository`, `StudySessionRepository` — CRUD and queries over Hive.
  Return copies, never live Hive objects.
- `HiveService` — adapter registration, box opening, migrations.
- `SettingsService` — static getters/setters over the `settings` box.
- `GoalOperationsService` — complete/delete/update a goal, including the
  notification and calendar side effects.
- `GoalStatusService` — goal status per calendar day.
- `GoalDialogService` — shared confirmation/success/error dialogs.
- `NotificationService` — schedules reminders from the settings offsets.
- `StreakService` (pure rules), `StreakFreezeService`, `StreakCelebration`.
- `AutoPlannerService`, `CalendarSyncService`, `CalendarBusyMapper`,
  `CalendarEventMapper` — planning and calendar sync.
- `SubscriptionService` (RevenueCat), `AdService` (AdMob; test ads on every
  non-release run or with `--dart-define=USE_TEST_ADS=true`).
- `UpdateService` + `VersionComparator`, `SessionNavigator`.

Keep decisions that can be expressed without Flutter in a pure class (like
`StreakService`, `VersionComparator`) so they can be unit-tested without Hive
or a widget tree.

### Utils

- `GoalTypeHelper` — icon, colour and localized label per `GoalType`. The only
  place a goal type is mapped to an icon or colour.
- `FormatHelpers` — minutes → "1h 30m", dates, `TimeOfDay`.
- `CalendarHelpers` — month grid maths.
- `l10n_extension.dart` — `context.l10n`.
- `legal_links.dart` — Terms / Privacy / subscription-management URLs per platform.

When a helper is used more than once in a file, store it in a local variable:
```dart
final formatTime = FormatHelpers.formatTime;
Text('${formatTime(timeSpent)} / ${formatTime(studyTime)}')
```

---

## Data Models

### Goal (`lib/models/goal.dart`, typeId 0)

| Field | Name | Type |
|---|---|---|
| 0 | id | String (UUID) |
| 1 | title | String |
| 2 | subject | String |
| 3 | date | DateTime (deadline) |
| 4 | type | GoalType (typeId 1) |
| 5 | — | *retired (was Difficulty); never reuse* |
| 6 | isCompleted | bool |
| 7 | studyTime | int (minutes) |
| 8 | calendarEventId | String? |

The `Difficulty` enum (typeId 2) is no longer used but its adapter must stay
registered: old records still carry a value in field 5 and Hive throws on an
unknown typeId.

### StudySession (`lib/models/study_session.dart`, typeId 3)

| Field | Name | Type |
|---|---|---|
| 0 | id | String (UUID) |
| 1 | goalId | String |
| 2 | date | DateTime |
| 3 | duration | int (planned minutes) |
| 4 | isCompleted | bool |
| 5 | startTime | DateTime? |
| 6 | notes | String? |
| 7 | actualDuration | int? (minutes studied) |
| 8 | elapsedSeconds | int? (timer progress) |
| 9 | completedAt | DateTime? |
| 10 | calendarEventId | String? |

`isEffectivelyStudied` (≥ 90% of the planned duration) is what streaks and the
planned/completed split use; `markedComplete()` is the one way to complete a
session from the timer.

### Rules

- Models are updated through `copyWith`, never mutated in place.
- Never reuse or renumber a `HiveField` or `typeId`.
- After changing a model: `dart run build_runner build --delete-conflicting-outputs`.

### Boxes and migration

Boxes: `goals`, `study_sessions`, `settings`. `HiveService.init()` runs
migrations on every start, so they must be idempotent.

---

## Directory Structure

```
lib/
├── main.dart                 # Entry, ProviderScope, ThemeData, themeModeNotifier
├── l10n/                     # app_en.arb (source) + generated localizations
├── models/                   # goal, study_session, day_status
├── providers/                # app_providers.dart (Riverpod)
├── services/                 # repositories + services (see above)
├── product/
│   ├── navigation/home_page.dart
│   ├── screens/              # *_screen.dart
│   └── templates/            # *_template.dart
├── theme/                    # app_theme_extension, app_colors, accent_palette
├── utils/                    # goal_type_helper, format/calendar helpers, l10n, legal_links
└── widgets/
    ├── add_goal/             # fields/, pickers/, sessions/, buttons/
    ├── calendar/             # grid/, goals/, sessions/
    ├── common/               # app_dialog, app_switch, planned_session_item, …
    ├── dashboard/            # cards/, headers/, goal_carousel
    ├── goal_details/         # info/, progress/, sessions/, actions/
    ├── home/
    ├── onboarding/
    ├── premium/              # paywall sheet, premium gate, premium icon
    ├── profile/
    ├── streak/               # streak badge, celebration dialog
    └── study_timer/
test/                         # unit and widget tests (flat)
docs/privacy.html             # privacy policy, served via GitHub Pages
```

- One widget per file.
- Widgets live in the folder of the feature they belong to; only truly shared
  widgets go in `common/`.
- File names match the class: `HomeDeadlineCard` → `home_deadline_card.dart`.

---

## Theming System

### The rule: never branch on brightness in a widget

**A colour that differs between light and dark mode is a theme token, not an
`if`.** Do not write `isDark ? x : y` in a widget, and never read
`Theme.of(context).brightness` outside `lib/theme/`. Both are enforced by
`test/theme_tokens_test.dart`, which fails the build on either.

```dart
// BAD — the widget decides what dark mode looks like
final isDark = Theme.of(context).brightness == Brightness.dark;
color: isDark ? const Color(0xFF2D3449) : AppColors.lightChipBg,

// GOOD — the theme decides; the widget just names the role
color: context.colors.chipBackground,
```

Why it matters: the branch scatters the design system across dozens of
widgets, so changing "what a chip looks like in dark mode" means hunting down
every ternary. It also silently skips the theme's cross-fade — `AppTheme.lerp`
animates tokens between modes, but a hardcoded ternary snaps.

### AppTheme (`lib/theme/app_theme_extension.dart`)

A `ThemeExtension` holding every colour that varies by brightness, plus the
accent the user picked at runtime. Read it through `context.colors`:

```dart
import '../../theme/app_theme_extension.dart';

color: context.colors.card,
style: TextStyle(color: context.colors.textPrimary),
```

**Surfaces & text:** `background`, `card`, `cardBorder`, `cardHairline`,
`border`, `divider`, `tintedDivider`, `fieldBackground`, `modalBackground`,
`sectionBackground`, `statCardBackground`, `chipBackground`, `chipBorder`,
`controlSurface`, `optionSurface`, `optionBorder`, `emptyFill`, `dragHandle`,
`textPrimary`, `textSecondary`, `textTertiary`, `hintText`.

**Accent** (follows the user's pick — see `AccentPalette`): `accent` (solid
fill behind `onAccent`), `accentStrong`, `accentSoft` (pale fill),
`onAccent` (ink on `accent`), `accentOnSurface` (accent as a *foreground* on
a card), `accentText` (accent as normal-size body text — falls back to plain
ink in dark mode, where contrast fails), `headingOnBackground` (large display
heading).

**Status & semantic:** `frozenIcon` / `frozenFill` / `frozenBorder`,
`missedIcon` / `missedFill` / `missedBorder`, `streakFlame`, `badgeAmber`,
`calendarWeekday`, `premiumGradient`, `premiumBorder`, `premiumTileBorder`,
`premiumLabel`, `premiumTitle`.

### Helpers, for what a colour token cannot express

`isDark` exists on `AppTheme` for exactly two things: a per-brightness
**alpha**, and the **`Brightness`** framework widgets ask for. Both are
wrapped, so the call site still never branches:

```dart
// Per-brightness alpha
context.colors.statusTint(AppColors.overdue)           // 0.1 dark / 0.08 light
context.colors.accentAlpha(color)                      // 0.3 dark / 0.2 light
context.colors.iconChipBackground(icon, pastelBg)      // tint vs. pastel
context.colors.overlay()                               // white vs. black hairline

// Present in one mode only
context.colors.cardShadow()    // null in dark — a black shadow on near-black
context.colors.cardOutline()   // null in dark — the fill already separates

// Brightness for CupertinoThemeData / SystemUiOverlayStyle / nested ThemeData
CupertinoThemeData(brightness: context.colors.brightness)
```

All take optional overrides (`darkAlpha:`, `lightAlpha:`) when a specific
surface needs a different value.

### AppColors (`lib/theme/app_colors.dart`)

**Only colours that are identical in both modes.** Status colours
(`overdue`, `completed`, `warning`), semantic icon tints (`iconPurple`,
`iconBgTeal`, …) and the premium palette. A `lightX`/`darkX` pair in this file
is a bug — it is precisely the invitation to write the ternary the rule bans.
The `iconBg*` pastels are the *light half* of an icon chip; pass them to
`context.colors.iconChipBackground()` rather than using them raw.

### Adding a new colour

1. **Same in both modes?** Add a `static const` to `AppColors`.
2. **Differs between modes?** Add a field to `AppTheme`, give it a value in
   both `AppTheme.light` and `AppTheme.dark`, and thread it through
   `copyWith`, `lerp`, `==` and `hashCode`. (The `copyWith()` round-trip test
   in `theme_tokens_test.dart` catches a missed one.)
3. **Follows the user's accent?** Also set it in `withAccent()`.
4. **Differs only by alpha?** Use an existing helper instead of a new token.

### CustomPainters

A painter has no `BuildContext`, so it takes **resolved colours**, never a
brightness flag. Resolve in the widget and pass down:

```dart
CircularProgressPainter(
  color: color,
  trackColor: context.colors.accentAlpha(color, darkAlpha: 0.2, lightAlpha: 0.15),
)
```

### Theme Configuration

- Material 3 design system
- Theme mode from `themeModeNotifier` (System / Light / Dark)
- `AppTheme` registered as a `ThemeExtension` on both `ThemeData`s in
  `main.dart`, with the user's accent applied via `withAccent()`
- Roboto font family

---

## Localization (gen_l10n)

All UI strings are centralized in `lib/l10n/app_en.arb`. Never hardcode strings in widgets.

### Adding a new string

1. Add entry to `lib/l10n/app_en.arb`:
   ```json
   "myString": "Hello {name}!",
   "@myString": {
     "placeholders": { "name": { "type": "String" } }
   }
   ```

2. Run code generation:
   ```bash
   flutter gen-l10n
   ```

3. Use in any widget:
   ```dart
   import '../../utils/l10n_extension.dart';
   // ...
   context.l10n.myString('Hendrik')
   ```

### String types

| Type | ARB syntax | Dart usage |
|------|-----------|-----------|
| Simple | `"key": "text"` | `context.l10n.key` |
| With placeholder | `"key": "Hello {name}"` + `@key` block | `context.l10n.key('value')` |
| Plural | `"key": "{count, plural, =1{1 item} other{{count} items}}"` + `@key` block | `context.l10n.key(3)` |

### Key rule
- `lib/l10n/app_localizations.dart` and `app_localizations_en.dart` are **generated** — never edit them directly.
- `lib/utils/l10n_extension.dart` provides the `context.l10n` shorthand.

---

## Testing

`flutter test` runs the suite in `test/`. Notable guard tests:

- `theme_tokens_test.dart` — no brightness branches outside `lib/theme/`,
  every `AppTheme` token survives `copyWith`.
- `admob_configuration_test.dart` — AdMob app id and unit id belong together;
  debug runs use test ads.

Add a test with every behaviour change; prefer testing pure rules directly
over pumping a full screen.

---

## Common Commands

```bash
flutter pub get
flutter gen-l10n                                          # after editing app_en.arb
dart run build_runner build --delete-conflicting-outputs  # after changing a model
flutter analyze
flutter test
flutter run
```

Android release signing reads `android/key.properties` (gitignored, template in
`key.properties.example`).

---

## Troubleshooting

- **Hive adapter not found** — rerun build_runner, then restart (not hot reload).
- **Screen not refreshing after navigation** — push with
  `.then((_) => setState(() {}))`.
- **Theme not updating** — the colour must come from `context.colors.<token>`;
  a new `AppTheme` field must be threaded through `copyWith` *and* `lerp`.
