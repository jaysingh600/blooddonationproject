package com.blooddonation.dao;

import com.blooddonation.model.User;
import com.blooddonation.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

public class UserDAO {

    // ================= REGISTER USER =================
    public boolean register(User user) {
        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            // ✅ Check if email already exists
            String check = "SELECT * FROM users WHERE email=?";
            PreparedStatement ps1 = con.prepareStatement(check);
            ps1.setString(1, user.getEmail());
            ResultSet rs = ps1.executeQuery();

            if (!rs.next()) {

                // 🔥 Insert into users + get generated ID
                String sql = "INSERT INTO users(name,email,password,role) VALUES(?,?,?,?)";
                PreparedStatement ps2 = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);

                ps2.setString(1, user.getName());
                ps2.setString(2, user.getEmail());
                ps2.setString(3, user.getPassword());
                ps2.setString(4, user.getRole());

                int rows = ps2.executeUpdate();

                if (rows > 0) {

                    // ✅ Get generated user ID
                    ResultSet rs2 = ps2.getGeneratedKeys();
                    int userId = 0;

                    if (rs2.next()) {
                        userId = rs2.getInt(1);
                    }

                    // 🔥 If ADMIN → insert into admins table
                    if ("admin".equals(user.getRole())) {

                        String adminSql = "INSERT INTO admins(user_id, name, email, contact) VALUES(?,?,?,?)";
                        PreparedStatement ps3 = con.prepareStatement(adminSql);

                        ps3.setInt(1, userId);
                        ps3.setString(2, user.getName());
                        ps3.setString(3, user.getEmail());
                        ps3.setString(4, ""); // default contact

                        ps3.executeUpdate();
                    }

                    status = true;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // ================= LOGIN USER =================
    public User login(String email, String password) {
        User user = null;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM users WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                user = new User();

                user.setId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setRole(rs.getString("role"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return user;
    }

    // ================= GET USER BY EMAIL =================
    public User getUserByEmail(String email) {
        User user = null;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM users WHERE email=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                user = new User();

                user.setId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setRole(rs.getString("role"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return user;
    }
}