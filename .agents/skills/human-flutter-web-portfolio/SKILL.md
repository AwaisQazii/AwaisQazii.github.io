---
name: human-flutter-web-portfolio
description: Build and refine a Flutter Web developer portfolio so the layout, web ergonomics, typography, motion, and copy feel genuinely human-crafted rather than a stretched mobile app or AI template.
---

# Human-Crafted Flutter Web Portfolio Standards

Follow every rule below when designing, writing, or refactoring Flutter Web code for this portfolio.

## 1. Anti-AI & Anti-Mobile-App Bans (Hard Rules)
- **No Material boilerplate look:** Never use default Material `AppBar`, `FloatingActionButton`, `Card` elevation shadows, `Drawer` hamburgers on desktop, or default M3 purple/lilac seed themes (`Colors.deepPurple`).
- **No AI portfolio tropes:** Never use glowing neon gradients, dark glassmorphism cards with bright borders, fake percentage skill bars ("Flutter 95%"), or buzzword headlines ("Passionate developer crafting seamless experiences").
- **No dead web text:** Never leave body prose, headings, or project descriptions unselectable. Wrap readable content in `SelectionArea` so visitors can highlight and copy text like a real website.

## 2. True Web Ergonomics in Flutter
- **Desktop pointer & hover states:** Wrap every clickable link, project row, and button in `MouseRegion(cursor: SystemMouseCursors.click)` with deliberate hover feedback (underline draw, subtle tint shift, or border contrast change).
- **Real URL routing & browser history:** Use `go_router` with clean path URLs (`usePathUrlStrategy()` from `flutter_web_plugins`) so deep links, browser back/forward buttons, and page refreshes work naturally.
- **Responsive layout without mobile stretching:** Constrain main reading width (`ConstrainedBox(maxWidth: 880)` or `1040` for wider showcases) centered on the page with generous horizontal margins (`24`–`48px`). Adapt breakpoints cleanly for mobile (`< 700px`) without shrinking desktop grids into unreadable columns.
- **Native-feeling scroll & keyboard support:** Avoid nested `ListView` traps. Use a single primary `CustomScrollView` or `SingleChildScrollView` with smooth desktop wheel/trackpad behavior, plus `FocusableActionDetector` / visible focus outlines for `Tab` navigation.

## 3. Editorial Typography & Restrained Color System
- **Grounded palette:** Define a custom `ThemeData` with explicit color tokens—warm paper off-white (`#FAF9F6`) or deep charcoal (`#111214`) background, high-contrast ink text (`#18181B` or `#F4F4F5`), muted secondary ink (`#52525B`), `1px` hairline dividers, and **one** intentional accent color.
- **Intentional font pairing:** Pair an expressive display/editorial font for headings with a clean UI sans-serif for body copy and a true monospace font for dates, stack tags, and code snippets (`fontFeatures: [FontFeature.tabularFigures()]`).
- **Editorial hierarchy:** Favor hairline-separated project rows, asymmetrical two-column splits (`date/role` on left, `case study` on right), and generous vertical rhythm (`SizedBox` spacing scale: `8, 16, 24, 48, 80`) over repetitive rounded boxes.

## 4. Human Voice & Case-Study Structure
- **First-person, grounded tone:** Write like a real software engineer explaining architectural trade-offs over coffee. Cut words like *seamless, cutting-edge, robust, innovative, passionate, dynamic, elevate,* and *craft*.
- **Case studies over feature dumps:** Structure each featured project around:
  1. **The problem / constraint** (what was slow, broken, or tricky)
  2. **The key engineering decision** (architecture, state, native bridge, or protocol choice)
  3. **The outcome / trade-off** (measurable impact, live link, or lesson learned)
- **Live proof:** Include real screenshots/GIFs (cached and sized appropriately), interactive mini-demos if relevant, and direct links to source repos or live apps.

## 5. Flutter Web Performance & Polish
- **Fast initial load:** Keep widget trees shallow on the landing view, avoid heavy shaders or continuous background `AnimationController` loops, and compress images (`WebP`) with explicit dimensions to prevent layout shifts.
- **Tactile micro-interactions:** Keep `AnimatedContainer` / `TweenAnimationBuilder` durations under `200ms` with `Curves.easeOutCubic`. Check `MediaQuery.disableAnimationsOf(context)` to respect reduced-motion preferences.

## 6. Mandatory Self-Critique Before Finishing
Before presenting the final UI or code:
1. Review the widget tree and rendered web output to identify **3 specific things** that still look like a mobile app or a generic LLM template.
2. Refactor those 3 elements immediately before concluding.
