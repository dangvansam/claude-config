---
name: sam-html-css-js
description: Plain HTML, CSS, and vanilla JS — self-contained demos, mockups, report pages, and prototypes with semantic markup, token-based CSS, and class-based JavaScript. Use when writing, reviewing, or scaffolding static HTML pages, single-file demos, or vanilla JavaScript.
---

# HTML / CSS / JavaScript Style

Load `sam-ui-design` for the visual system. Every page uses its tokens, themes, and fonts.

## Demos and Prototypes
- Start from `sam-ui-design/demo.html`. Keep its tokens, shell, and `ThemeController` unchanged.
- One self-contained `.html` file: inline `<style>` and `<script>`, no build step, no framework, no CDN scripts.
- Only external request allowed: the Google Fonts link for Noto Sans and Noto Sans Mono.
- Save demos under `docs/demos/` when they document the project, `tmp/` when they are throwaway.
- Realistic Vietnamese sample data. No lorem ipsum.
- Charts as inline SVG using `--chart-*` tokens.
- Open the page in both themes and at 360px width before handing it over.

## Stack Rules
- Semantic HTML, accessible markup
- Mobile-first responsive design
- Vanilla JS: class-based, modular

## HTML
- Use semantic tags: header, nav, main, section, article, aside, footer
- Accessible: proper aria labels, alt text, role attributes
- Use data attributes for JS hooks: `data-action="toggle"`
- Never use inline styles or inline event handlers
- Keep markup clean — no unnecessary wrapper divs
- Use proper heading hierarchy (h1 → h2 → h3)
- Forms: use label with for, proper input types, required attribute

## CSS
- Mobile-first: write base styles for mobile, add media queries for larger screens
- Colors, radius, shadow, and fonts only through the `sam-ui-design` tokens. No literals in component rules.
- BEM naming: `block__element--modifier`
- Use flexbox and grid — no floats for layout
- Use rem for font sizes, em for component spacing
- Use clamp() for fluid typography
- Keep specificity low — avoid !important and deep nesting
- One CSS file per component or section

## JavaScript (Vanilla)
- Use ES6+ modules: import/export
- Class-based design for all components and services
- camelCase for variables/functions, PascalCase for classes
- Use const by default, let when reassignment needed, never var
- Use async/await for async operations, never raw callbacks
- Use template literals for string interpolation
- Use destructuring for objects and arrays
- Event delegation on parent elements, not individual items
- Use fetch API with a wrapper class for HTTP calls
- One controller class per behavior, constructed with its dependencies, started at the bottom of the script
- Use CustomEvent for component communication

## File Structure
For multi-page static sites. Single demos stay in one file.
```
assets/
  css/
    base/
    components/
    layouts/
    utilities/
    main.css
  js/
    components/
    services/
    utils/
    app.js
  images/
  fonts/
index.html
```

## Performance
- Lazy load images with loading="lazy"
- Defer non-critical JS with defer attribute
- Minimize DOM queries — cache element references
- Use requestAnimationFrame for animations
- Debounce scroll and resize handlers

## Accessibility
- Keyboard navigable: all interactive elements focusable
- Color contrast ratio: minimum 4.5:1
- Screen reader friendly: proper ARIA, live regions
- Skip navigation link
- Focus management for modals and dynamic content
