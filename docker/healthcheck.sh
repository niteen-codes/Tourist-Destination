#!/bin/bash
# Health check script for Tourist Destination Application

# Check if Tomcat is responding
if curl -f -s http://localhost:8080/tourist-destination/health > /dev/null 2>&1; then
    echo "Application is healthy"
    exit 0
else
    echo "Application health check failed"
    exit 1
fi