package Dao;

import java.sql.*;

public class DAO {
	private static String jdbcURL = "jdbc:mysql://localhost:3306/libman_system?useSSL=false";
	private static String jdbcUsername = "root";
    private static String jdbcPassword = "";
    
    public static Connection getConnection() {
    	Connection connection = null;
    	try {
    		Class.forName("com.mysql.cj.jdbc.Driver");
    		connection = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    	} catch (SQLException e) {
            e.printStackTrace();
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        return connection;
    }
}
