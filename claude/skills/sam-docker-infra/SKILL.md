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
- Use official slim/alpine base images
- Multi-stage builds: build stage → production stage
- Order layers by change frequency (least changing first)
- Copy dependency files before source code for better caching
- Use specific version tags, never `latest`
- Run as non-root user in production
- Use HEALTHCHECK instruction
- Minimize layer count — combine related RUN commands with &&

## Docker Compose
- One compose file per environment: docker-compose.yml, docker-compose.prod.yml
- Use override files: docker-compose.override.yml for local dev
- Named volumes for persistent data
- Custom networks to isolate service groups
- Depends_on with condition: service_healthy
- Resource limits (memory, CPU) for production

## Environment and Config
- Use .env file for compose variable substitution
- Never put secrets in docker-compose.yml or Dockerfile
- Use Docker secrets or external secret manager for sensitive data
- Config hierarchy: defaults in image → env vars → mounted config files

## Networking
- Custom bridge networks per service group
- Expose only necessary ports to host
- Use service names for internal DNS resolution
- Reverse proxy (nginx, traefik) for external access

## Logging
- Use JSON logging driver
- Centralize logs with ELK, Loki, or cloud logging
- Never write logs to container filesystem
- Include service name and version in log context

## Image Management
- Tag images with git SHA and semantic version
- Use .dockerignore to exclude unnecessary files
- Scan images for vulnerabilities (trivy, snyk)
- Keep images under 200MB when possible

## Production
- Use restart: unless-stopped or always
- Health checks with proper intervals and retries
- Graceful shutdown handling in applications
- Rolling updates with deploy config
- Backup strategy for volumes

## Development
- Use bind mounts for live code reloading
- Hot reload support in dev containers
- Use docker compose watch for file sync
- Separate dev dependencies from production image
