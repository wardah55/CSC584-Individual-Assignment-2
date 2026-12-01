package com.profile;

//jdbc connection to db
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection { //hand out connection object

    private static final String DRIVER = "org.apache.derby.jdbc.ClientDriver"; //load derby's client driver once
    private static final String URL    = "jdbc:derby://localhost:1527/StudentProfilesDB"; //connect to the derby server
    private static final String USER   = "app"; // login credential
    private static final String PASS   = "app"; // login credential

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName(DRIVER); //load the driver
        } catch (ClassNotFoundException e) {
            throw new SQLException("Derby driver not found. Add the 'Java DB Driver' library to the project.", e);
        }
        return DriverManager.getConnection(URL, USER, PASS); //open connection , then return connection object
    }
}