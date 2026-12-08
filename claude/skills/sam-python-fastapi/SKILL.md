---
name: sam-python-fastapi
description: Python with FastAPI — async REST APIs, WebSocket, Pydantic models, dependency injection, production-ready services. Use when writing, reviewing, refactoring, or scaffolding Python FastAPI services, REST APIs, or WebSocket backends.
---

# Python / FastAPI Style

## Project Structure
```
src/app/
  api/
    routes/            one router per resource
    middlewares/
    dependencies/
    websocket/
  config/
    settings.py        Pydantic Settings
  schemas/             request and response models
  services/
    <domain>/          one package per business domain
    engines/           model backends and external clients
  database/
    entities/
    repositories/
  utils/
  main.py
tests/
  api/
  services/
  fixtures/
  conftest.py
```

## FastAPI Specifics
- Use APIRouter to group endpoints by domain
- One router file per domain/resource
- Use `Depends()` for all dependency injection
- Pydantic BaseModel for every request and response schema
- Use Pydantic Settings for configuration with .env support
- Use lifespan context manager for startup/shutdown events
- Use HTTPException with proper status codes
- Use BackgroundTasks for async background work

## WebSocket
- Class-based WebSocket handlers with connect/disconnect/receive lifecycle
- Use WebSocket manager class to track active connections
- Handle disconnections gracefully with try/except
- Use JSON serialization for all WebSocket messages

## Async
- Use async/await for all I/O-bound operations
- Use asyncio.gather for parallel async calls
- Use async database drivers (asyncpg, motor, aioredis)
- Never block the event loop with sync I/O

## Schemas
- Separate Create, Update, and Response schemas
- Use Field() for validation constraints
- Use model_validator for cross-field validation
- Inherit from a common Base schema when fields overlap

## Database
- Use SQLAlchemy 2.0 async or Tortoise ORM
- Repository pattern — one repository class per model
- Service layer between routes and repositories
- Use Alembic for migrations

## Logging
- `from loguru import logger` — never print()
- Short concise messages: `logger.info("User created")`
- Log at boundaries: request in, response out, errors
- Use logger.bind() for request context

## Error Handling
- Custom exception classes inheriting from base app exception
- Global exception handler middleware
- Return consistent error response schema
- Log errors with full context before raising

## Testing
- pytest with pytest-asyncio
- Use httpx.AsyncClient for API tests
- Factory pattern for test data
- Separate unit tests (services) and integration tests (API)
