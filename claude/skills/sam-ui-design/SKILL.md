---
name: sam-ui-design
description: Visual design system for every UI — neutral palette with one accent, dark and light themes, Inter and Geist Mono typography, flat surfaces with single-hue glow accents instead of AI-looking gradients, dense dashboard layout. Use when building, styling, or reviewing any frontend, dashboard, admin UI, landing page, HTML demo, mockup, report page, or prototype.
---

# UI Design System

One look for every interface: React apps, static pages, demos. Derived from the international-transfer frontend.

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
- `backdrop-blur` only on overlays floating above content: modals scrims, floating toolbars, labels over images.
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
