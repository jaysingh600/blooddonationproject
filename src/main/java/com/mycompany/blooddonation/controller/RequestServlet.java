package com.blooddonation.controller;

import com.blooddonation.util.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/RequestServlet")
public class RequestServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Form data
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String contact = request.getParameter("contact");

        int age = Integer.parseInt(request.getParameter("age"));
        String dob = request.getParameter("dob");
        String address = request.getParameter("address");

        String bloodGroup = request.getParameter("blood_group");
        int units = Integer.parseInt(request.getParameter("units"));
        String hospital = request.getParameter("hospital");
        String reason = request.getParameter("reason");

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO blood_requests " +
                    "(name, email, contact, age, dob, address, blood_group, units, hospital, reason, status) " +
                    "VALUES (?,?,?,?,?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, contact);
            ps.setInt(4, age);
            ps.setString(5, dob);
            ps.setString(6, address);
            ps.setString(7, bloodGroup);
            ps.setInt(8, units);
            ps.setString(9, hospital);
            ps.setString(10, reason);
            ps.setString(11, "Pending");

            int i = ps.executeUpdate();

            if (i > 0) {
                response.sendRedirect("request-form.jsp?success=1");
            } else {
                response.sendRedirect("request-form.jsp?error=1");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("request-form.jsp?error=1");
        }
    }
}