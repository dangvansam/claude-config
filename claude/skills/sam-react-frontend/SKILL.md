---
name: sam-react-frontend
description: React frontend — TypeScript strict, Shadcn/ui and Tailwind, functional components, hooks, class-based services, Zustand and TanStack Query. Use when writing, reviewing, refactoring, or scaffolding React or TypeScript frontend code, dashboards, or admin UIs.
---

# React / Frontend Style

Load `sam-ui-design` for the visual system: tokens, themes, typography, and what to avoid.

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
- `globals.css` holds the tokens from `sam-ui-design/tokens.css`. Tailwind colors map to `hsl(var(--token))`.
- Fonts: import `@fontsource-variable/noto-sans` and `@fontsource-variable/noto-sans-mono` in `main.tsx`, set `fontFamily.sans` and `fontFamily.mono` in the Tailwind config.
- `cn()` for conditional classes, never string concatenation.
- Variants with `class-variance-authority`. Status variants use `bg-<color>-500/15 text-<color>-800 dark:text-<color>-300`.
- Gradient and blur only in the glow components from `sam-ui-design`: `GlowTile`, the `glow` button variant, accent rails, overlay blur. No multi-hue gradients, no arbitrary hex colors.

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
