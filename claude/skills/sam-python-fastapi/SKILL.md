---
name: sam-python-fastapi
description: Python FastAPI services — project layouts (single service, multi-service AI, service with database), async REST and WebSocket APIs, Pydantic, dependency injection, SQLAlchemy and Alembic, workers. Use when writing, reviewing, refactoring, or scaffolding Python FastAPI services, REST APIs, WebSocket backends, or database-backed APIs.
---

# Python / FastAPI Style

## Choose a Layout
| Project | Layout | Reference repos |
|---|---|---|
| One API wrapping LLM or model calls, no database | A. Single service | ai-nlp-service, ai-image-service |
| API plus separate GPU engines, one container per model | B. Multi-service AI | stt-service, tts-service, ocr-service |
| API with Postgres, object storage, background workers | C. Service with database | international-transfer, social-video-crawl, search-engine |

Shared rules for all layouts:
- Code lives in `src/<package>/` and is installed with `uv sync`. Import as `from <package>.x import y`. Never `sys.path.append`, never `from src.x`.
- Group business code by domain in `modules/<domain>/`, not by role. Add a module per domain, never grow a flat `services/` with dozens of files.
- Every deployable process has `main.py`, `lifecycle.py`, `settings.py`.
- Clients and engines are created in `lifecycle.py` and injected with `Depends()`. No module-level client instances.
- External services and model backends live in `clients/<capability>/`: `base.py` (abstract) + implementations + `factory.py`. Same naming in every layout.

## A. Single Service
```
src/<package>/
  core/
    settings.py          one Pydantic Settings class, the only place reading env
    lifecycle.py         lifespan: create and close clients, load models
    dependencies.py      Depends providers
    errors.py            AppError hierarchy and exception handlers
    middlewares.py       request id, process time, access log
    logging.py
  clients/               <capability>/ with base.py, implementations, factory.py
  schemas/
    base.py              BaseRequest, BaseResponse, ErrorResponse
  modules/
    <domain>/
      router.py          HTTP only: parse request, call service, return response
      schemas.py
      service.py         business logic
      prompts.py         LLM prompts, or prompts/*.md when long
      <logic>.py         classifier.py, extractor.py, corrector.py
  api/
    openai/              OpenAI-compatible endpoints when needed
    websocket/
  main.py                app factory, router registry, /health
```

## B. Multi-Service AI
```
src/<package>/
  core/
    config/              shared settings base
    errors/
    clients/             HTTP and WebSocket clients to engines
    contracts/           request and response models shared across services
    observability/       metrics, tracing
    backends/            base.py + factory.py
  api/                   gateway, CPU only
    main.py  lifecycle.py  settings.py  dependencies.py
    routes/  openai/  websocket/  streaming/
  <engine>/              one package per model server, GPU
    main.py  lifecycle.py  settings.py
    routes/  backends/  models/
deploy/docker/
  api.Dockerfile
  <engine>.Dockerfile
```
- The gateway never loads models. Engines expose small internal HTTP APIs.
- Each engine is its own compose service with its own GPU reservation.

## C. Service with Database
```
src/<package>/
  core/
    settings.py  lifecycle.py  errors.py  logging.py  middlewares.py
    container.py         composition root: builds db, adapters, services
  domain/
    enums.py  errors.py  pure business types, no framework imports
  database/
    engine.py            async engine and session factory
    entities/            SQLAlchemy ORM models
    repositories/        one repository per aggregate
  clients/
    <capability>/        storage/, llm/, ocr/, notifier/
      base.py            abstract interface that services depend on
      <impl>.py          minio.py, s3.py, openai.py, webhook.py
      factory.py         picks the implementation from settings
  modules/
    <domain>/
      router.py  schemas.py  service.py  dependencies.py
  workflows/
    base.py              Orchestrator interface
    local.py             in-process runner for dev and tests
    hatchet/             or celery/, production runner
  observability/         metrics.py, masking.py
  main.py                API entrypoint
  worker.py              worker entrypoint
migrations/
  env.py
  versions/0001_initial_schema.py
alembic.ini
```

## Database
- SQLAlchemy 2.0 async with `asyncpg`. SQLModel acceptable for simple CRUD.
- Repository per aggregate. Services depend on repositories, routes depend on services.
- Alembic migrations numbered `NNNN_description.py`. Never edit an applied migration.
- One session per request via `Depends()`. Commit in the service, not the repository.
- Transactional outbox for events that must reach external systems.
- Postgres for state, Redis for cache and locks, MinIO or S3 for files, Milvus for vectors.

## FastAPI
- `APIRouter` per module, mounted under `/api/v1`.
- `Depends()` for all injection.
- Pydantic model for every request and response. Separate Create, Update, Response.
- `Field()` constraints, `model_validator` for cross-field rules.
- `BackgroundTasks` only for short work. Long jobs go to a worker.

## WebSocket
- Connection manager class tracking active connections.
- Typed JSON message schemas, heartbeat, graceful disconnect.

## Async
- async/await for all I/O. `asyncio.gather` for parallel calls.
- Never block the event loop. Use `asyncio.to_thread` for sync model inference.

## Errors
- `AppError` base with subclasses per failure type.
- Global handlers return one `ErrorResponse` schema.
- Log with context before raising.

## Logging
- `from loguru import logger`, never print.
- Short messages with key=value context: `logger.info("Transfer created id={}", transfer_id)`.
- `logger.bind()` for request id. Mask personal data in logs.

## Testing
- pytest, pytest-asyncio, `httpx.AsyncClient` with ASGI transport.
- `tests/` mirrors `src/<package>/`: `tests/modules/<domain>/`, `tests/fixtures/`, `conftest.py`.
- Unit tests use fakes implementing `clients/<capability>/base.py`. Integration tests use a real Postgres container.
