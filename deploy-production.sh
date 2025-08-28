#!/bin/bash

# Production Deployment Script for Tourist Destination Application
# Usage: ./deploy-production.sh

set -e  # Exit on any error

echo "🚀 Starting Tourist Destination Production Deployment..."

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    print_error "Docker is not installed. Please install Docker first."
    exit 1
fi

# Check if Docker Compose is installed
if ! command -v docker-compose &> /dev/null; then
    print_error "Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

# Check if .env file exists
if [ ! -f .env ]; then
    print_warning ".env file not found. Creating from template..."
    cp .env.example .env
    print_warning "Please edit .env file with your production configuration before proceeding."
    print_warning "Press Enter to continue after updating .env file..."
    read
fi

# Load environment variables
if [ -f .env ]; then
    export $(cat .env | grep -v '#' | xargs)
fi

print_status "Pulling latest changes from repository..."
git pull origin main || print_warning "Could not pull latest changes. Continuing with current code..."

print_status "Building Docker images..."
docker-compose -f docker-compose.prod.yml build --no-cache

print_status "Stopping existing containers..."
docker-compose -f docker-compose.prod.yml down

print_status "Starting production containers..."
docker-compose -f docker-compose.prod.yml up -d

print_status "Waiting for services to be healthy..."
sleep 30

# Check if services are running
if docker-compose -f docker-compose.prod.yml ps | grep -q "Up"; then
    print_success "Services are running!"
else
    print_error "Some services failed to start. Check logs with: docker-compose -f docker-compose.prod.yml logs"
    exit 1
fi

# Display running services
print_status "Running services:"
docker-compose -f docker-compose.prod.yml ps

print_status "Checking application health..."
sleep 10

# Test application endpoint
APP_PORT=${APP_PORT:-8080}
if curl -f -s http://localhost:${APP_PORT}/tourist-destination/ > /dev/null; then
    print_success "Application is responding on port ${APP_PORT}!"
else
    print_warning "Application health check failed. Check logs for issues."
fi

print_success "🎉 Tourist Destination has been deployed successfully!"
print_status "Application URL: http://localhost:${APP_PORT}/tourist-destination/"
print_status "To view logs: docker-compose -f docker-compose.prod.yml logs -f"
print_status "To stop: docker-compose -f docker-compose.prod.yml down"

echo ""
echo "📋 Post-deployment checklist:"
echo "  ✓ Update DNS records to point to your server IP"
echo "  ✓ Configure SSL/TLS certificates"
echo "  ✓ Set up monitoring and backups"
echo "  ✓ Configure firewall rules"
echo "  ✓ Test booking functionality"
echo ""