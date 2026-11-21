# Portfolio project plan

**Stack:** Flutter Web
**Status:** Design direction locked (v1 hero mockup approved), implementation not started
**Owner positioning:** Product Engineer — Mobile (Flutter/cross-platform), SaaS, and Graphic Design. Not "just a Flutter dev."

---

## 1. Positioning & content strategy

This is the part that changes the whole shape of the site, so it's worth stating plainly before any more design work:

- The person is **not** a single-project portfolio. There are **six projects** total, spanning mobile apps, a SaaS product, and design work.
- **Remi (a receipt-bot SaaS)** is the flagship — first project shown, not StreamVault. StreamVault is one of several apps, not the headline.
- There needs to be a **Design section** (or a clearly-marked category within Projects) for graphic design work, separate from code projects.
- The "About" copy and the hero's supporting line need to reflect three lanes, not one: **mobile app development, SaaS/full-stack, and graphic design.** The current hero sub-copy ("I take the ambitious idea in your head and turn it into something real — an app on someone's home screen...") leans mobile-only and should be revisited once all three lanes are represented.
- The honest "status ticker" strip we designed for the hero (`Shipping: StreamVault`, `APKs: 3`, `Play Store: in progress`, etc.) needs a second pass now that Remi/SaaS work is in the mix — it shouldn't read as mobile-only either.

**Open question to resolve before building the Projects section:** what are the other four projects (beyond Remi and StreamVault), and which are code vs. design? This determines whether Projects needs category filtering (Mobile / SaaS / Design) or just reads as one mixed grid ordered by importance.

---

## 2. Site structure

```
Home        → hero, project teasers (Remi first), quick "what I do" (3 lanes), status strip
Projects    → full grid/list, filterable by category if needed (Mobile / SaaS / Design)
  └─ Project detail → screenshots/video, tech stack, links (APK, Play Store, live SaaS URL, case study)
Design      → graphic design work, likely a visual-first grid, lighter on prose than code projects
Journey     → timeline (career/learning path — format TBD, could be vertical scroller)
Writing     → optional blog/notes section
Contact
```

Nav bar from the mockup (`Home / Apps / Projects / Journey / Writing / Contact`) will need a rename pass — "Apps" as a nav item doesn't cover SaaS or Design well. Candidates to consider: collapsing into `Home / Work / Journey / Writing / Contact`, where "Work" contains Projects + Design as sub-views.

---

## 3. Design system (token reference)

Locked from the approved hero mockup. This is the source of truth for `theme.dart`.

### Color

| Token | Hex | Use |
|---|---|---|
| `bg` | `#0A0D0D` | Base background, near-black with faint blue-green cast |
| `surface` | `#121615` | Elevated surface (cards, guide strip) |
| `ivory` | `#ECE8DC` | Primary text, headline color |
| `muted` | `#8C9490` | Secondary/supporting text |
| `accent` | `#4FD8AE` | Signature phosphor-teal accent |
| `accentDeep` | `#173B32` | Borders, hover states, accent-tinted backgrounds |
| `border` | `rgba(236,232,220,0.10)` | Hairline dividers |

### Type

| Role | Face | Notes |
|---|---|---|
| Display | Space Grotesk (500/700) | Headlines, CTA buttons |
| Body | Inter (400/500) | Paragraph copy |
| Mono/utility | IBM Plex Mono (400/500) | Eyebrow tags, labels, guide-strip numbers, meta info |

### Structural signature

- **Corner brackets**: thin nested `⌐` brackets framing hero content — a nod to Flutter's widget-tree/nesting mental model. Desktop only; hidden on mobile to avoid clutter.
- **Guide strip**: horizontal scrolling status row styled like a channel/EPG guide (subtle StreamVault wink, not overused elsewhere). Currently holds honest status items, not overclaimed achievements — needs the copy pass described in §1 once SaaS/Design are represented.

### Breakpoints

| Name | Width |
|---|---|
| Mobile | `< 640px` |
| Tablet | `640–1024px` |
| Desktop | `> 1024px` |

---

## 4. Package stack

| Package | Purpose |
|---|---|
| `google_fonts` | Space Grotesk / Inter / IBM Plex Mono without manual asset setup |
| `flutter_animate` | Fade-ins, staggered reveals, hover states with minimal boilerplate |
| `motor` | Unified physics-based spring animations for interactive elements (hover states, bouncy entrances) |
| `go_router` | Real URLs per project (`/projects/remi`) — matters for sharing links and SEO |
| `visibility_detector` | Scroll-triggered reveals; reuse pattern from StreamVault's lazy stream validation |

**Deliberately skipped:** Riverpod/Hive-style state management. A portfolio is close to 100% static content — a `StatefulWidget` or two (nav scroll state, mobile menu toggle) is enough. Full state management here would be over-engineering.

---

## 5. Project structure

```
lib/
  main.dart
  app/
    theme.dart           // color, type, spacing tokens (see below)
    breakpoints.dart      // DeviceType enum + resolver
    router.dart           // go_router config
  screens/
    home_screen.dart
    projects_screen.dart
    project_detail_screen.dart
    design_screen.dart
    journey_screen.dart
    writing_screen.dart
    contact_screen.dart
  widgets/
    nav_bar.dart
    hero_section.dart
    status_guide_strip.dart
    project_card.dart
    frame_corner_painter.dart   // CustomPainter for bracket motif
  data/
    projects.dart          // plain Dart objects, no backend needed
    design_works.dart
```

---

## 6. `theme.dart` (starting point)

```dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  AppColors._();

  static const bg = Color(0xFF0A0D0D);
  static const surface = Color(0xFF121615);
  static const ivory = Color(0xFFECE8DC);
  static const muted = Color(0xFF8C9490);
  static const accent = Color(0xFF4FD8AE);
  static const accentDeep = Color(0xFF173B32);
  static const border = Color(0x1AECE8DC); // ~10% opacity ivory
}

class AppText {
  AppText._();

  static TextStyle get display => GoogleFonts.spaceGrotesk(
        fontWeight: FontWeight.w700,
        color: AppColors.ivory,
        letterSpacing: -0.02,
        height: 1.08,
      );

  static TextStyle get displayMedium => GoogleFonts.spaceGrotesk(
        fontWeight: FontWeight.w500,
        color: AppColors.ivory,
      );

  static TextStyle get body => GoogleFonts.inter(
        fontWeight: FontWeight.w400,
        color: AppColors.muted,
        height: 1.6,
      );

  static TextStyle get bodyStrong => GoogleFonts.inter(
        fontWeight: FontWeight.w500,
        color: AppColors.ivory,
      );

  static TextStyle get mono => GoogleFonts.ibmPlexMono(
        fontWeight: FontWeight.w400,
        color: AppColors.muted,
        letterSpacing: 0.08,
      );

  static TextStyle get monoAccent => mono.copyWith(color: AppColors.accent);
}

class AppSpacing {
  AppSpacing._();

  static const xs = 8.0;
  static const sm = 14.0;
  static const md = 20.0;
  static const lg = 32.0;
  static const xl = 48.0;
  static const xxl = 64.0;
}

class AppRadius {
  AppRadius._();

  static const control = 10.0;
  static const card = 12.0;
  static const pill = 100.0;
}

class AppTheme {
  AppTheme._();

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.accent,
          surface: AppColors.surface,
          onSurface: AppColors.ivory,
        ),
        textTheme: TextTheme(
          displayLarge: AppText.display,
          bodyLarge: AppText.body,
        ),
      );
}
```

```dart
// app/breakpoints.dart
import 'package:flutter/widgets.dart';

enum DeviceType { mobile, tablet, desktop }

DeviceType deviceOf(BuildContext context) {
  final width = MediaQuery.of(context).size.width;
  if (width < 640) return DeviceType.mobile;
  if (width < 1024) return DeviceType.tablet;
  return DeviceType.desktop;
}
```

---

## 7. Web-specific decisions

- **Renderer:** CanvasKit — prioritizes animation smoothness over initial bundle size, acceptable tradeoff for a portfolio where a brief load is expected.
- **Boot experience:** custom loading splash in `web/index.html`, removed once Flutter's first frame fires — avoids a blank-white flash before paint.
- **SEO tradeoff (flagged, not yet decided):** Flutter web renders to canvas, not real DOM, so out-of-the-box SEO is weak. `go_router` gives real URLs but not crawlable content without a prerendering step. This is the one area where **Jaspr would genuinely have an edge**, since it renders actual DOM. Worth a deliberate decision: if being found on Google matters for landing freelance/job leads, prerendering (or a Jaspr reconsideration) should happen before launch, not after.

---

## 8. Deployment

Firebase Hosting or Cloudflare Pages, both trivial with `flutter build web` output. Cloudflare Pages: free, fast. Firebase: convenient if other projects already live there.

---

## 9. Open items / next decisions

- [ ] Confirm the remaining four projects (beyond Remi and StreamVault) and their category (Mobile / SaaS / Design)
- [ ] Decide nav structure: keep flat nav or collapse Projects+Design under a "Work" parent
- [ ] Rewrite hero sub-copy and status-guide-strip content to reflect all three lanes (Mobile, SaaS, Design), not mobile-only
- [ ] Decide SEO approach (prerendering vs. accept the tradeoff vs. reconsider Jaspr for this specific project)
- [ ] Design the Projects grid/card component, with Remi as the first/featured entry
- [ ] Design the Design-work section (likely more visual-first, less prose-heavy than code projects)
- [ ] Design the Journey timeline format
