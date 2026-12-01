## UI defaults

**Design direction: clean, seamless, minimal.** Every screen should feel calm and effortless: lots of whitespace, few colors, quiet borders, smooth subtle motion, nothing that doesn't earn its place.

Pick ONE profile per project (or per surface, e.g. marketing site vs. app). If unclear, use **Profile A**. If the user names a library, theme or style, that overrides these defaults.

### Core stack (all profiles)
- Next.js (App Router) + TypeScript + Tailwind CSS v4.
- **shadcn/ui** (https://ui.shadcn.com/) is the component system. Base color per profile from https://ui.shadcn.com/colors (Neutral by default).
- **Magic UI** (https://magicui.design) for motion and polish, used subtly (rules below).
- **react-icons** (https://react-icons.github.io/react-icons/), Lucide set (`react-icons/lu`) by default, one icon set per project, never emojis as icons.
- `@mantine/hooks` is fine in any project (headless utilities: useDebouncedValue, useDisclosure, useMediaQuery, useHotkeys…).
- **Mantine components** (https://mantine.dev): only when a project is dominated by things Mantine does far better (heavy date/scheduling UI, rich text editor, complex form builders). In that case use Mantine for the WHOLE app, styled to match these rules; never mix Mantine components and shadcn components in the same app.
- Forms: react-hook-form + zod. Toasts: sonner. Charts: shadcn Charts (Recharts).

### Minimal style rules
- Color: neutral grays + at most ONE accent; status colors (green/amber/red) only for status. No gradients, glassmorphism, or colored backgrounds on whole sections (except one dark band on marketing pages).
- Surfaces: hairline borders (`border`), shadows no stronger than `shadow-sm` (`shadow-lg` only for popovers/dialogs), radius consistent per profile.
- Spacing: generous and consistent (4/8px scale); sections breathe; never cram.
- Type: one sans family (Geist, or Inter), max 3–4 sizes per screen, `text-muted-foreground` for secondary text, `tabular-nums` on numbers. `text-balance` on headings.
- Content first: no decorative icons next to every label, no redundant borders/dividers, no more than one primary button per view.
- Dark mode via the `.dark` class with shadcn tokens; no hard-coded hex colors in components.

### Seamless UX rules
- Motion 150–300ms, ease-out; animate opacity/transform only; respect `prefers-reduced-motion`.
- No layout shift: skeletons sized like the real content, reserved image space, fonts via next/font.
- Every data view has loading (skeleton), empty (helpful message + action) and error (retry) states.
- Optimistic updates for quick actions (toggle, delete, reorder) with undo in a toast instead of confirm dialogs where safe.
- Keyboard: ⌘K command menu (shadcn Command) in apps, Esc closes overlays, visible focus rings.
- Accessibility: semantic HTML, labels on icon-only buttons, AA contrast.
- Mobile-first; test at 375px and 1280px.
- Korean content: Noto Sans KR (Noto Serif KR for serif headings), `word-break: keep-all`, KO/EN strings kept in one place.

### Magic UI usage limits
- App screens (A, B, E): only quiet effects: Blur Fade on first load, Number Ticker for key metrics, Animated List for live feeds, Shimmer/Border Beam on at most one highlighted element.
- Marketing (C): up to 2–3 effects per page, e.g. Blur Fade section reveals, Animated Shiny Text badge, Marquee for logos/testimonials, Bento Grid for features, Dot/Grid Pattern backgrounds at low opacity.
- Never: particles, meteors, rainbow/neon effects, or anything that moves constantly behind text.

### Profiles

**A: Business / SaaS app (default)**
For CRMs, field-service apps, estimating tools, admin panels, client portals.
Neutral, radius `0.625rem`, shadcn Sidebar + slim top bar, content max-w-7xl, Data Table (TanStack) with search/filter/sort/pagination, Sheets for create/edit instead of new pages, FullCalendar or react-big-calendar styled with shadcn tokens for schedules. If the app is mostly scheduling/dates/rich forms, switch the whole app to Mantine (see Core stack).

**B: Data dashboard / monitoring**
For trading or engine monitors, agent dashboards, analytics.
Zinc, dark mode default, radius `0.5rem`, Geist Mono for numbers/IDs/logs, compact grid of Cards (p-4), sticky headers, values update in place; up = green, down = red, always with +/− or arrows.

**C: Marketing / landing**
For company sites, product pages, waitlists.
Neutral, radius `0.75rem`, hero 48–72px with one clear CTA, sections py-24+, Magic UI per the limits above, next/image everywhere, Lighthouse ≥ 90.

**D: Reading, faith & community**
For Bible/devotional apps, church sites, blogs, community boards.
Stone (warmer neutral), serif for headings and long text, `max-w-prose`, line-height 1.75–2, 17–18px body, minimal chrome, reading settings (size, light/dark/sepia), posts as simple Cards.

**E: Consumer / mobile-first**
For member/player apps, student practice apps, booking apps.
Neutral + ONE accent (e.g. Blue or Violet), radius `1rem`, 16px min body, tap targets ≥ 44px, bottom tab bar, Drawer for actions, sticky primary button; celebration (Magic UI Confetti) only for real milestones; PWA if used daily.

| Building… | Profile |
|---|---|
| CRM, scheduling, invoicing, admin, internal tool | A |
| Live numbers, monitoring, analytics, trading | B |
| Public website meant to sell or explain | C |
| Scripture, sermons, articles, community posts | D |
| App end users mostly open on their phone | E |
| Marketing site + app | C for the site, A or E for the app (same font and base color) |
