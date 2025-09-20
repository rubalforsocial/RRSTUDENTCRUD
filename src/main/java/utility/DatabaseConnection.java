package utility;

import java.sql.*;

public class DatabaseConnection {
    
    // Database connection details
	
	private static final String URL = "jdbc:mysql://localhost:3306/rubal?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "root";
    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";
    
    public static Connection getConnection() {
        Connection connection = null;
        try {
            // 1. Load the driver (optional in newer versions)
            Class.forName(DRIVER);
            
            // 2. Establish connection
            connection = DriverManager.getConnection(URL, USERNAME, PASSWORD);
            
        } catch (ClassNotFoundException e) {
            System.err.println("Driver not found: " + e.getMessage());
        } catch (SQLException e) {
            System.err.println("Connection failed: " + e.getMessage());
        }
        
        return connection;
    }
}