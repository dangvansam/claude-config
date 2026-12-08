---
name: sam-frontend
description: All frontend and UI work — the visual design system (neutral palette with one accent, dark and light themes, Inter and Geist Mono, single-hue glow accents instead of AI-looking gradients, dense dashboard layout), React with TypeScript, Shadcn/ui, Tailwind, Zustand and TanStack Query, and plain HTML, CSS, vanilla JS demos. Use when building, styling, or reviewing any frontend, React or TypeScript UI code, dashboard, admin UI, landing page, static HTML page, single-file demo, mockup, report page, or prototype.
---

# Frontend Style

One look for every interface: React apps, static pages, demos. Derived from the international-transfer frontend.

- Part 1, Design System: applies to everything.
- Part 2, React: apps under `web/`.
- Part 3, HTML: demos, mockups, static pages.

# Part 1. Design System

## Files
- `tokens.css`: color, radius, shadow, and font tokens for light and dark. Copy as-is, change only `--primary`, `--ring`, and the `--glow*` tokens to the project accent.
- `demo.html`: self-contained reference page with header, glow tile, pill nav, stat cards, table, badges, buttons, theme toggle. Start every HTML demo from it.

## Theme
- Dark and light always ship together. Theme is the `dark` class on `<html>` plus `color-scheme`.
- Default dark. The user's choice persists in `localStorage` under `theme`.
- A sun or moon icon button in the header toggles it.
- Every color comes from a token as `hsl(var(--token))`. No hex or rgb literals in components.
- Check both themes before calling a screen done.

## Color
- Neutral grayscale surfaces with zero saturation. One accent color, used for primary actions, focus rings, and active state only.
- Status tints: background is the status color at 15% opacity, text is the status color. `success`, `warning`, `danger`, `info`, plus a neutral variant.
- Charts use `--chart-1` to `--chart-5` in order.
- Depth comes from borders and surface steps (`background`, `surface`, `card`), not from color.

## Glow Accents
The one allowed use of gradient and blur. Kept to a few focal points per screen.
- Glow tile: brand mark or stage icon. Accent halo at 15%, face with a vertical gradient from `--glow-from` to `--glow-to`, `--shadow-glow`.
- Glow button: the single hero action of a screen, fully round, same gradient and shadow, 4px accent ring growing to 8px on hover.
- Progress rails, scan sweeps, and live indicators may fade within the accent hue or to transparent.
- Dot-grid backdrop for canvas or flow views, drawn with a radial gradient at low opacity.
- `backdrop-blur` only on overlays floating above content: modal scrims, floating toolbars, labels over images.
- Rules: one hue per gradient (light to dark of the accent, or accent to transparent), vertical or along the direction of travel. Regular buttons, cards, and page backgrounds stay flat.

## Never
- Multi-hue gradients: purple to blue, pink to orange, rainbow. Gradient text. Mesh or aurora backdrops.
- Gradient page or card backgrounds, glassmorphism panels as the main surface, neon outlines.
- Emoji as icons, decorative blobs, floating shapes, sparkle icons.
- Oversized hero type, centered marketing layout for a tool, card drop shadows in dark mode.
- Animated entrances on every element. Motion only where it explains a state change.

## Typography
- Sans: Inter. Mono: Geist Mono. Both cover Vietnamese diacritics.
- `font-feature-settings: "cv11", "ss01"` on `body`.
- React: `@fontsource-variable/inter` and `@fontsource-variable/geist-mono`, imported once in `main.tsx`. Static HTML: the Google Fonts link from `demo.html`.
- Base size 14px. Scale: 11, 12, 13, 14, 16, 18, 20, 24. Dense UI lives on 12 and 14.
- Weights: 400 body, 500 labels and buttons, 600 titles. No 800 or 900.
- `letter-spacing: -0.01em` on titles only.
- Mono with `tabular-nums` for ids, numbers, amounts, timestamps, code.
- `<html lang="vi">` for Vietnamese content. Sentence case, no all-caps labels.

## Shape and Space
- `--radius: 0.75rem`. Cards `1rem`, buttons and inputs `calc(var(--radius) - 2px)`, badges and nav pills fully round.
- Cards: 1px border, `--shadow-card` in light, no shadow in dark, 16px padding.
- 4px spacing grid. 12px gaps between cards, 16px page padding.
- Controls 36px high, small 32px, icon buttons 36px square.

## Layout
- App shell: fixed header with brand, pill navigation, status and theme toggle on the right. Content scrolls under it.
- Full-width working area, `max-width: 1760px`. No narrow centered column for tools.
- Information density over whitespace. Tables, stat cards, and split panes over marketing sections.

## Responsive
- Mobile-first. Tailwind breakpoints: `sm` 640, `md` 768, `lg` 1024, `xl` 1280, `2xl` 1536. Design targets: 360, 768, 1280, 1760.
- Grids collapse with `auto-fit` and `minmax`, never fixed column counts without breakpoints.
- Below `md`: header wraps, pill nav scrolls horizontally, split panes stack, side panels become sheets.
- Tables scroll horizontally inside their card. Never shrink text below 12px to fit.
- Touch targets at least 44px on touch layouts, 36px on pointer layouts.
- `100dvh` for full-height shells. Fluid spacing with `clamp()` only for page padding and headings.
- No horizontal page scroll at any width.

## Components
- Source order: 1. Shadcn/ui (Radix primitives), 2. a 21st.dev component restyled to these tokens, 3. custom built from Shadcn primitives. Never a second UI kit (MUI, Ant, Chakra, Bootstrap).
- Anything imported from outside is restyled before use: tokens, Inter and Geist Mono fonts, radius, no foreign colors or gradients.
- Buttons: `primary`, `outline`, `secondary`, `ghost`, `destructive`, `glow`. One primary action per view, at most one glow button per screen.
- Badges for status, always with text, never color alone.
- Tables: muted 12px header, row hover on `muted` at 50%, mono for numeric columns.
- Forms: label above input, helper or error text below, validation on blur and submit.
- Dialogs for confirmation and short forms, sheets for detail and long forms, tooltips for icon-only controls.
- Empty, loading, and error states for every data view. Skeletons over spinners.
- Charts: recharts in React, inline SVG in static HTML, `--chart-*` tokens, direct labels over legends when possible.

## Icons
- lucide only: `lucide-react` in React, inline lucide SVG paths in static HTML.
- 16px in controls and text, 20px in navigation, 24px or more only inside a glow tile or empty state.
- `stroke-width` 2, 2.5 inside glow tiles. `currentColor`, never a hardcoded color.
- `aria-hidden` when paired with text, `aria-label` on the button when alone.
- No emoji, no mixed icon sets, no filled and outline icons in one view.

## Motion
- 150ms color and opacity transitions on interactive elements. 200 to 300ms for dialogs, sheets, and panel reveals.
- `motion` (framer) in React only for layout and presence animation. CSS transitions for everything else.
- Looping animation only on live indicators.

## Standards
- WCAG 2.2 AA for contrast, focus, target size, and keyboard access.
- Radix behavior for overlays: focus trap, escape to close, focus return.
- Semantic HTML first, ARIA only where semantics fall short.
- Vietnamese number and date formats in Vietnamese UIs: `1.284`, `12.500,00`, `08/12/2026`.

## Skills to Use
These tokens and rules override any aesthetic direction another skill suggests.

| Need | Skill or tool |
|---|---|
| Add, compose, or fix Shadcn components | `shadcn` |
| Find a component Shadcn lacks | `21st` search, then restyle to tokens |
| Transitions for dropdowns, modals, tabs, toasts | `transitions-dev` |
| Charts and dashboards | `dataviz` |
| Usability and hierarchy review | `design:design-critique` |
| WCAG audit | `design:accessibility-review` |
| UX copy, labels, error messages | `design:ux-copy` |
| Visual check in both themes and widths | `chrome-devtools-mcp` or `playwright` screenshots |

## Accessibility
- Visible focus: 2px ring in `--ring` with 2px offset on every interactive element.
- Contrast at least 4.5:1 in both themes.
- Honor `prefers-reduced-motion`.
- Labels on inputs, `aria-label` on icon buttons, `role="status"` on live indicators.

# Part 2. React

## Project Structure
```
web/
  src/
    components/
      ui/              Shadcn components, generated, not hand-edited
      common/
      layouts/
      pages/
    hooks/
    services/          class-based API and WebSocket services
    store/             Zustand stores
    types/             API contracts matching backend schemas
    lib/               utils.ts with cn()
    App.tsx
    main.tsx
  components.json
  package.json
  Dockerfile
```

## Components
- Functional components with hooks. One component per file, PascalCase file and name.
- Props as a TypeScript interface named `{ComponentName}Props`, destructured in the signature.
- Small components. Container components hold logic, presentational components render.
- Shadcn/ui for every base element. Never rebuild what Shadcn provides.
- Compose from primitives: Dialog, Sheet, Table, Form, Card.
- Forms: Shadcn Form with react-hook-form and zod.

## Hooks
- One custom hook per file in `hooks/`. Hooks own state and effects, never markup.
- Return typed objects, not arrays.
- `useWebSocket` handles connect, reconnect, typed messages, and connection state.

## Services
- Class-based services for all API calls and business logic, one per domain.
- One HTTP client class wrapping axios with interceptors and typed generics. Never raw fetch in components.
- WebSocket service class owns the connection lifecycle.
- Base URLs from environment variables.

## State
- TanStack Query for server state.
- Zustand for global client state: auth, theme, notifications.
- `useState` for component-local state.
- Never copy server state into a store.

## TypeScript
- Strict mode. No `any`.
- Types in `types/` mirror backend Pydantic schemas.
- Union types for fixed value sets.

## Styling
- Tailwind through the Shadcn config, `new-york` style, `darkMode: ["class"]`.
- `globals.css` holds the tokens from `tokens.css`. Tailwind colors map to `hsl(var(--token))`.
- Fonts: import `@fontsource-variable/inter` and `@fontsource-variable/geist-mono` in `main.tsx`, set `fontFamily.sans` and `fontFamily.mono` in the Tailwind config.
- `cn()` for conditional classes, never string concatenation.
- Variants with `class-variance-authority`. Status variants use `bg-<color>-500/15 text-<color>-800 dark:text-<color>-300`.
- Gradient and blur only in the glow components of the design system: `GlowTile`, the `glow` button variant, accent rails, overlay blur. No multi-hue gradients, no arbitrary hex colors.

## Theme
- `store/theme.ts`: Zustand store with `persist`, key `theme`, `mode: "dark" | "light"`, default `dark`, `toggle()`.
- `hooks/useThemeClass.ts`: toggles the `dark` class and `colorScheme` on `document.documentElement`. Called once in `App.tsx`.
- Theme toggle button in the layout header with sun and moon icons from lucide.

## Performance
- Lazy load routes with `React.lazy` and `Suspense`.
- `useMemo`, `useCallback`, `React.memo` only after profiling.
- Virtualize long lists.

## Testing
- React Testing Library for components. Test user behavior, mock services.
- Playwright for end to end flows.

# Part 3. HTML, CSS, Vanilla JS

## Demos and Prototypes
- Start from `demo.html`. Keep its tokens, shell, and `ThemeController` unchanged.
- One self-contained `.html` file: inline `<style>` and `<script>`, no build step, no framework, no CDN scripts.
- Only external request allowed: the Google Fonts link for Inter and Geist Mono.
- Save demos under `docs/demos/` when they document the project, `tmp/` when they are throwaway.
- Realistic Vietnamese sample data. No lorem ipsum.
- Charts as inline SVG using `--chart-*` tokens.
- Open the page in both themes and at 360px width before handing it over.

## HTML
- Semantic tags: header, nav, main, section, article, aside, footer. Heading levels in order.
- `data-action` attributes as JS hooks. No inline styles, no inline event handlers.
- Forms: `label` bound with `for`, correct input types, `required` where needed.
- No wrapper divs without a layout purpose.

## CSS
- Colors, radius, shadow, and fonts only through the design tokens. No literals in component rules.
- BEM naming: `block__element--modifier`.
- Mobile-first: base rules for small screens, `min-width` media queries upward.
- Flexbox and grid for layout. Type sizes in px from the type scale.
- Low specificity: single class selectors, no `!important` outside the reduced-motion rule, no deep nesting.

## JavaScript
- One controller class per behavior, constructed with its dependencies, started at the bottom of the script.
- No free functions. `const` by default, never `var`. async/await, never raw callbacks.
- Event delegation on a parent with `closest('[data-action="..."]')`.
- HTTP through one client class wrapping `fetch`.
- `CustomEvent` for communication between controllers.
- Cache element references. `requestAnimationFrame` for animation, debounce scroll and resize handlers.

## Multi-Page Sites
Single demos stay in one file. Static sites with several pages split into:
```
index.html
assets/
  css/        tokens.css, base.css, components/, layouts/
  js/         app.js, components/, services/
  images/
```
- ES modules with `import` and `export`, one class per file.
- Images with `loading="lazy"`, scripts with `defer`.
