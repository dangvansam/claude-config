---
name: sam-html-css-js
description: Plain HTML, CSS, and vanilla JS — self-contained demos, mockups, report pages, and prototypes with semantic markup, token-based CSS, and class-based JavaScript. Use when writing, reviewing, or scaffolding static HTML pages, single-file demos, or vanilla JavaScript.
---

# HTML / CSS / JavaScript Style

Load `sam-ui-design` for the visual system. Every page uses its tokens, themes, and fonts.

## Demos and Prototypes
- Start from `sam-ui-design/demo.html`. Keep its tokens, shell, and `ThemeController` unchanged.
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
- Colors, radius, shadow, and fonts only through the `sam-ui-design` tokens. No literals in component rules.
- BEM naming: `block__element--modifier`.
- Mobile-first: base rules for small screens, `min-width` media queries upward.
- Flexbox and grid for layout. Type sizes in px from the `sam-ui-design` scale.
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
