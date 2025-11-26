# Build stage
FROM hseeberger/scala-sbt:11.0.13_1.6.1_2.13.7 AS build

WORKDIR /app
COPY . /app

RUN sbt clean compile stage

# Runtime stage
FROM eclipse-temurin:11-jre-focal

WORKDIR /app
COPY --from=build /app/target/universal/stage /app

EXPOSE 9000

# Play secret
ENV PLAY_HTTP_SECRET="thisisasecretfortheapplicationandwekeepittosecuretheapplicationletuscheckandithastowork"

# Kafka producer host
ENV PRODUCER_HOST=34.29.132.138

CMD ./bin/equipment-system \
    -Dplay.http.secret.key=$PLAY_HTTP_SECRET \
    -Dkafka.producer=$PRODUCER_HOST
