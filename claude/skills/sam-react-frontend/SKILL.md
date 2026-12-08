---
name: sam-react-frontend
description: React frontend — TypeScript, functional components, hooks, service layers, state management, responsive UI. Use when writing, reviewing, refactoring, or scaffolding React or TypeScript frontend code.
---

# React / Frontend Style

## Stack Rules
- TypeScript strict mode — always
- Class-based service layers for business logic
- Functional components with hooks for UI

## Project Structure
```
src/
  components/
    common/
    layouts/
    pages/
  hooks/
  services/
  store/
  types/
  utils/
  api/
  assets/
  styles/
  App.tsx
  main.tsx
```

## Components
- Functional components with hooks
- One component per file, file name matches component name
- PascalCase for component names and files
- Props defined as TypeScript interface, named `{ComponentName}Props`
- Destructure props in function signature
- Keep components small — extract sub-components early
- Separate container (logic) and presentational (UI) components

## Hooks
- Custom hooks for reusable logic: `useAuth`, `useApi`, `useDebounce`
- One hook per file in hooks/ directory
- Hooks handle state and side effects, not UI rendering
- Return typed objects, not arrays, for clarity

## Services
- Class-based services for all business logic and API calls
- One service class per domain: `AuthService`, `UserService`
- Services are singleton instances exported from their files
- Use axios or fetch wrapper class for HTTP — never raw fetch in components

## State Management
- Use Zustand or Redux Toolkit for global state
- Local state with useState for component-scoped data
- Server state with React Query / TanStack Query
- Never duplicate server state into global store

## Styling
- CSS Modules or Tailwind CSS — no global CSS leaking
- Responsive design with mobile-first approach
- Use design tokens / CSS variables for theming
- BEM naming if using plain CSS modules

## TypeScript
- Strict mode, no `any` type — ever
- Define interfaces for all data shapes in types/ directory
- Use generics for reusable utility types
- Enum or union types for fixed value sets

## API Layer
- Centralized API client class with interceptors
- Type-safe request/response with generics
- Error handling at API layer, not in components
- Use environment variables for base URLs

## Performance
- React.memo for expensive pure components
- useMemo and useCallback only when profiling shows need
- Lazy loading with React.lazy and Suspense for routes
- Virtual scrolling for long lists

## Testing
- React Testing Library for component tests
- Mock services, not components
- Test user interactions, not implementation details
- Cypress or Playwright for E2E tests
