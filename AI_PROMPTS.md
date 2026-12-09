# AI Prompts Log

Prompts used during the development of **Notice 101**, in order:

## Prompt 1 (Initial Specification)

> You are a senior Flutter engineer and UI designer. Build the complete "Notice 101" assessment from the attached PDF (Assessment_Brief.pdf) to production-grade quality, with an excellent, polished UI.
>
> **STEP 0: READ FIRST**
> 1. Read all 4 pages of the PDF. Open pages 1 and 2 as images and study the wireframes for the 3 screens: Notices, Notice opened (in place), Save failed (rollback). Match their layout, then elevate the visual design.
> 2. The brief is the source of truth. Where it is ambiguous or contradicts itself, pick the most reasonable option, record it in the README under "Decisions", and continue without waiting for me.
> 3. Known conflict: the Must-have and Loading-state sections say a 5-second mock delay, while the Mock API section says about half a second. Default to 5 seconds, from a single constant in `core/network/mock_config.dart`.
> 4. Known gap: the PDF shows 5 notices but requires 12. Keep the 5 verbatim and invent 7 more (see Data).
>
> **APP IDENTITY**: "Notice 101" (EN) / "নোটিশ ১০১" (BN), Dart package `notice_101`, applicationId / bundle ID `com.example.notice101`.
> **TECH STACK**: Flutter (latest stable), Dart 3, Riverpod (`flutter_riverpod` + `riverpod_annotation` + `riverpod_generator`), `go_router`, `dio` (mock `HttpClientAdapter`), `freezed` + `json_serializable`, `easy_localization` (EN/BN), `shared_preferences`, `connectivity_plus`, `google_fonts` (Noto Sans Bengali), `url_launcher`, `shimmer`.
> **ARCHITECTURE**: Feature-first lightweight Clean Architecture (`core/` + `features/notices/{data,domain,presentation}`), inward dependencies only.
> **FEATURES & STATES**: 12 notices (`assets/mock/notices.json`), pull-to-refresh, All/Unread filters + animated unread badge, tap to expand in place + optimistic mark-as-read + rollback snackbar with Retry, Mark all read with rollback, double-tap guard, restart persistence, Loading (5s skeleton), Empty, Error (offline + debug switch), All caught up, plus bonus Category chips, Swipe to toggle read with Undo, and Attachment link chip.
> **DELIVERABLES**: Git repo with meaningful commits, clean `flutter analyze` & `dart format .`, unit/widget tests, `README.md`, `AI_PROMPTS.md`, `screenshots/` folder, and 30-second demo script.

## Prompt 2

> continue
