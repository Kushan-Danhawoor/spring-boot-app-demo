# Step 1: Use an official JDK runtime as a parent image
FROM eclipse-temurin:17-jdk

# Step 2: Set the working directory inside the container
WORKDIR /app

# Step 3: Copy the executable jar from the target folder to the container
# Note: Ensure the filename matches what you found in your target folder!
COPY target/demo-0.0.1-SNAPSHOT.jar app.jar

# Step 4: Run the jar file
ENTRYPOINT ["java", "-jar", "app.jar"]