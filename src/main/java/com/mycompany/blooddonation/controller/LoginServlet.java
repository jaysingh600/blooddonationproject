package com.blooddonation.controller;

import com.blooddonation.dao.UserDAO;
import com.blooddonation.model.User;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get form data
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // DAO object
        UserDAO dao = new UserDAO();
        User user = dao.login(email, password);

        if (user != null) {

            // Create session
            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            // Role-based redirect
            if (user.getRole().equals("admin")) {
                response.sendRedirect("admin-dashboard.jsp");

            } else if (user.getRole().equals("donor")) {
                response.sendRedirect("donor-dashboard.jsp");

            } else if (user.getRole().equals("requester")) {
                response.sendRedirect("user-dashboard.jsp");
            }

        } else {
            // Invalid login
            response.sendRedirect("login.jsp?error=1");
        }
    }
}