package com; 

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConnection {

   
    private static final String URL = "jdbc:sqlite:C:/Users/CP060833/OneDrive - Capitec Bank Ltd/Desktop/WebApp/users.db";

    static {
        try {
            
            Class.forName("org.sqlite.JDBC");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }

    // Get a database connection
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL);
    }
}
