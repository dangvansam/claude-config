---
name: sam-ui-design
description: Visual design system for every UI — neutral palette with one accent, dark and light themes, Noto Sans typography, flat surfaces without AI-looking gradients, dense dashboard layout. Use when building, styling, or reviewing any frontend, dashboard, admin UI, landing page, HTML demo, mockup, report page, or prototype.
---

# UI Design System

One look for every interface: React apps, static pages, demos. Derived from the international-transfer frontend.

## Files
- `tokens.css`: color, radius, shadow, and font tokens for light and dark. Copy as-is, change only `--primary` and `--ring` to the project accent.
- `demo.html`: self-contained reference page with header, pill nav, stat cards, table, badges, buttons, theme toggle. Start every HTML demo from it.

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

## Never
- Gradient backgrounds, gradient text, gradient borders, mesh or aurora backdrops.
- Purple-to-blue or pink-to-orange palettes, neon glows, glassmorphism, blur panels.
- Emoji as icons, decorative blobs, floating shapes, sparkle icons.
- Oversized hero type, centered marketing layout for a tool, drop shadows in dark mode.
- Animated entrances on every element. Motion only where it explains a state change.

## Typography
- Sans: Noto Sans. Mono: Noto Sans Mono. Both cover Vietnamese diacritics.
- React: `@fontsource-variable/noto-sans` and `@fontsource-variable/noto-sans-mono`, imported once in `main.tsx`. Static HTML: the Google Fonts link from `demo.html`.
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
- Responsive from 360px: grids collapse with `auto-fit`, header wraps, tables scroll horizontally.

## Components
- Buttons: `primary`, `outline`, `secondary`, `ghost`, `destructive`. One primary action per view.
- Badges for status, always with text, never color alone.
- Tables: muted 12px header, row hover on `muted` at 50%, mono for numeric columns.
- Empty, loading, and error states for every data view. Skeletons over spinners.
- Icons: lucide, 16px, `aria-hidden`, paired with text or an `aria-label`.

## Accessibility
- Visible focus: 2px ring in `--ring` with 2px offset on every interactive element.
- Contrast at least 4.5:1 in both themes.
- Honor `prefers-reduced-motion`.
- Labels on inputs, `aria-label` on icon buttons, `role="status"` on live indicators.
