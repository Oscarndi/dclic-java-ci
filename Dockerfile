FROM maven:3.9.16-eclipse-temurin-21 AS build

WORKDIR /build
COPY pom.xml .
COPY src ./src

RUN mvn -B -ntp clean verify

FROM eclipse-temurin:21.0.13.1_2-jre-jammy AS runtime

WORKDIR /app
COPY --from=build /build/target/dclic-java-ci-1.0.0-SNAPSHOT.jar /app/app.jar

USER 10001:10001

ENTRYPOINT ["java", "-jar", "/app/app.jar"]
