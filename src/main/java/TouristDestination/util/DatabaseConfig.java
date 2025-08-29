package TouristDestination.util;

import org.apache.commons.dbcp2.BasicDataSource;
import javax.sql.DataSource;
import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.Properties;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Database Configuration and Connection Pool Manager
 * Provides centralized database connection management with connection pooling
 */
public class DatabaseConfig {
    private static final Logger logger = LoggerFactory.getLogger(DatabaseConfig.class);
    private static DatabaseConfig instance;
    private DataSource dataSource;
    private Properties dbProperties;

    // Database configuration constants
    private static final String DB_PROPERTIES_FILE = "/database.properties";
    private static final int INITIAL_SIZE = 5;
    private static final int MAX_TOTAL = 50;
    private static final int MAX_IDLE = 20;
    private static final int MIN_IDLE = 5;
    private static final long MAX_WAIT_MILLIS = 30000;

    private DatabaseConfig() {
        loadDatabaseProperties();
        initializeDataSource();
    }

    /**
     * Get singleton instance of DatabaseConfig
     */
    public static synchronized DatabaseConfig getInstance() {
        if (instance == null) {
            instance = new DatabaseConfig();
        }
        return instance;
    }

    /**
     * Load database properties from configuration file
     */
    private void loadDatabaseProperties() {
        dbProperties = new Properties();
        
        // First, check for environment variables (Docker/Production)
        String dbUrl = System.getenv("DB_URL");
        String dbUsername = System.getenv("DB_USERNAME");
        String dbPassword = System.getenv("DB_PASSWORD");
        
        if (dbUrl != null && dbUsername != null && dbPassword != null) {
            // Use environment variables (Docker/Production)
            dbProperties.setProperty("db.url", dbUrl);
            dbProperties.setProperty("db.username", dbUsername);
            dbProperties.setProperty("db.password", dbPassword);
            dbProperties.setProperty("db.driver", "com.mysql.cj.jdbc.Driver");
            logger.info("Database configuration loaded from environment variables");
            System.out.println("Database configuration loaded from environment variables: " + dbUrl);
            return;
        }
        
        // For local development, try properties file
        boolean loadedFromFile = false;
        try (InputStream input = getClass().getResourceAsStream(DB_PROPERTIES_FILE)) {
            if (input != null) {
                dbProperties.load(input);
                logger.info("Database properties loaded from file");
                System.out.println("Database properties loaded from file: " + dbProperties.getProperty("db.url"));
                loadedFromFile = true;
            }
        } catch (IOException e) {
            logger.warn("Error loading database properties file: {}", e.getMessage());
            System.out.println("Error loading database properties file: " + e.getMessage());
        }
        
        // If file loading failed, use default properties
        if (!loadedFromFile) {
            setDefaultProperties();
        }
    }

    /**
     * Set default database properties
     */
    private void setDefaultProperties() {
        // Check for environment variables first (Docker/Production)
        String dbUrl = System.getenv("DB_URL");
        String dbUsername = System.getenv("DB_USERNAME");
        String dbPassword = System.getenv("DB_PASSWORD");
        String dbHost = System.getenv("DB_HOST");
        String dbPort = System.getenv("DB_PORT");
        String dbName = System.getenv("DB_NAME");
        String appEnv = System.getenv("APP_ENV");
        
        if (dbUrl != null && dbUsername != null && dbPassword != null) {
            // Use environment variables (Docker/Production)
            dbProperties.setProperty("db.url", dbUrl);
            dbProperties.setProperty("db.username", dbUsername);
            dbProperties.setProperty("db.password", dbPassword);
            logger.info("Using environment variables for database configuration");
        } else if (dbHost != null && dbPort != null && dbName != null && dbUsername != null && dbPassword != null) {
            // Construct database URL from individual components (Render specific)
            String constructedUrl = "jdbc:mysql://" + dbHost + ":" + dbPort + "/" + dbName + 
                                  "?useSSL=false&serverTimezone=UTC&autoReconnect=true&useUnicode=true&characterEncoding=UTF-8&allowPublicKeyRetrieval=true";
            dbProperties.setProperty("db.url", constructedUrl);
            dbProperties.setProperty("db.username", dbUsername);
            dbProperties.setProperty("db.password", dbPassword);
            logger.info("Using constructed database URL from individual components: {}", constructedUrl);
        } else if (dbUrl != null) {
            // Use provided DB_URL with default credentials
            dbProperties.setProperty("db.url", dbUrl);
            dbProperties.setProperty("db.username", dbUsername != null ? dbUsername : "root");
            dbProperties.setProperty("db.password", dbPassword != null ? dbPassword : "root");
            logger.info("Using provided DB_URL with default credentials: {}", dbUrl);
        } else {
            // Fallback to default configuration based on environment
            String environment = appEnv != null ? appEnv : System.getProperty("app.env", "dev");
            
            switch (environment) {
                case "prod":
                    dbProperties.setProperty("db.url", "jdbc:mysql://mysql:3306/tourist");
                    dbProperties.setProperty("db.username", "tourist_user");
                    dbProperties.setProperty("db.password", "tourist_pass");
                    break;
                case "test":
                    dbProperties.setProperty("db.url", "jdbc:mysql://localhost:3306/tourist_test");
                    dbProperties.setProperty("db.username", "root");
                    dbProperties.setProperty("db.password", "root");
                    break;
                default: // dev
                    dbProperties.setProperty("db.url", "jdbc:mysql://localhost:3306/tourist");
                    dbProperties.setProperty("db.username", "root");
                    dbProperties.setProperty("db.password", "root");
            }
            logger.info("Using default configuration for environment: {}", environment);
        }
        
        dbProperties.setProperty("db.driver", "com.mysql.cj.jdbc.Driver");
        logger.info("Database URL configured as: {}", dbProperties.getProperty("db.url"));
    }

    /**
     * Initialize the data source with connection pooling
     */
    private void initializeDataSource() {
        try {
            BasicDataSource basicDataSource = new BasicDataSource();
            
            // Basic connection properties
            String driver = dbProperties.getProperty("db.driver");
            String url = dbProperties.getProperty("db.url");
            String username = dbProperties.getProperty("db.username");
            String password = dbProperties.getProperty("db.password");
            
            logger.info("Initializing database connection with URL: {}", url);
            logger.info("Database username: {}", username);
            
            basicDataSource.setDriverClassName(driver);
            basicDataSource.setUrl(url);
            basicDataSource.setUsername(username);
            basicDataSource.setPassword(password);
            
            // Connection pool configuration
            basicDataSource.setInitialSize(INITIAL_SIZE);
            basicDataSource.setMaxTotal(MAX_TOTAL);
            basicDataSource.setMaxIdle(MAX_IDLE);
            basicDataSource.setMinIdle(MIN_IDLE);
            basicDataSource.setMaxWaitMillis(MAX_WAIT_MILLIS);
            
            // Connection validation
            basicDataSource.setValidationQuery("SELECT 1");
            basicDataSource.setTestOnBorrow(true);
            basicDataSource.setTestOnReturn(false);
            basicDataSource.setTestWhileIdle(true);
            basicDataSource.setTimeBetweenEvictionRunsMillis(60000);
            basicDataSource.setNumTestsPerEvictionRun(3);
            basicDataSource.setMinEvictableIdleTimeMillis(300000);
            
            // Additional MySQL optimizations
            basicDataSource.setConnectionProperties("useSSL=false;serverTimezone=UTC;autoReconnect=true;useUnicode=true;characterEncoding=UTF-8;allowPublicKeyRetrieval=true");
            
            this.dataSource = basicDataSource;
            
            // Test the connection
            try (Connection testConnection = basicDataSource.getConnection()) {
                logger.info("Database connection test successful");
                logger.info("Database connection pool initialized successfully with {} initial connections", INITIAL_SIZE);
            } catch (SQLException e) {
                logger.error("Database connection test failed: {}", e.getMessage());
                throw new RuntimeException("Failed to connect to database", e);
            }
            
        } catch (Exception e) {
            logger.error("Failed to initialize database connection pool: {}", e.getMessage(), e);
            throw new RuntimeException("Database configuration failed", e);
        }
    }

    /**
     * Get a database connection from the connection pool
     */
    public Connection getConnection() throws SQLException {
        try {
            Connection connection = dataSource.getConnection();
            logger.debug("Database connection obtained from pool");
            return connection;
        } catch (SQLException e) {
            logger.error("Failed to get database connection: {}", e.getMessage());
            throw e;
        }
    }

    /**
     * Close the data source and clean up resources
     */
    public void close() {
        if (dataSource instanceof BasicDataSource) {
            try {
                ((BasicDataSource) dataSource).close();
                logger.info("Database connection pool closed successfully");
            } catch (SQLException e) {
                logger.error("Error closing database connection pool: {}", e.getMessage());
            }
        }
    }

    /**
     * Get database properties for external use
     */
    public Properties getDatabaseProperties() {
        return new Properties(dbProperties);
    }

    /**
     * Health check method to verify database connectivity
     */
    public boolean isHealthy() {
        try (Connection connection = getConnection()) {
            return connection != null && !connection.isClosed();
        } catch (SQLException e) {
            logger.error("Database health check failed: {}", e.getMessage());
            return false;
        }
    }
}