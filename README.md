# Notice 101 (নোটিশ ১০১)

A calm, scannable student notice board built with **Flutter**, **Riverpod 3 (codegen)**, **GoRouter**, **Dio**, **Freezed**, and **Easy Localization** (English & Bangla).

---

## How to Run

### Prerequisites
- Flutter stable (`>= 3.44.8`, Dart `>= 3.12.2`)

### Setup & Run
```bash
flutter pub get
dart run build_runner build -d
flutter run
```

### Verify Quality
```bash
dart format .
flutter analyze
flutter test
```

---

## Architecture

Feature-first lightweight Clean Architecture under `lib/`:

```text
lib/
├── main.dart                     # EasyLocalization + SharedPreferences + ProviderScope overrides
├── app.dart                      # MaterialApp.router with light/dark ThemeData & localization
├── core/
│   ├── l10n/                     # Supported locales (en, bn) & Bangla numeral conversion
│   ├── network/                  # MockConfig (5s delay + debug switches), ConnectivityService, Dio provider
│   ├── router/                   # GoRouter configuration
│   ├── storage/                  # PreferencesService (theme, locale, read/unread IDs)
│   ├── theme/                    # AppTheme (light/dark), ThemeExtensions (spacing, radii, semantic colors), Noto Sans Bengali typography
│   └── utils/                    # Localized 12-hour time formatter
└── features/notices/
    ├── data/
    │   ├── datasources/          # MockNoticesAdapter (Dio HttpClientAdapter), LocalReadStateStore
    │   ├── dto/                  # NoticeDto, NoticesResponseDto (freezed + json_serializable)
    │   └── repositories/         # NoticeRepositoryImpl (API + local read-state merge)
    ├── domain/
    │   ├── entities/             # Notice, NoticeCategory
    │   ├── failures/             # NetworkFailure, SaveFailure, UnknownFailure
    │   └── repositories/         # NoticeRepository interface & noticeRepositoryProvider
    └── presentation/
        ├── controllers/          # NoticesController (AsyncNotifier), ThemeModeController, LocaleController
        ├── screens/              # NoticesScreen
        └── widgets/              # NoticesHeader, UnreadBadge, FilterChipsBar, NoticeCard, NoticeSkeletonList, NoticeEmptyState, NoticeErrorState, DebugMockSheet
```

### Key Decisions
1. **5-second mock delay (`core/network/mock_config.dart`)**: Resolved the brief's 5s vs 0.5s contradiction by defaulting `MockConfig.defaultDelay` to `Duration(seconds: 5)` in a single constant.
2. **Strict inward dependencies**: `noticeRepositoryProvider` is declared in `domain/repositories/notice_repository.dart` and overridden in `main.dart`, so `presentation/` never imports `data/`.
3. **12 notices (`assets/mock/notices.json`)**: Preserved `n_001`–`n_005` verbatim from the PDF and added `n_006`–`n_012` across all five categories (`classes`, `exams`, `general`, `events`, `fees`), with 6 unread and 6 read initially, longer bodies for expand/collapse testing, real Bangla text, and optional `link` fields on 3 notices.
4. **Avoiding a second 5s delay on `Mark all read`**: `NoticeRepositoryImpl` caches `_lastKnownIds` from `getNotices()` so `markAllAsRead()` persists local read flags immediately after `POST /notices/read-all` without firing an extra `GET /notices`.
5. **Swipe-to-toggle without removing cards**: `NoticeCard` uses `Dismissible.confirmDismiss` returning `false` so swiping toggles read/unread with an **Undo** snackbar without removing the card from the `All` list.
6. **Multi-cue unread state**: Unread notices combine a left accent bar, leading category dot, bold title weight, localized `"New"` pill, and elevated surface/border; read notices show regular weight, lower contrast, and a check icon.

---

## Debug Switch & Triggering Every State

In **debug builds** (`kDebugMode`), a bug icon appears in the top-right header to open **Debug Mock Controls**:

| State | How to Trigger |
|---|---|
| **Loading (5s)** | Launch the app or tap **Retry** from Error; shimmer skeleton cards remain visible for the full 5 seconds. |
| **Empty** | Open Debug Mock Controls → toggle **Return empty list once** → pull to refresh. |
| **Error (debug switch)** | Open Debug Mock Controls → toggle **Fail next load once** → pull to refresh. Tap **Retry** to recover. |
| **Error (offline)** | Disable network / Airplane mode → pull to refresh. Reconnect and tap **Retry**. |
| **Save failed (rollback)** | Open Debug Mock Controls → toggle **Fail next save once** → tap an unread notice (or **Mark all read**). The notice rolls back to unread and shows a **Retry** snackbar. |
| **All caught up** | Tap **Mark all read** (or read all unread notices) → select the **Unread** filter chip. |
| **Restart persistence** | Mark notices as read, force-close the app, and relaunch — read state, theme mode, and language persist via `SharedPreferences`. |
| **Dark mode & Bangla** | Use the theme icon (System / Light / Dark) and `EN` / `বাং` pill in the header. |

---

## What I Cut / What I'd Do With More Time
- **Cut**: Nothing from the must-have or bonus lists; all 3 bonus features (category filter chips, swipe to toggle read with Undo, and attachment link chip) are included.
- **With more time**: Add notice search, golden screenshot tests across small/large phone viewports, and local notification scheduling for upcoming exams/fees.

---

## 30-Second Demo Script
1. **0:00–0:06 (Load)**: Cold-start the app; show the 5-second skeleton loading state resolving into the 12-item notice list (`6` unread badge).
2. **0:06–0:11 (Expand & Optimistic Read)**: Tap an unread notice; card expands smoothly in place and badge counts down immediately (`6` → `5`).
3. **0:11–0:18 (Failed Save + Rollback)**: Open Debug Mock Controls, arm **Fail next save once**, tap another unread notice; observe instant rollback to unread + `"Couldn't mark as read"` snackbar with **Retry**.
4. **0:18–0:22 (Retry)**: Tap **Retry** on the snackbar; notice saves and badge decrements (`5` → `4`).
5. **0:22–0:26 (Mark All Read + All Caught Up)**: Tap **Mark all read** (`0` unread), then tap **Unread** filter to show `"You're all caught up"`.
6. **0:26–0:30 (Restart Persistence)**: Relaunch the app and confirm read states remain persisted.

---

## AI Usage Log
See [AI_PROMPTS.md](AI_PROMPTS.md) for the complete list of prompts used.
