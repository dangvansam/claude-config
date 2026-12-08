---
description: Go backend — struct-based OOP, interfaces, clean architecture, high-performance services
---

# Go Style

## Core Rules
- Zero comments — no inline, block, TODO, FIXME
- No leading underscores: no `_helper()`, no `_config`
- Struct-based design with methods — Go's OOP
- Interfaces for contracts, composition over inheritance
- SOLID principles, atomic functions, scalable design

## Project Structure
```
cmd/
  server/
    main.go
internal/
  handler/
  service/
  repository/
  model/
  middleware/
  config/
pkg/
  utils/
```

## Architecture
- Handler → Service → Repository pattern
- Handlers handle HTTP, Services handle logic, Repositories handle data
- Use interfaces for all service and repository contracts
- Accept interfaces, return structs
- Keep main.go thin — wire dependencies and start server

## Structs and Methods
- Use structs with methods for OOP-like design
- Constructor functions: `NewUserService(repo UserRepository) *UserService`
- Group related behavior on the same struct
- Use embedded structs for composition

## Interfaces
- Define interfaces where they are consumed, not where they are implemented
- Keep interfaces small — 1-3 methods
- Use interface composition for larger contracts
- Mock interfaces for testing

## Naming
- PascalCase for exported, camelCase for unexported
- Short receiver names: `(s *UserService)`, `(h *Handler)`
- Package names are lowercase, single word
- Avoid stuttering: `user.User` not `user.UserStruct`

## Error Handling
- Return errors, never panic in library/service code
- Wrap errors with context: `fmt.Errorf("create user: %w", err)`
- Custom error types for domain errors
- Handle errors at the caller, not deep inside

## HTTP
- Use chi, gin, or echo router
- Middleware as functions or struct methods
- Request validation with struct tags
- Consistent JSON response format

## Logging
- Use zerolog or zap — never fmt.Println in production
- Structured logging with fields
- Short messages: `log.Info().Str("userId", id).Msg("created")`
- Request-scoped logger via context

## Concurrency
- Use goroutines and channels appropriately
- Use errgroup for parallel operations with error handling
- Use context.Context for cancellation and timeouts
- Protect shared state with sync.Mutex or channels

## Testing
- Table-driven tests
- Mock interfaces with mockgen or hand-written mocks
- Use testify for assertions
- Separate unit and integration tests with build tags
