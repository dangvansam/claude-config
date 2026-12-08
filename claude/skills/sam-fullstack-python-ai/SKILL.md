---
name: sam-fullstack-python-ai
description: Fullstack AI application — how FastAPI backend, PyTorch ML workers, React frontend, and Docker Compose fit together, with real-time training and inference flows. Use when building or extending a project that combines a FastAPI backend, GPU model serving or training, and a React UI.
---

# Fullstack Python AI Style

Load the per-stack skills and follow them. This skill only covers how the parts connect.

| Part | Skill |
|---|---|
| Backend | `sam-python-fastapi` (layout A, B, or C) |
| Training and inference | `sam-python-deep-learning` |
| Frontend | `sam-react-frontend` |
| Visual design | `sam-ui-design` |
| Containers | `sam-docker-infra` |

## Project Structure
```
project/
  src/<package>/         backend, layout A, B, or C
    ml/                  training and inference, when the project trains models
  web/                   React + Shadcn frontend
  tests/
  configs/
  prompts/
  scripts/
    eval/  data/
  deploy/docker/         api.Dockerfile, worker.Dockerfile, <engine>.Dockerfile, web.Dockerfile
  migrations/            layout C only
  docs/
  pyproject.toml  uv.lock  Makefile
  docker-compose.yml  .env.example
```

## Services
```
api          FastAPI, CPU only, never loads models
worker       GPU training and batch inference jobs
<engine>     GPU model server, one per model
web          React static build served by nginx
postgres     state
redis        job queue, pub/sub, cache
```

## API and Worker
- Training and long inference: API enqueues a job, returns a job id, worker runs it.
- Short inference: API calls the engine over HTTP through a client class.
- Worker publishes progress to Redis pub/sub. API relays it over WebSocket.
- Job state, model versions, and run metadata live in Postgres.
- Models and checkpoints are shared through `$HF_HOME` and a named volume, never copied between containers.

## Frontend and Backend
- REST for CRUD, WebSocket for training progress, inference streaming, and notifications.
- TypeScript types mirror Pydantic schemas. Change both in the same commit.
- One WebSocket handler class per channel, typed JSON messages, heartbeat.
- TanStack Query invalidates on job completion events.

## AI Screens
- Training dashboard: loss and metric charts with recharts, GPU usage, live over WebSocket.
- Inference playground: input form, streaming output, result view.
- Model management: versions, metrics comparison, deploy action.

## Errors
- One error schema across REST and WebSocket.
- Domain errors: `ModelNotFoundError`, `InferenceError`, `TrainingError`, all subclasses of `AppError`.

## Testing
- Backend and ML tests follow their skills, with tiny model configs on CPU.
- Playwright covers one full flow: submit job, watch progress, see result.
