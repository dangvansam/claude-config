---
description: Node.js backend — TypeScript, Express/Fastify, class-based services, REST APIs, WebSocket, production-grade
---

# Node.js / Backend Style

## Core Rules
- Zero comments — no inline, block, TODO, FIXME
- No leading underscores: no `_validate()`, no `_dbClient`
- TypeScript strict mode — always
- Class-based, OOP design — always
- SOLID principles, dependency injection, atomic methods

## Project Structure
```
src/
  controllers/
  services/
  repositories/
  models/
  middlewares/
  routes/
  config/
  types/
  utils/
  app.ts
  server.ts
```

## Architecture
- Controller → Service → Repository pattern
- Controllers handle HTTP request/response only
- Services contain business logic
- Repositories handle database operations
- Use interfaces for all service and repository contracts

## Classes and DI
- Every service, repository, controller is a class
- Use constructor injection for dependencies
- Use a DI container (tsyringe, inversify) for large projects
- Singleton services, transient controllers

## Express / Fastify
- Use Router to group routes by domain
- Middleware classes with handle() method
- Validation middleware using Zod or Joi schemas
- Error handling middleware as the last middleware
- Use helmet, cors, rate-limiting in production

## WebSocket
- Class-based WebSocket handler per namespace
- Connection manager class to track clients
- JSON protocol for all messages
- Heartbeat/ping-pong for connection health
- Graceful reconnection support

## Database
- Use Prisma, TypeORM, or Drizzle with class-based repositories
- One repository class per entity
- Migrations managed by ORM tooling
- Connection pooling configured per environment

## Logging
- Use winston or pino — never console.log in production
- Structured JSON logging
- Request ID correlation across log entries
- Short messages: `logger.info("Order created", { orderId })`

## Error Handling
- Custom error classes extending base AppError
- Global error handler middleware
- Consistent error response format: `{ status, message, code }`
- Never expose stack traces in production responses

## Testing
- Jest or Vitest with supertest for API tests
- Mock repositories, not services
- Factory functions for test data
- Separate unit (services) and integration (API) tests
