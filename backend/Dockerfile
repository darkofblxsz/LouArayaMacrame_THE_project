# syntax=docker/dockerfile:1.7
# Build multi-stage: Gradle cache is persisted between Docker builds.
FROM gradle:8.10.2-jdk17 AS builder
WORKDIR /app

COPY build.gradle.kts settings.gradle.kts ./
COPY src ./src

# The shared, locked cache avoids downloading the same Maven/Gradle artifacts
# four times and prevents concurrent Gradle processes from fighting over locks.
RUN --mount=type=cache,id=louaraya-gradle-cache,target=/home/gradle/.gradle,sharing=locked \
    gradle --no-daemon --max-workers=2 --build-cache bootJar -x test

FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
RUN addgroup -S spring && adduser -S spring -G spring
USER spring:spring
COPY --from=builder /app/build/libs/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75.0", "-Djava.security.egd=file:/dev/./urandom", "-jar", "app.jar"]
