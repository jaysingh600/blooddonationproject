package com.blooddonation.controller;

import com.blooddonation.model.User;
import com.blooddonation.util.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/DonorServlet")
public class DonorServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 🔥 Get logged-in user
        User user = (User) request.getSession().getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Get form data
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String contact = request.getParameter("contact");
        String address = request.getParameter("address");
        String bloodGroup = request.getParameter("blood_group");
        int units = Integer.parseInt(request.getParameter("units"));
        int age = Integer.parseInt(request.getParameter("age"));
        String dob = request.getParameter("dob");
        String hospital = request.getParameter("hospital");

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO donors(user_id, name, email, contact, address, blood_group, units, age, dob, hospital, status) VALUES(?,?,?,?,?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            // ✅ FIX 1: use real user_id
            ps.setInt(1, user.getId());

            ps.setString(2, name);
            ps.setString(3, email);
            ps.setString(4, contact);
            ps.setString(5, address);
            ps.setString(6, bloodGroup);
            ps.setInt(7, units);
            ps.setInt(8, age);

            // ✅ FIX 2: proper date
            ps.setDate(9, java.sql.Date.valueOf(dob));

            ps.setString(10, hospital);
            ps.setString(11, "Pending");

            int i = ps.executeUpdate();

            if (i > 0) {
                response.sendRedirect("donor-form.jsp?success=1");
            } else {
                response.sendRedirect("donor-form.jsp?error=1");
            }

        } catch (Exception e) {
            e.printStackTrace();

            // ✅ FIX 3: avoid blank page
            response.sendRedirect("donor-form.jsp?error=2");
        }
    }
}