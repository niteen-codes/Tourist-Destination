#!/bin/bash

# Health check script for Tourist Destination application
# This script verifies that the application is running properly

set -e

# Configuration
APP_URL="http://localhost:8080/tourist-destination"
DB_HOST="${DB_HOST:-mysql}"
DB_PORT="${DB_PORT:-3306}"
DB_NAME="${DB_NAME:-tourist}"
DB_USER="${DB_USERNAME:-tourist_user}"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to log messages
log() {
    echo -e "${GREEN}[$(date +'%Y-%m-%d %H:%M:%S')] $1${NC}"
}

warn() {
    echo -e "${YELLOW}[$(date +'%Y-%m-%d %H:%M:%S')] WARNING: $1${NC}"
}

error() {
    echo -e "${RED}[$(date +'%Y-%m-%d %H:%M:%S')] ERROR: $1${NC}"
}

# Check if application is responding
check_app() {
    log "Checking application health..."
    
    # Check if the application URL is accessible
    if curl -f -s -m 10 "$APP_URL" > /dev/null; then
        log "Application is responding"
        return 0
    else
        error "Application is not responding at $APP_URL"
        return 1
    fi
}

# Check database connectivity
check_database() {
    log "Checking database connectivity..."
    
    # Try to connect to MySQL
    if command -v mysql > /dev/null; then
        if mysql -h "$DB_HOST" -P "$DB_PORT" -u "$DB_USER" -p"$DB_PASSWORD" -e "SELECT 1" "$DB_NAME" > /dev/null 2>&1; then
            log "Database connection successful"
            return 0
        else
            error "Cannot connect to database at $DB_HOST:$DB_PORT"
            return 1
        fi
    else
        warn "MySQL client not available, skipping database check"
        return 0
    fi
}

# Check log files
check_logs() {
    log "Checking log files..."
    
    LOG_DIR="/app/logs"
    
    if [ -d "$LOG_DIR" ]; then
        # Check if log directory is writable
        if [ -w "$LOG_DIR" ]; then
            log "Log directory is writable"
        else
            warn "Log directory is not writable"
        fi
        
        # Check for recent error logs
        ERROR_LOG="$LOG_DIR/tourist-destination-error.log"
        if [ -f "$ERROR_LOG" ]; then
            # Count errors in the last 5 minutes
            RECENT_ERRORS=$(tail -100 "$ERROR_LOG" | grep "$(date -d '5 minutes ago' '+%Y-%m-%d %H:%M')" | wc -l)
            if [ "$RECENT_ERRORS" -gt 10 ]; then
                warn "High number of recent errors: $RECENT_ERRORS"
            else
                log "Error log check passed"
            fi
        fi
    else
        warn "Log directory not found at $LOG_DIR"
    fi
}

# Check memory usage
check_memory() {
    log "Checking memory usage..."
    
    # Get memory usage percentage
    MEMORY_USAGE=$(free | grep Mem | awk '{printf("%.1f", $3/$2 * 100.0)}')
    MEMORY_THRESHOLD=90.0
    
    if [ "$(echo "$MEMORY_USAGE > $MEMORY_THRESHOLD" | bc -l)" -eq 1 ]; then
        warn "High memory usage: ${MEMORY_USAGE}%"
    else
        log "Memory usage is normal: ${MEMORY_USAGE}%"
    fi
}

# Check disk space
check_disk() {
    log "Checking disk space..."
    
    # Check disk usage for root partition
    DISK_USAGE=$(df / | tail -1 | awk '{print $5}' | sed 's/%//')
    DISK_THRESHOLD=90
    
    if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
        warn "High disk usage: ${DISK_USAGE}%"
    else
        log "Disk usage is normal: ${DISK_USAGE}%"
    fi
}

# Main health check function
main() {
    log "Starting health check for Tourist Destination application..."
    
    local exit_code=0
    
    # Perform checks
    check_app || exit_code=1
    check_database || exit_code=1
    check_logs
    check_memory
    check_disk
    
    if [ $exit_code -eq 0 ]; then
        log "Health check completed successfully"
    else
        error "Health check failed"
    fi
    
    return $exit_code
}

# Run the health check
main "$@"