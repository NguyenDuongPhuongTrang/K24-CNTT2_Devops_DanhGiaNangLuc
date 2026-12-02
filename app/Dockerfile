#Build
FROM gradle:8.10.2-jdk17-alpine AS build

WORKDIR /app

COPY gradlew .
COPY gradle ./gradle
COPY build.gradle settings.gradle ./
COPY src ./src

RUN chmod +x gradlew && \
    ./gradlew clean bootJar -x test --no-daemon


#Runtime
FROM gcr.io/distroless/java17-debian13:nonroot

WORKDIR /app

COPY --from=build --chown=1001:1001 \
    /app/build/libs/shoplite.jar /app/app.jar

EXPOSE 8080

USER 1001:1001

CMD ["/app/app.jar"]
