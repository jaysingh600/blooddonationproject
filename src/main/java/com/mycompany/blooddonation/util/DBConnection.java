package com.blooddonation.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static Connection con = null;

    // Database details
    private static final String URL = "jdbc:mysql://localhost:3306/blood_donation";
    private static final String USER = "root";
    private static final String PASSWORD = "Jayprakash69@"; 

    // ================= GET CONNECTION =================
    public static Connection getConnection() {

        try {
            if (con == null || con.isClosed()) {

                // Load MySQL Driver
                Class.forName("com.mysql.cj.jdbc.Driver");

                // Create connection
                con = DriverManager.getConnection(URL, USER, PASSWORD);

                System.out.println("Database Connected Successfully!");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}