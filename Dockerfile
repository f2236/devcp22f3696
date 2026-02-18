# ---------- Build Stage ----------
FROM maven:3.8-openjdk-11 AS build

WORKDIR /app

COPY pom.xml .
RUN mvn dependency:go-offline -B

COPY src ./src

RUN mvn clean package -DskipTests


# ---------- Run Stage ----------
FROM eclipse-temurin:11-jre

WORKDIR /app

# Copy ONLY shaded JAR
COPY --from=build /app/target/*shaded.jar app.jar

CMD ["java", "-jar", "app.jar"]
