# Tourist Destination Management System

A comprehensive web application for managing tourist destinations, bookings, and user accounts. Built with Java Servlets, JSP, MySQL, and Docker.

## Features

- **User Management**: Registration, login, and profile management
- **Booking System**: Complete tourist destination booking workflow
- **Admin Panel**: Administrative interface for managing bookings and destinations
- **Email Notifications**: Automated booking confirmations
- **Responsive Design**: Mobile-first responsive framework
- **Security**: HTTPS redirect, input validation, and security headers
- **Health Monitoring**: Built-in health check endpoints
- **Containerized**: Docker and Docker Compose support

## Technology Stack

- **Backend**: Java 17, Jakarta Servlets, JSP
- **Database**: MySQL 8.0
- **Web Server**: Apache Tomcat 10.1
- **Reverse Proxy**: Nginx (production)
- **Build Tool**: Maven
- **Containerization**: Docker & Docker Compose
- **Logging**: SLF4J with Logback

## Quick Start

### Prerequisites

- Docker and Docker Compose
- Java 17+ (for local development)
- Maven 3.6+ (for local development)

### Running with Docker (Recommended)

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd tourist-destination
   ```

2. **Start the application**
   ```bash
   # For development
   docker-compose -f docker-compose.dev.yml up -d

   # For production
   docker-compose up -d
   ```

3. **Access the application**
   - Development: http://localhost:8081/tourist-destination
   - Production: http://localhost:8080/tourist-destination
   - Health Check: http://localhost:8081/tourist-destination/health

### Local Development Setup

1. **Setup MySQL Database**
   ```bash
   # Start MySQL container only
   docker-compose up mysql-dev -d
   ```

2. **Build and run the application**
   ```bash
   mvn clean compile
   mvn tomcat7:run
   ```

3. **Access the application**
   - Application: http://localhost:8080/tourist-destination
   - Health Check: http://localhost:8080/tourist-destination/health

## Configuration

### Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `DB_URL` | Database connection URL | `jdbc:mysql://localhost:3306/tourist` |
| `DB_USERNAME` | Database username | `root` |
| `DB_PASSWORD` | Database password | `root` |
| `DB_HOST` | Database host | `localhost` |
| `DB_PORT` | Database port | `3306` |
| `DB_NAME` | Database name | `tourist` |
| `APP_ENV` | Application environment | `dev` |
| `EMAIL_USERNAME` | SMTP username | `touristdestination@gmail.com` |
| `EMAIL_PASSWORD` | SMTP password | (app password) |

### Database Configuration

The application automatically creates the required database schema on startup. The initialization script is located at `database/init/01-create-tables.sql`.

## API Endpoints

### Public Endpoints
- `GET /` - Home page
- `GET /health` - Health check
- `POST /login` - User authentication
- `POST /signup` - User registration
- `POST /booking` - Create booking

### Admin Endpoints
- `POST /admin-login` - Admin authentication
- `GET /admin/*` - Admin dashboard (requires authentication)

## Project Structure

```
tourist-destination/
├── src/main/
│   ├── java/TouristDestination/
│   │   ├── filter/          # Servlet filters
│   │   ├── util/            # Utility classes
│   │   ├── *.java           # Servlet classes
│   ├── resources/           # Configuration files
│   └── webapp/              # Web assets (JSP, CSS, JS, images)
├── database/init/           # Database initialization scripts
├── docker/                  # Docker configuration files
├── nginx/                   # Nginx configuration
├── logs/                    # Application logs
├── uploads/                 # File uploads directory
├── docker-compose.yml       # Production Docker Compose
├── docker-compose.dev.yml   # Development Docker Compose
├── Dockerfile              # Docker build configuration
└── pom.xml                 # Maven build configuration
```

## Development

### Building the Application

```bash
# Clean and compile
mvn clean compile

# Run tests
mvn test

# Package WAR file
mvn package

# Skip tests during build
mvn package -DskipTests
```

### Database Management

```bash
# Connect to development database
docker exec -it tourist-mysql-dev mysql -u root -p tourist

# View logs
docker-compose logs mysql-dev
docker-compose logs tourist-app-dev
```

### Debugging

1. **Application Logs**: Check `logs/` directory or Docker logs
2. **Database Connectivity**: Use the health check endpoint
3. **Email Issues**: Check SMTP configuration and credentials

## Deployment

### Production Deployment

1. **Configure environment variables**
   ```bash
   export DB_URL="your-production-db-url"
   export DB_USERNAME="your-db-username"
   export DB_PASSWORD="your-db-password"
   export EMAIL_USERNAME="your-smtp-username"
   export EMAIL_PASSWORD="your-smtp-password"
   ```

2. **Deploy with Docker Compose**
   ```bash
   docker-compose -f docker-compose.yml up -d
   ```

3. **With Nginx (recommended for production)**
   ```bash
   docker-compose --profile production up -d
   ```

### Cloud Deployment (Render, AWS, etc.)

The application is configured to work with cloud platforms:

- Uses environment variables for configuration
- Includes health check endpoints
- Supports external MySQL databases
- Containerized for easy deployment

## Security Features

- **HTTPS Redirect**: Automatic HTTP to HTTPS redirection in production
- **Security Headers**: XSS protection, content type options, frame options
- **Input Validation**: Server-side validation for all user inputs
- **SQL Injection Protection**: Prepared statements for database queries
- **Session Management**: Secure session configuration
- **Error Handling**: Custom error pages without sensitive information

## Monitoring and Health Checks

- **Health Endpoint**: `/health` - Returns application and database status
- **Logging**: Comprehensive logging with SLF4J and Logback
- **Docker Health Checks**: Built-in container health monitoring
- **Database Connection Pooling**: Efficient database connection management

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions:
- Create an issue in the repository
- Check the logs for error details
- Verify database connectivity
- Ensure all environment variables are set correctly