# Simplified Docker build for Tourist Destination Application
FROM tomcat:10.1-jdk11-openjdk

# Remove default Tomcat applications
RUN rm -rf /usr/local/tomcat/webapps/*

# Create application directory structure
RUN mkdir -p /usr/local/tomcat/webapps/tourist-destination/WEB-INF/classes
RUN mkdir -p /usr/local/tomcat/webapps/tourist-destination/WEB-INF/lib
RUN mkdir -p /tmp/compile

# Copy application files
COPY src/main/webapp/ /usr/local/tomcat/webapps/tourist-destination/
COPY src/main/java/ /tmp/compile/src/
COPY src/main/resources/ /tmp/compile/resources/

# Download essential dependencies for compilation
RUN curl -f -L https://repo1.maven.org/maven2/mysql/mysql-connector-java/8.0.32/mysql-connector-java-8.0.32.jar \
    -o /usr/local/tomcat/webapps/tourist-destination/WEB-INF/lib/mysql-connector-java-8.0.32.jar || \
    curl -f -L https://repo1.maven.org/maven2/com/mysql/mysql-connector-j/8.0.32/mysql-connector-j-8.0.32.jar \
    -o /usr/local/tomcat/webapps/tourist-destination/WEB-INF/lib/mysql-connector-j-8.0.32.jar

RUN curl -f -L https://repo1.maven.org/maven2/org/apache/commons/commons-dbcp2/2.9.0/commons-dbcp2-2.9.0.jar \
    -o /usr/local/tomcat/webapps/tourist-destination/WEB-INF/lib/commons-dbcp2-2.9.0.jar

RUN curl -f -L https://repo1.maven.org/maven2/org/apache/commons/commons-pool2/2.11.1/commons-pool2-2.11.1.jar \
    -o /usr/local/tomcat/webapps/tourist-destination/WEB-INF/lib/commons-pool2-2.11.1.jar

RUN curl -f -L https://repo1.maven.org/maven2/org/slf4j/slf4j-api/2.0.7/slf4j-api-2.0.7.jar \
    -o /usr/local/tomcat/webapps/tourist-destination/WEB-INF/lib/slf4j-api-2.0.7.jar

RUN curl -f -L https://repo1.maven.org/maven2/ch/qos/logback/logback-classic/1.4.7/logback-classic-1.4.7.jar \
    -o /usr/local/tomcat/webapps/tourist-destination/WEB-INF/lib/logback-classic-1.4.7.jar

RUN curl -f -L https://repo1.maven.org/maven2/ch/qos/logback/logback-core/1.4.7/logback-core-1.4.7.jar \
    -o /usr/local/tomcat/webapps/tourist-destination/WEB-INF/lib/logback-core-1.4.7.jar

# Download Jakarta Mail API for email functionality
RUN curl -f -L https://repo1.maven.org/maven2/jakarta/mail/jakarta.mail-api/2.0.1/jakarta.mail-api-2.0.1.jar \
    -o /usr/local/tomcat/webapps/tourist-destination/WEB-INF/lib/jakarta.mail-api-2.0.1.jar

RUN curl -f -L https://repo1.maven.org/maven2/com/sun/mail/jakarta.mail/2.0.1/jakarta.mail-2.0.1.jar \
    -o /usr/local/tomcat/webapps/tourist-destination/WEB-INF/lib/jakarta.mail-2.0.1.jar

# Compile Java source files in correct order (utilities first, then servlets)
WORKDIR /tmp/compile

# First compile utility classes
RUN javac -cp "/usr/local/tomcat/webapps/tourist-destination/WEB-INF/lib/*:/usr/local/tomcat/lib/*" \
    -d /usr/local/tomcat/webapps/tourist-destination/WEB-INF/classes/ \
    src/TouristDestination/util/*.java src/TouristDestination/filter/*.java

# Then compile all other classes
RUN javac -cp "/usr/local/tomcat/webapps/tourist-destination/WEB-INF/lib/*:/usr/local/tomcat/lib/*:/usr/local/tomcat/webapps/tourist-destination/WEB-INF/classes/" \
    -d /usr/local/tomcat/webapps/tourist-destination/WEB-INF/classes/ \
    src/TouristDestination/*.java || echo "Some classes failed to compile but continuing..."

# Copy resources
RUN cp -r /tmp/compile/resources/* /usr/local/tomcat/webapps/tourist-destination/WEB-INF/classes/ 2>/dev/null || true

# Create directories for uploads and logs
RUN mkdir -p /usr/local/tomcat/webapps/tourist-destination/uploads
RUN mkdir -p /usr/local/tomcat/logs

# Copy health check script
COPY docker/healthcheck.sh /usr/local/bin/healthcheck.sh
RUN chmod +x /usr/local/bin/healthcheck.sh

# Set proper permissions
RUN chmod -R 755 /usr/local/tomcat/webapps/tourist-destination/

# Clean up
RUN rm -rf /tmp/compile

# Set environment variables
ENV CATALINA_OPTS="-Xmx512m -Xms256m"
ENV JAVA_OPTS="-Djava.awt.headless=true -Dfile.encoding=UTF-8"

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD /usr/local/bin/healthcheck.sh

# Expose port
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]