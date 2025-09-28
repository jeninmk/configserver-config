# Use OpenJDK 11 base image
FROM openjdk:11-slim

LABEL maintainer="Illary Huaylupo <illaryhs@gmail.com>"

# Copy the built fat jar into container
ARG JAR_FILE=target/configserver-0.0.1-SNAPSHOT.jar
COPY ${JAR_FILE} app.jar

# Run Spring Boot application
ENTRYPOINT ["java","-jar","/app.jar"]
