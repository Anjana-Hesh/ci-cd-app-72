# base image for jdk 17
FROM eclipse-temurin:17-jdk-alpine

# set the working directory in the container
WORKDIR /app

# copy the jar file from the target directory to the container
COPY target/*.jar app.jar

EXPOSE 8080

# run the jar file
ENTRYPOINT ["java", "-jar", "app.jar"]