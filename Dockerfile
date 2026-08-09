# syntax=docker/dockerfile:1

# ---- Stage 1: build ----
# Build the runnable JAR inside the image so no local Maven/JDK is required.
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /workspace

# Cache dependencies first: copy only the POM, resolve, then copy sources.
COPY pom.xml .
RUN --mount=type=cache,target=/root/.m2 mvn -B -q dependency:go-offline

COPY src ./src
RUN --mount=type=cache,target=/root/.m2 mvn -B -q clean package -DskipTests

# ---- Stage 2: runtime ----
# Slim JRE-only image for a smaller, more secure runtime.
FROM eclipse-temurin:21-jre AS runtime
WORKDIR /app

# Run as a non-root user.
RUN groupadd --system spring && useradd --system --gid spring spring
USER spring:spring

COPY --from=build /workspace/target/pubsub-*.jar app.jar

EXPOSE 8080

# Container-level health check hitting the actuator endpoint.
HEALTHCHECK --interval=15s --timeout=3s --start-period=30s --retries=5 \
    CMD ["sh", "-c", "wget -q -O - http://localhost:8080/actuator/health | grep -q '\"status\":\"UP\"'"]

ENTRYPOINT ["java", "-jar", "app.jar"]
