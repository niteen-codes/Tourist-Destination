# Multi-stage build for Tourist Destination Application
FROM maven:3.9.5-eclipse-temurin-17 AS build

# Set working directory
WORKDIR /app

# Copy Maven files first for better caching
COPY pom.xml .

# Download dependencies (this layer will be cached if pom.xml doesn't change)
RUN mvn dependency:go-offline -B

# Copy source code
COPY src ./src

# Build the application
RUN mvn clean package -DskipTests -B

# Production stage
FROM tomcat:10.1-jdk17-openjdk

# Remove default webapps
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy configuration files
COPY docker/server.xml /usr/local/tomcat/conf/server.xml
COPY docker/context.xml /usr/local/tomcat/conf/context.xml
# Note: Not copying web.xml to preserve default JSP servlet configuration

# Copy the built WAR file
COPY --from=build /app/target/tourist-destination.war /usr/local/tomcat/webapps/tourist-destination.war

# Copy health check script
COPY docker/healthcheck.sh /usr/local/bin/healthcheck.sh
RUN chmod +x /usr/local/bin/healthcheck.sh

# Create logs directory
RUN mkdir -p /usr/local/tomcat/logs

# Set environment variables
ENV CATALINA_OPTS="-Xmx1024m -Xms512m -server"
ENV JAVA_OPTS="-Djava.security.egd=file:/dev/./urandom"

# Expose port
EXPOSE 8080

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD /usr/local/bin/healthcheck.sh

# Start Tomcat
CMD ["catalina.sh", "run"]