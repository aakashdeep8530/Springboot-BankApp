#------ Stage 1: Build the application using Maven ------
FROM maven:3.8.3-openjdk-17 AS builder
WORKDIR /src
COPY . /src
RUN mvn clean install -DskipTests=true

#------ Stage 2: Create a lightweight image for application -----  
FROM openjdk:17-ea-alpine
COPY --from=builder /src/target/*.jar /src/target/bankapp.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/src/target/bankapp.jar"]