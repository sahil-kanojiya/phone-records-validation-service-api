#Build
FROM maven:3.10.0-eclipse-temurin-27 AS build

WORKDIR /build

COPY pom.xml .

RUN mvn dependency:go-offline

COPY src ./src

RUN mvn clean package -DskipTests

#Runtime
FROM eclipse-temurin:21-jre-alpine

WORKDIR /app

COPY --from=build /build/target/phone-records-api.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]