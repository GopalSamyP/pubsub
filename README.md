# pubsub — GCP Learning/Demo App (Phase 1)

A minimal Spring Boot application that serves as the foundation for a staged
GCP learning environment. **Phase 1** delivers only a clean, runnable Spring
Boot app with an Actuator health check — no Docker, Kubernetes, Harness, or
Pub/Sub yet.

## Roadmap (future phases)

This project will grow over time to cover:

1. Containerize the app (Dockerfile).
2. Build a Docker image.
3. Deploy to GCP Kubernetes Engine (GKE).
4. Add a Harness CI/CD pipeline.
5. Integrate GCP Pub/Sub.
6. Experiment with topics, subscriptions, retries, and dead-letter handling.

None of the above is implemented in Phase 1.

## Tech stack

| Component    | Version       |
|--------------|---------------|
| Spring Boot  | 3.5.15        |
| Java         | 21            |
| Build tool   | Maven         |
| Packaging    | JAR           |
| Server port  | 8080          |

## Prerequisites

- **Java 21** (JDK) — verify with `java -version`
- **Maven 3.9+** — verify with `mvn -version`
  (or use the Maven Wrapper `./mvnw` if you generate one later)

## Project structure

```
pubsub/
├── pom.xml
├── README.md
└── src
    ├── main
    │   ├── java/com/example/gcp/pubsub/PubsubApplication.java
    │   └── resources/application.yml
    └── test
        └── java/com/example/gcp/pubsub/PubsubApplicationTests.java
```

## Maven commands

```bash
# Clean build + run tests
mvn clean verify

# Build the runnable JAR (skip tests)
mvn clean package -DskipTests

# Run directly via the Spring Boot plugin
mvn spring-boot:run
```

## How to run

**Option A — Maven plugin (development):**

```bash
mvn spring-boot:run
```

**Option B — packaged JAR:**

```bash
mvn clean package
java -jar target/pubsub-0.0.1-SNAPSHOT.jar
```

The application starts on **http://localhost:8080**.

**Option C — Docker:** see [DOCKER.md](DOCKER.md) for build/run commands.

## Health-check endpoint

Actuator is configured minimally: only the `health` endpoint is exposed over HTTP.

```
GET http://localhost:8080/actuator/health
```

Example response (HTTP `200`):

```json
{
  "status": "UP"
}
```

Quick check:

```bash
curl -i http://localhost:8080/actuator/health
```
