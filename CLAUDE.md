# Fixify

AI-powered community complaint management system for residential housing societies, built as a Flutter Android app. Residents report issues (water, electricity, security, garbage, etc.) with photo + GPS; AI classifies and routes complaints automatically. Includes an AI chatbot and community forum.

**Current phase:** building static UI screens one at a time from a design reference, testing each before moving on. No real API calls yet — all data is hardcoded/mocked.

## Folder Structure

```
lib/core/theme/            color + text style tokens (single source of truth)
lib/core/widgets/          shared reusable widgets (button, input, tag, top bar, bottom nav)
lib/features/<name>/screens/   one file per screen
lib/features/<name>/widgets/   widgets used only within that feature
```

## Design Tokens

`lib/core/theme/app_colors.dart`:

| Token | Hex |
|---|---|
| primary | `#5B5FEF` |
| primaryDark | `#3B3FC7` |
| primaryLight | `#EEF0FF` |
| teal | `#0EA5B8` |
| green | `#16A34A` |
| greenBg | `#DCFCE7` |
| red | `#DC2626` |
| redBg | `#FEE2E2` |
| amber | `#D97706` |
| amberBg | `#FEF3C7` |
| gray1 | `#111827` |
| gray2 | `#374151` |
| gray3 | `#6B7280` |
| gray4 | `#9CA3AF` |
| gray5 | `#E5E7EB` |
| gray6 | `#F3F4F6` |

Font: **Inter**.

Text styles (sizes/weights) belong alongside colors in `lib/core/theme/` as the single source of truth — no hardcoded font sizes anywhere else.

## Hard Rules

- No unused imports, unused variables, dead code, or commented-out code.
- No hardcoded colors or font sizes — always use theme tokens.
- `StatelessWidget` by default; `StatefulWidget` only when truly needed.
- No new packages without explicit permission.
- Reuse shared widgets from `core/widgets` instead of rebuilding them per screen.
- One screen per task — don't touch other screens/files unless a shared widget genuinely needs a new prop.
- Extract a widget only if it's reused elsewhere or the file exceeds ~300 lines.
- After building any screen, explain how to preview it in isolation.

## Screen Build Order

1. Splash
2. Onboarding
3. Sign Up
4. Login
5. Home Dashboard
6. Submit Complaint (3 steps)
7. Submission Success
8. My Complaints
9. Complaint Detail + Timeline
10. Notifications
11. Feedback & Rating
12. Search Results
13. Download History


14. Profile

16. AI Chatbot
