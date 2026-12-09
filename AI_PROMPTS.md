# AI Prompts Log

Every prompt used during the development of **Notice 101**, in chronological order:

## Prompt 1 — Initial Specification
> @Assessment Brief.pdf : You are a senior Flutter engineer and UI designer. Build the complete "Notice 101" assessment from the attached PDF (Assessment_Brief.pdf) to production-grade quality, with an excellent, polished UI.
>
> - **STEP 0: READ FIRST**: Read all 4 pages of the PDF, resolve the 5s vs 0.5s delay conflict in `core/network/mock_config.dart` (default 5s), keep the 5 notices verbatim (`n_001`–`n_005`) and invent 7 more (`n_006`–`n_012`).
> - **APP IDENTITY**: `"Notice 101"` (EN) / `"নোটিশ ১০১"` (BN), Dart package `notice_101`, applicationId / bundle ID `com.example.notice101`.
> - **TECH STACK**: Latest stable Flutter, Dart 3, Riverpod (`flutter_riverpod` + `riverpod_annotation` + `riverpod_generator`), `go_router`, `dio` (mock `HttpClientAdapter`), `freezed` + `json_serializable`, `easy_localization` (EN/BN), `shared_preferences`, `connectivity_plus`, `google_fonts` (or bundled Noto Sans Bengali), `url_launcher`, `shimmer`.
> - **ARCHITECTURE**: Feature-first lightweight Clean Architecture (`core/` + `features/notices/{data,domain,presentation}`), inward dependencies only.
> - **FEATURES & STATES**: 12 notices (`assets/mock/notices.json`), pull-to-refresh, All/Unread filters + animated unread badge, tap to expand in place + optimistic mark-as-read + rollback snackbar with Retry, Mark all read with rollback, double-tap guard, restart persistence, Loading (5s skeleton), Empty, Error (offline + debug switch), All caught up, plus bonus Category chips, Swipe to toggle read with Undo, and Attachment link chip.
> - **DELIVERABLES**: Git repo with meaningful commits, clean `flutter analyze` & `dart format`, unit/widget tests, `README.md`, `AI_PROMPTS.md`, `screenshots/` folder, and 30-second demo script.

## Prompt 2 — Resume Setup
> continue

## Prompt 3 — Visual Design Exploration
> Design this app based on this requirement:
> - Dark, warm, luxury aesthetic with soft glassmorphism, deep espresso brown / near-black base, warm beige and cream accents, frosted-glass cards, very rounded corners (28–36px on cards, full pill shape on buttons and chips), soft diffused shadows.
> - Clean geometric sans-serif typography, light-weight brand wordmark, spaced uppercase secondary label, muted warm-grey subtitles.
> - Mobile-first, 390×844 frame, consistent 8px spacing system. *(with Dribbble UI reference image)*

## Prompt 4 — Apply Design System to App
> Yes implement the design font everything same to saem in my app

## Prompt 5 — Animated Splash & Story Onboarding
> want same to same splash screen reference video given follow the video understand how to implement it through code in the app *(with Wise-style splash & upward wipe reference video)*

## Prompt 6 — Fix Splash Alignment
> Why the splash screen is like that ?? *(with 2 screenshots showing the logo pinned top-left)*

## Prompt 7 — Continue Splash Fix & Verification
> continue

## Prompt 8 — Restore Cyan-Teal Palette & iOS Icons
> follow this colour and use ios icons most mordern icons *(with `#0891B2` / `#E6F6FA` / `#0F2530` reference image)*

## Prompt 9 — Remove Onboarding, Keep Splash Only
> remove the on boarding screen i dont want them keep the splash screen only with beautiful animation

## Prompt 10 — White Splash Background & Unclipped Branding
> I want the bkacground white and fix the screen make it more beautiful *(with splash screenshot)*

## Prompt 11 — Modern Pinterest-Trend UI Font
> I want you to use modern fonts from pintrest search there then find modern fonts

## Prompt 12 — Project Audit & Cleanup
> @Assessment Brief.pdf now audit based on this and remove unneeded and unwanted files screenshots and gurbage things that might not needed in our project

## Prompt 13 — Remove Generated Screenshots & Generator Test
> @screenshots @test/generate_screenshots_test.dart why these are still here ?? and this are still here i said remove those that all are not needed but if theres anything mentions in that keep those @Assessment Brief.pdf

## Prompt 14 — Brief Completion Audit
> @Assessment Brief.pdf all completed based on this ??

## Prompt 15 — Run & Record on Pixel 8 Emulator
> you do it in Pixel 8 and like the reference video one given to you *(with Pixel 8 demo request & reference video)*

## Prompt 16 — Continue Pixel 8 Build & Install
> continue

## Prompt 17 — Push to GitHub Remote
> *(Provided GitHub repository remote instructions for `https://github.com/mynul56/Notice-101.git`)*

## Prompt 18 — Restore Submission Screenshots
> want them again cause i have to submit the screenshots too *(with `screenshots/` file list)*

## Prompt 19 — Complete AI Prompts Log
> @AI_PROMPTS.md complete it
