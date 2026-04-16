package com.blooddonation.controller;

import com.blooddonation.util.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {
            Connection con = DBConnection.getConnection();

            // ================= APPROVE DONOR =================
            if ("approveDonor".equals(action)) {

                int id = Integer.parseInt(request.getParameter("id"));

                String checkSql = "SELECT status FROM donors WHERE id=?";
                PreparedStatement checkPs = con.prepareStatement(checkSql);
                checkPs.setInt(1, id);
                ResultSet rsCheck = checkPs.executeQuery();

                if (rsCheck.next() && !rsCheck.getString("status").equals("Pending")) {
                    response.sendRedirect("admin-dashboard.jsp?msg=AlreadyProcessed");
                    return;
                }

                String getDonor = "SELECT blood_group, units FROM donors WHERE id=?";
                PreparedStatement ps1 = con.prepareStatement(getDonor);
                ps1.setInt(1, id);
                ResultSet rs = ps1.executeQuery();

                if (rs.next()) {
                    String bloodGroup = rs.getString("blood_group");
                    int units = rs.getInt("units");

                    String updateInventory = "UPDATE blood_inventory SET units_available = units_available + ? WHERE blood_group=?";
                    PreparedStatement ps2 = con.prepareStatement(updateInventory);
                    ps2.setInt(1, units);
                    ps2.setString(2, bloodGroup);
                    ps2.executeUpdate();
                }

                String updateStatus = "UPDATE donors SET status='Approved' WHERE id=?";
                PreparedStatement ps3 = con.prepareStatement(updateStatus);
                ps3.setInt(1, id);
                ps3.executeUpdate();
            }

            // ================= REJECT =================
            else if ("reject".equals(action)) {

                String type = request.getParameter("type");
                int id = Integer.parseInt(request.getParameter("id"));
                String reason = request.getParameter("reason");

                if (reason == null || reason.trim().isEmpty()) {
                    response.sendRedirect("admin-dashboard.jsp?msg=ReasonRequired");
                    return;
                }

                if ("donor".equals(type)) {

                    String checkSql = "SELECT status FROM donors WHERE id=?";
                    PreparedStatement checkPs = con.prepareStatement(checkSql);
                    checkPs.setInt(1, id);
                    ResultSet rs = checkPs.executeQuery();

                    if (rs.next() && !rs.getString("status").equals("Pending")) {
                        response.sendRedirect("admin-dashboard.jsp?msg=AlreadyProcessed");
                        return;
                    }

                    String sql = "UPDATE donors SET status='Rejected', reason=? WHERE id=?";
                    PreparedStatement ps = con.prepareStatement(sql);
                    ps.setString(1, reason);
                    ps.setInt(2, id);
                    ps.executeUpdate();
                }

                else if ("request".equals(type)) {

                    String checkSql = "SELECT status FROM blood_requests WHERE id=?";
                    PreparedStatement checkPs = con.prepareStatement(checkSql);
                    checkPs.setInt(1, id);
                    ResultSet rs = checkPs.executeQuery();

                    if (rs.next() && !rs.getString("status").equals("Pending")) {
                        response.sendRedirect("admin-dashboard.jsp?msg=AlreadyProcessed");
                        return;
                    }

                    String sql = "UPDATE blood_requests SET status='Rejected', reason=? WHERE id=?";
                    PreparedStatement ps = con.prepareStatement(sql);
                    ps.setString(1, reason);
                    ps.setInt(2, id);
                    ps.executeUpdate();
                }
            }

            // ================= APPROVE REQUEST =================
            else if ("approveRequest".equals(action)) {

                int id = Integer.parseInt(request.getParameter("id"));

                String checkSql = "SELECT status FROM blood_requests WHERE id=?";
                PreparedStatement checkPs = con.prepareStatement(checkSql);
                checkPs.setInt(1, id);
                ResultSet rsCheck = checkPs.executeQuery();

                if (rsCheck.next() && !rsCheck.getString("status").equals("Pending")) {
                    response.sendRedirect("admin-dashboard.jsp?msg=AlreadyProcessed");
                    return;
                }

                String getReq = "SELECT blood_group, units FROM blood_requests WHERE id=?";
                PreparedStatement ps1 = con.prepareStatement(getReq);
                ps1.setInt(1, id);
                ResultSet rs = ps1.executeQuery();

                if (rs.next()) {
                    String bloodGroup = rs.getString("blood_group");
                    int units = rs.getInt("units");

                    String checkInventory = "SELECT units_available FROM blood_inventory WHERE blood_group=?";
                    PreparedStatement ps2 = con.prepareStatement(checkInventory);
                    ps2.setString(1, bloodGroup);
                    ResultSet rs2 = ps2.executeQuery();

                    if (rs2.next()) {
                        int available = rs2.getInt("units_available");

                        if (available >= units) {

                            String update = "UPDATE blood_inventory SET units_available = units_available - ? WHERE blood_group=?";
                            PreparedStatement ps3 = con.prepareStatement(update);
                            ps3.setInt(1, units);
                            ps3.setString(2, bloodGroup);
                            ps3.executeUpdate();

                            String updateStatus = "UPDATE blood_requests SET status='Approved' WHERE id=?";
                            PreparedStatement ps4 = con.prepareStatement(updateStatus);
                            ps4.setInt(1, id);
                            ps4.executeUpdate();

                        } else {

                            String reason = "Not enough blood available";
                            String updateStatus = "UPDATE blood_requests SET status='Rejected', reason=? WHERE id=?";
                            PreparedStatement ps5 = con.prepareStatement(updateStatus);
                            ps5.setString(1, reason);
                            ps5.setInt(2, id);
                            ps5.executeUpdate();
                        }
                    }
                }
            }

            // ================= DEACTIVATE USER =================
            else if ("deactivateUser".equals(action)) {

                int id = Integer.parseInt(request.getParameter("id"));

                PreparedStatement ps = con.prepareStatement(
                        "UPDATE users SET status='inactive' WHERE id=?"
                );

                ps.setInt(1, id);
                ps.executeUpdate();
            }

            // ================= ACTIVATE USER =================
            else if ("activateUser".equals(action)) {

                int id = Integer.parseInt(request.getParameter("id"));

                PreparedStatement ps = con.prepareStatement(
                        "UPDATE users SET status='active' WHERE id=?"
                );

                ps.setInt(1, id);
                ps.executeUpdate();
            }
            else if ("deleteUser".equals(action)) {

    int id = Integer.parseInt(request.getParameter("id"));

    PreparedStatement ps = con.prepareStatement("DELETE FROM users WHERE id=?");
    ps.setInt(1, id);
    ps.executeUpdate();
}

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("admin-dashboard.jsp");
    }
}