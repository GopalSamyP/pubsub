# Docker Guide — pubsub

How to build, run, and manage the `pubsub` Spring Boot app in Docker locally.

The [Dockerfile](Dockerfile) is multi-stage — it compiles the JAR inside a
Maven/JDK 21 image and ships it on a slim JRE 21 runtime — so **you do not need
Java or Maven installed** to build or run the container.

## Prerequisites

- Docker Engine / Docker Desktop running — verify with:

  ```bash
  docker version
  ```

- Docker Compose v2 (bundled with Docker Desktop) — verify with:

  ```bash
  docker compose version
  ```

- Port **8080** free on the host.

---

## Quick start (Docker Compose — recommended)

Run all commands from the project root: `C:\Users\kpgsa\IdeaProjects\personel\pubsub`

```bash
# Build the image and start the container in the background
docker compose up -d --build
```

```bash
# Check status (should show "Up (healthy)")
docker compose ps
```

```bash
# Verify the health endpoint
curl -i http://localhost:8080/actuator/health
# Expected: HTTP 200  ->  {"status":"UP"}
```

```bash
# Follow logs
docker compose logs -f
```

```bash
# Stop and remove the container + network
docker compose down
```

---

## Compose — common commands

| Action                        | Command                                  |
|-------------------------------|------------------------------------------|
| Build + start (detached)      | `docker compose up -d --build`           |
| Start (no rebuild)            | `docker compose up -d`                   |
| Rebuild image only            | `docker compose build`                   |
| Rebuild with no cache         | `docker compose build --no-cache`        |
| Stop containers (keep them)   | `docker compose stop`                    |
| Start stopped containers      | `docker compose start`                   |
| Restart                       | `docker compose restart`                 |
| Stop + remove                 | `docker compose down`                    |
| Status                        | `docker compose ps`                      |
| Logs (follow)                 | `docker compose logs -f`                 |
| Shell into the container      | `docker compose exec pubsub sh`          |

> Note: the container uses `restart: unless-stopped`, so it will come back after
> a reboot or Docker restart until you run `docker compose down`.

---

## Plain Docker (without Compose)

```bash
# Build the image, tagging it pubsub:local
docker build -t pubsub:local .
```

```bash
# Run in the background, mapping host 8080 -> container 8080
docker run -d --name pubsub -p 8080:8080 pubsub:local
```

```bash
# View logs
docker logs -f pubsub
```

```bash
# Check the container's built-in health status
docker inspect --format "{{.State.Health.Status}}" pubsub
```

```bash
# Stop and remove
docker stop pubsub && docker rm pubsub
```

---

## Health check

The image defines a `HEALTHCHECK` that polls `/actuator/health` inside the
container. Docker reports the result in the `STATUS` column:

```bash
docker ps
# ... STATUS: Up X seconds (healthy)
```

From the host:

```bash
curl -i http://localhost:8080/actuator/health
```

Expected response (HTTP `200`):

```json
{
  "status": "UP"
}
```

---

## Troubleshooting

```bash
# "port is already allocated" -> something else uses 8080. Find and stop it,
# or change the host port mapping in docker-compose.yaml (e.g. "8081:8080").

# Cannot connect to the Docker daemon -> start Docker Desktop and retry.

# Force a clean rebuild if the image seems stale:
docker compose build --no-cache && docker compose up -d
```

```bash
# Remove the built image entirely
docker rmi pubsub:local
```

## Cleanup

```bash
# Stop the stack and remove containers, network, and the built image
docker compose down --rmi local
```
