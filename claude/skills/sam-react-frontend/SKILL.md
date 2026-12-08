---
name: sam-react-frontend
description: React frontend — TypeScript strict, Shadcn/ui and Tailwind, functional components, hooks, class-based services, Zustand and TanStack Query. Use when writing, reviewing, refactoring, or scaffolding React or TypeScript frontend code, dashboards, or admin UIs.
---

# React / Frontend Style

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
- Tailwind through the Shadcn config. Theme with CSS variables in `globals.css`.
- `cn()` for conditional classes, never string concatenation.
- Mobile-first breakpoints.

## Performance
- Lazy load routes with `React.lazy` and `Suspense`.
- `useMemo`, `useCallback`, `React.memo` only after profiling.
- Virtualize long lists.

## Testing
- React Testing Library for components. Test user behavior, mock services.
- Playwright for end to end flows.
