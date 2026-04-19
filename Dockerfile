# Use OpenJDK 17 slim (works with Java 17)
FROM eclipse-temurin:17-jdk-jammy

#specify time time zone
ENV TZ=Asia/Kolkata

# Set working directory inside the container
WORKDIR /usr/app

# Copy your Spring Boot jar from target folder
COPY target/SpBootWishAp-DockerRun-0.0.1-SNAPSHOT.jar /usr/app/

# Run the jar
ENTRYPOINT ["java", "-jar", "SpBootWishAp-DockerRun-0.0.1-SNAPSHOT.jar"]