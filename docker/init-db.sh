#!/bin/bash
# Database Initialization Script for Render Deployment

echo "Starting database initialization..."

# Wait for database to be ready
echo "Waiting for database to be ready..."
sleep 10

# Get database connection details from environment variables
DB_HOST=${DB_HOST:-localhost}
DB_PORT=${DB_PORT:-3306}
DB_NAME=${DB_NAME:-tourist}
DB_USERNAME=${DB_USERNAME:-root}
DB_PASSWORD=${DB_PASSWORD:-root}

echo "Connecting to database at $DB_HOST:$DB_PORT"

# Test database connection
mysql -h "$DB_HOST" -P "$DB_PORT" -u "$DB_USERNAME" -p"$DB_PASSWORD" -e "SELECT 1;" > /dev/null 2>&1
if [ $? -eq 0 ]; then
    echo "Database connection successful"
else
    echo "ERROR: Cannot connect to database"
    exit 1
fi

# Create database if it doesn't exist
echo "Creating database $DB_NAME if it doesn't exist..."
mysql -h "$DB_HOST" -P "$DB_PORT" -u "$DB_USERNAME" -p"$DB_PASSWORD" -e "CREATE DATABASE IF NOT EXISTS $DB_NAME;"

# Use database
echo "Using database $DB_NAME..."
mysql -h "$DB_HOST" -P "$DB_PORT" -u "$DB_USERNAME" -p"$DB_PASSWORD" -D "$DB_NAME" -e "USE $DB_NAME;"

# Check if tables exist
TABLE_COUNT=$(mysql -h "$DB_HOST" -P "$DB_PORT" -u "$DB_USERNAME" -p"$DB_PASSWORD" -D "$DB_NAME" -e "SHOW TABLES;" | wc -l)

if [ $TABLE_COUNT -le 1 ]; then
    echo "No tables found. Initializing database schema..."
    
    # Run database initialization script
    mysql -h "$DB_HOST" -P "$DB_PORT" -u "$DB_USERNAME" -p"$DB_PASSWORD" -D "$DB_NAME" < /app/database/init/01-create-tables.sql
    
    if [ $? -eq 0 ]; then
        echo "Database schema initialized successfully"
    else
        echo "ERROR: Failed to initialize database schema"
        exit 1
    fi
else
    echo "Database tables already exist. Skipping initialization."
fi

echo "Database initialization completed successfully"