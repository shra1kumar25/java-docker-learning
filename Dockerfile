# Stage 1: Build
FROM maven:3.9-eclipse-temurin-21 AS builder

WORKDIR /build

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests

# Stage 2: Runtime
FROM eclipse-temurin:21-jre

WORKDIR /app

RUN groupadd --gid 10001 app \
    && useradd --uid 10001 --gid 10001 --no-create-home app

COPY --from=builder --chown=10001:10001 \
    /build/target/java-docker-learning-1.0.jar ./app.jar

USER 10001:10001

ENTRYPOINT ["java", "-jar", "app.jar"]
