package com.blooddonation.controller;

import com.blooddonation.dao.UserDAO;
import com.blooddonation.model.User;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get form data
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        // Create User object
        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);
        user.setRole(role);

        // DAO call
        UserDAO dao = new UserDAO();
        boolean status = dao.register(user);

        if (status) {
            // Registration success
            response.sendRedirect("login.jsp?success=1");
        } else {
            // Registration failed
            response.sendRedirect("register.jsp?error=1");
        }
    }
}