# Build stage - Java 17
FROM eclipse-temurin:17-jdk-alpine AS builder

WORKDIR /app

# Copiar apenas arquivos de dependências primeiro (cache de layers)
COPY pom.xml .
COPY .mvn .mvn
COPY mvnw .
RUN chmod +x mvnw

# Baixar dependências (sem rodar testes)
RUN ./mvnw dependency:go-offline -B

# Copiar código fonte e construir
COPY src ./src
RUN ./mvnw package -DskipTests -B

# Runtime stage - Java 17 JRE
FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

# Copiar JAR do stage de build
COPY --from=builder /app/target/*.jar app.jar

# Usuário não-root (segurança)
RUN addgroup -S spring && adduser -S spring -G spring
RUN chown spring:spring app.jar
USER spring:spring

# Render injeta PORT; Spring Boot lê via SERVER_PORT
ENV JAVA_OPTS="-Xmx256m -Xms128m"

EXPOSE 10000

ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -jar app.jar"]
