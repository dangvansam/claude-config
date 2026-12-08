---
name: sam-fullstack-python-ai
description: Fullstack Python AI — FastAPI + WebSocket + async backend, PyTorch GPU training/inference, React + Shadcn + TypeScript frontend, Docker Compose orchestration. Use when writing, reviewing, refactoring, or scaffolding a fullstack AI project combining FastAPI backend, PyTorch ML, and React frontend.
---

# Fullstack Python AI Style

## Stack Rules
- Efficient GPU utilization, production-ready deployment

## Project Structure
```
project/
  src/
    app/
      api/
        routes/
        middlewares/
        dependencies/
        websocket/
      config/
        settings.py
      schemas/
      services/
        <domain>/
        engines/
      database/
        entities/
        repositories/
      utils/
      main.py
    ml/
      models/
        architectures/
        layers/
      training/
        trainers/
        callbacks/
        losses/
      inference/
        predictors/
        postprocessors/
      data/
        datasets/
        transforms/
        loaders/
      utils/
  web/
    src/
      components/
        ui/
        common/
        layouts/
        pages/
      hooks/
      services/
      store/
      types/
      lib/
      api/
      App.tsx
      main.tsx
    Dockerfile
    package.json
    components.json
  tests/
    api/
    services/
    ml/
    fixtures/
    conftest.py
  configs/
  prompts/
  assets/
  scripts/
  docker/
  docs/
  pyproject.toml
  uv.lock
  Dockerfile
  docker-compose.yml
  docker-compose.prod.yml
  .env.example
```

---

## Backend — FastAPI + WebSocket + Async

### API Design
- Use APIRouter to group endpoints by domain
- One router file per domain/resource
- Use `Depends()` for all dependency injection
- Pydantic BaseModel for every request and response schema
- Use Pydantic Settings for configuration with .env support
- Use lifespan context manager for startup/shutdown and model loading
- Use BackgroundTasks for async training triggers and long jobs

### WebSocket
- Class-based WebSocket manager to track active connections
- Separate handler class per WebSocket namespace (training progress, inference stream, notifications)
- JSON protocol for all messages with typed message schemas
- Heartbeat/ping-pong for connection health
- Broadcast training metrics and inference results in real-time
- Handle disconnections gracefully with try/except

### Async
- async/await for all I/O: database, file, HTTP, message queue
- asyncio.gather for parallel async calls
- Async database drivers: asyncpg, motor, aioredis
- Never block event loop — offload CPU-heavy ML work to thread/process pool
- Use asyncio.to_thread() for sync ML inference calls

### Schemas
- Separate Create, Update, Response schemas per resource
- ML-specific schemas: TrainingConfig, InferenceRequest, InferenceResponse, TrainingProgress
- Use Field() for validation constraints
- Use model_validator for cross-field validation

### Database
- SQLAlchemy 2.0 async or Tortoise ORM
- Repository pattern — one repository class per model
- Service layer between routes and repositories
- Alembic for migrations
- Store experiment metadata, model versions, training runs

### Error Handling
- Custom exception classes: AppException, ModelNotFoundError, InferenceError, TrainingError
- Global exception handler middleware
- Consistent error response schema across API and WebSocket
- Log errors with full context before raising

### Logging
- `from loguru import logger` — never print()
- Short messages: `logger.info("Training started model=resnet epoch=1")`
- Log at boundaries: request in, response out, training start/end, inference latency
- Use logger.bind() for request and experiment context

---

## ML — PyTorch Training + Inference + GPU

### Model Design
- One model class per file inheriting nn.Module
- Keep forward() clean — delegate complex blocks to separate layer classes
- Config dataclass or Pydantic model for all hyperparameters
- Separate model definition from training logic completely
- Support multi-GPU with DataParallel or DistributedDataParallel

### Training Pipeline
- Trainer class that owns the full training loop
- Callback system: logging, checkpointing, early stopping, WebSocket progress broadcast
- Config-driven: learning rate, batch size, epochs, GPU selection from config
- Mixed precision training (torch.cuda.amp) by default
- Gradient accumulation for large batch simulation
- Resume from checkpoint support

### GPU Management
- GPU device manager class: detect, select, allocate GPUs
- Use torch.cuda.is_available() checks in device manager, not scattered in code
- Memory monitoring: log GPU memory at training start, peak, and end
- Clear GPU cache between experiments: torch.cuda.empty_cache()
- Support CPU fallback when no GPU available
- Pin memory in DataLoader for faster GPU transfer

### Data Pipeline
- Custom Dataset class per data source
- Transform classes — composable, reusable, configurable
- DataLoader with num_workers, pin_memory=True, persistent_workers
- Separate train/val/test split logic into DataSplitter class
- Prefetch and async data loading

### Inference
- Predictor class: loads model, manages device, runs inference
- Batch inference with configurable batch size
- Pre/post processing as separate pipeline classes
- Model versioning: load by version tag, path, or latest
- torch.no_grad() context and model.eval() in all inference paths
- Use torch.compile() for production inference optimization

### Experiment Tracking
- Use MLflow, W&B, or Opik for tracking
- Log all hyperparameters, metrics, artifacts, and model checkpoints
- Reproducibility: seed everything, log git hash and full config
- Model registry for versioned model deployment

---

## Frontend — React + Shadcn + TypeScript

### Components
- Functional components with hooks for UI
- Shadcn/ui for all base components — never build from scratch what Shadcn provides
- One component per file, PascalCase naming
- Props defined as TypeScript interface: `{ComponentName}Props`
- Keep components small, extract sub-components early
- Separate container (logic) and presentational (UI) components

### Shadcn/ui
- Use `components.json` configuration for project setup
- Import from `@/components/ui/` — keep Shadcn components in ui/ directory
- Compose complex UI from Shadcn primitives: Dialog, Sheet, Table, Form, Card
- Use Shadcn Form with react-hook-form and zod validation
- Customize theme via CSS variables in globals.css
- Use cn() utility from `@/lib/utils` for conditional class merging

### AI/ML-Specific UI
- Real-time training dashboard: loss charts, metric tables, GPU usage
- WebSocket hook for live training progress updates
- Inference playground: input form, streaming response, result display
- Model management page: list versions, deploy, compare metrics
- Use recharts or visx for training metric visualization

### Hooks
- Custom hooks for reusable logic: `useWebSocket`, `useTraining`, `useInference`, `useModelStatus`
- WebSocket hook: connect, reconnect, typed message handling, connection state
- One hook per file in hooks/ directory
- Return typed objects for clarity

### Services
- Class-based services: `TrainingService`, `InferenceService`, `ModelService`
- Singleton instances exported from files
- Axios wrapper class for HTTP — never raw fetch in components
- WebSocket service class managing connection lifecycle

### State Management
- Zustand for global state: auth, theme, notifications
- TanStack Query for server state: models, experiments, results
- Local useState for component-scoped UI state
- Never duplicate server state into global store

### TypeScript
- Strict mode, no `any` — ever
- Shared types for API contracts matching backend Pydantic schemas
- Interfaces in types/ directory
- Generics for reusable utility types

### Styling
- Tailwind CSS via Shadcn configuration
- CSS variables for theming in globals.css
- Mobile-first responsive with Tailwind breakpoints
- Use cn() for conditional classes, never string concatenation

---

## Docker / Docker Compose

### Container Architecture
```
services:
  backend:     Python FastAPI (CPU routes + async)
  ml-worker:   PyTorch GPU training/inference worker
  web:         React static build served by nginx
  db:          PostgreSQL
  redis:       Cache + message broker
  nginx:       Reverse proxy + SSL termination
```

### Backend Dockerfile
- Multi-stage: builder (install deps) → production (copy app)
- Use python:3.11-slim as base
- Install PyTorch with proper CUDA version in ml-worker
- Non-root user in production
- HEALTHCHECK on /health endpoint

### ML Worker Dockerfile
- Base: nvidia/cuda with Python
- Install PyTorch matching CUDA version
- Mount model weights as volumes, not baked into image
- GPU resource reservation in compose

### Frontend Dockerfile
- Multi-stage: node build → nginx serve
- Build with `npm run build`
- Serve static files with nginx:alpine
- Copy custom nginx.conf for SPA routing

### Docker Compose
- GPU access for ml-worker: deploy.resources.reservations.devices
- Named volumes: model-weights, training-data, postgres-data
- Custom network isolating web from database
- Redis for training job queue and real-time pub/sub
- Health checks with proper intervals on all services
- .env file for all configuration
- Override file for local dev with bind mounts and hot reload

### Dev vs Prod
- Dev: bind mounts, hot reload, debug ports exposed, GPU optional
- Prod: built images, resource limits, restart policies, GPU required for ml-worker
- Use docker-compose.override.yml for dev-specific config

---

## Communication Patterns

### API ↔ ML Worker
- Redis queue for training job submission
- WebSocket broadcast for real-time training progress
- REST endpoints for inference (sync) and training (async trigger)
- Shared model storage via named volume or object storage

### Frontend ↔ Backend
- REST API for CRUD operations
- WebSocket for real-time: training progress, inference streaming, notifications
- TanStack Query for data fetching with automatic cache invalidation
- Typed API contracts matching between Pydantic and TypeScript interfaces

### Testing
- Backend: pytest + pytest-asyncio, httpx.AsyncClient for API tests
- ML: test forward pass, data pipeline, inference predictor with known pairs
- Frontend: React Testing Library, mock services
- E2E: Playwright for full flow tests
- Use small model configs and tiny datasets for fast test runs
