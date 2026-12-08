---
name: sam-docker-infra
description: Docker / Docker Compose / infrastructure — containerization, multi-stage builds, orchestration, production deployment. Use when writing, reviewing, refactoring, or scaffolding Dockerfiles, docker-compose files, or deployment infrastructure.
---

# Docker / Infrastructure Style

## Stack Rules
- One service per container — no multi-process containers
- Multi-stage builds to minimize image size
- Never hardcode secrets or config — use env vars and .env files
- Stateless services, ready for horizontal scaling

## Layout
```
Dockerfile                    single-service projects
docker-compose.yml            all services, profiles: infra, app, worker, gpu
deploy/docker/                multi-service projects
  api.Dockerfile  worker.Dockerfile  <engine>.Dockerfile
  config/                     postgres, redis, milvus, nginx configs
  scripts/                    entrypoints, init and repair scripts
.dockerignore  .env.example
```
- Compose profiles: `infra` (postgres, redis, minio), `app` (api, worker, web), `gpu` (engines).
- GPU only on engine services via `deploy.resources.reservations.devices`.
- Mount `$HF_HOME` read-only into engine containers.
- Makefile wraps compose: `make infra`, `make app`, `make down`, `make migrate`.

## Dockerfile
- Base images: `python:<version>-slim` for CPU services, `nvidia/cuda` runtime for GPU services. No alpine for Python.
- Pin exact tags, never `latest`. Python version matches `.python-version`.
- Multi-stage: build stage installs dependencies, final stage copies the venv and source.
- Dependencies with uv: copy `pyproject.toml` and `uv.lock` first, run `uv sync --frozen --no-dev` with a cache mount, then copy source.
- Non-root user. `HEALTHCHECK` on `/health`.
- Model weights are never baked into the image. Mount `$HF_HOME`.

## Docker Compose
- One `docker-compose.yml` with profiles. Add `docker-compose.override.yml` only for local dev bind mounts and hot reload.
- Named volumes for persistent data. `depends_on` with `condition: service_healthy`.
- Health check, restart policy, and resource limits on every service.
- Expose only the ports the host needs. Services talk over the compose network by service name.

## Environment and Config
- Use .env file for compose variable substitution
- Never put secrets in docker-compose.yml or Dockerfile
- Use Docker secrets or external secret manager for sensitive data
- Config hierarchy: defaults in image → env vars → mounted config files

## Logging
- Services log JSON to stdout. Never write logs to the container filesystem.
- Include service name and version in log context.

## Images
- Tag with git SHA and semantic version.
- `.dockerignore` excludes `.venv/`, `data/`, `outputs/`, `tmp/`, `third_party/`, `.git/`.

## Production
- Graceful shutdown: services handle SIGTERM and finish in-flight work.
- Backup plan for every named volume holding state.
- Secrets from env or a secret manager, never in compose files or images.
