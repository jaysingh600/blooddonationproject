<%@ page import="com.blooddonation.model.User" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.blooddonation.util.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null || !user.getRole().equals("requester")) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <title>User Dashboard</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

        <style>
            body {
                background: #f1f5f9;
                margin: 0;
                font-family: 'Poppins', sans-serif;
            }

            /* SIDEBAR */
            .sidebar {
                width: 240px;
                height: 100vh;
                background: linear-gradient(180deg, #0f172a, #020617);
                position: fixed;
                padding: 20px;
                box-shadow: 4px 0 20px rgba(0,0,0,0.2);
            }

            .sidebar h4 {
                color: #a78bfa;
                margin-bottom: 25px;
            }

            .sidebar button {
                width: 100%;
                background: none;
                border: none;
                color: #cbd5e1;
                padding: 12px;
                text-align: left;
                border-radius: 10px;
                margin-bottom: 10px;
                transition: 0.3s;
            }

            .sidebar button:hover,
            .sidebar button.active {
                background: linear-gradient(to right, #a78bfa, #3b82f6);
                color: white;
            }

            /* MAIN */
            .main {
                margin-left: 260px;
                padding: 25px;
            }

            /* HEADER */
            .top-header {
                background: white;
                padding: 20px 25px;
                border-radius: 16px;
                margin-bottom: 25px;

                display: flex;
                justify-content: space-between;
                align-items: center;

                box-shadow: 0 8px 25px rgba(0,0,0,0.06);
            }

            .top-header h2 {
                margin: 0;
                font-weight: 600;
            }

            .top-header p {
                margin: 0;
                font-size: 14px;
                color: gray;
            }

            .admin-info {
                display: flex;
                gap: 10px;
                align-items: center;
                font-weight: 500;
            }

            /* CARD */
            .card-box {
                background: linear-gradient(135deg, #ffffff, #f8fafc);
                padding: 25px;
                border-radius: 18px;
                border: none;

                box-shadow:
                    0 15px 35px rgba(0,0,0,0.08),
                    0 5px 15px rgba(0,0,0,0.05);

                transition: 0.3s;
            }

            .card-box:hover {
                transform: translateY(-6px);
                box-shadow:
                    0 25px 50px rgba(0,0,0,0.12),
                    0 10px 25px rgba(0,0,0,0.08);
            }

            /* BUTTON */
            .btn-danger {
                background: linear-gradient(to right, #ef4444, #dc2626);
                border: none;
            }

            .btn-dark {
                background: #020617;
            }

            /* TABLE */
            .modern-table {
                width: 100%;
                background: white;
                border-radius: 12px;
                overflow: hidden;

                box-shadow: 0 10px 25px rgba(0,0,0,0.05);
            }

            .modern-table th {
                background: #0f172a;
                color: white;
                padding: 12px;
            }

            .modern-table td {
                padding: 12px;
            }

            .modern-table tr {
                border-bottom: 1px solid #eee;
            }

            .modern-table tr:hover td {
                background: #f1f5f9;
            }

            /* BADGES */
            .badge-pending {
                background: #facc15;
                padding: 6px 12px;
                border-radius: 6px;
            }

            .badge-approved {
                background: #22c55e;
                color: white;
                padding: 6px 12px;
                border-radius: 6px;
            }

            .badge-rejected {
                background: #ef4444;
                color: white;
                padding: 6px 12px;
                border-radius: 6px;
            }

            .reason {
                color: #ef4444;
                font-size: 12px;
            }

            /* PROFILE */
            .profile-grid {
                display: grid;
                grid-template-columns: repeat(2, 1fr);
                gap: 15px;
            }

            .profile-item {
                background: #f8fafc;
                padding: 15px;
                border-radius: 12px;
                border: 1px solid #e5e7eb;
                transition: 0.3s;
            }

            .profile-item:hover {
                background: #eef2ff;
            }

            .profile-item b {
                display: block;
                font-size: 13px;
                color: #6b7280;
            }

            .profile-item span {
                font-size: 15px;
                font-weight: 600;
                color: #111827;
            }

            /* SECTION */
            .section {
                display: none;
            }

            .section.active {
                display: block;
            }
        </style>

        <script>
            function showSection(id) {
                let sections = document.querySelectorAll(".section");
                sections.forEach(sec => sec.classList.remove("active"));

                document.getElementById(id).classList.add("active");

                let buttons = document.querySelectorAll(".menu-btn");
                buttons.forEach(btn => btn.classList.remove("active"));

                event.target.classList.add("active");
            }
        </script>
    </head>

    <body>

        <!-- SIDEBAR -->
        <div class="sidebar">
            <h4>🩸 LifeDrop</h4>


            <button class="menu-btn" onclick="showSection('history')">My Requests</button>
            <button class="menu-btn" onclick="showSection('profile')">My Profile</button>

            <a href="request-form.jsp" class="btn btn-danger mt-3 w-100">Request Blood</a>
            <a href="LogoutServlet" class="btn btn-dark mt-2 w-100">Logout</a>
        </div>

        <!-- MAIN -->
        <div class="main">

            <div class="top-header">
                <div>
                    <h2>Requester Dashboard</h2>
                    <p>Welcome back, <%= user.getName()%> 👋</p>
                </div>

                <div class="admin-info">
                    <span>📋 Requester</span>
                    <span class="badge bg-success">Active</span>
                </div>
            </div>



            <!-- HISTORY -->
            <div id="history" class="section">
                <h3>Your Blood Requests</h3>

                <table class="modern-table mt-3">
                    <tr>
                        <th>Blood Group</th>
                        <th>Units</th>
                        <th>Hospital</th>
                        <th>Status</th>
                    </tr>

                    <%
                        try {
                            Connection con = DBConnection.getConnection();
                            String sql = "SELECT * FROM blood_requests WHERE email=?";
                            PreparedStatement ps = con.prepareStatement(sql);
                            ps.setString(1, user.getEmail());

                            ResultSet rs = ps.executeQuery();

                            while (rs.next()) {
                                String status = rs.getString("status");
                    %>

                    <tr>
                        <td><%= rs.getString("blood_group")%></td>
                        <td><%= rs.getInt("units")%></td>
                        <td><%= rs.getString("hospital")%></td>

                        <td>
                            <% if ("Pending".equals(status)) { %>
                            <span class="badge-pending">Pending</span>
                            <% } else if ("Approved".equals(status)) { %>
                            <span class="badge-approved">Approved</span>
                            <% } else {%>
                            <span class="badge-rejected">Rejected</span>
                            <br><span class="reason">Reason: <%= rs.getString("reason")%></span>
                            <% } %>
                        </td>
                    </tr>

                    <%
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    %>

                </table>
            </div>

            <!-- PROFILE -->
            <!-- PROFILE -->
            <div id="profile" class="section">
                <h3>My Profile</h3>

                <div class="card-box mt-3">

                    <%
                        try {
                            Connection con = DBConnection.getConnection();

                            String sql = "SELECT * FROM blood_requests WHERE email=? ORDER BY id DESC LIMIT 1";
                            PreparedStatement ps = con.prepareStatement(sql);
                            ps.setString(1, user.getEmail());

                            ResultSet rs = ps.executeQuery();

                            if (rs.next()) {
                    %>

                    <div class="profile-grid">

                        <div class="profile-item">
                            <b>Name</b>
                            <span><%= rs.getString("name")%></span>
                        </div>

                        <div class="profile-item">
                            <b>Email</b>
                            <span><%= rs.getString("email")%></span>
                        </div>

                        <div class="profile-item">
                            <b>Contact</b>
                            <span><%= rs.getString("contact")%></span>
                        </div>

                        <div class="profile-item">
                            <b>Age</b>
                            <span><%= rs.getInt("age")%></span>
                        </div>

                        <div class="profile-item">
                            <b>Date of Birth</b>
                            <span><%= rs.getDate("dob")%></span>
                        </div>

                        <div class="profile-item">
                            <b>Address</b>
                            <span><%= rs.getString("address")%></span>
                        </div>

                        <div class="profile-item">
                            <b>Blood Group</b>
                            <span><%= rs.getString("blood_group")%></span>
                        </div>

                    </div>

                    <%
                    } else {
                    %>
                    <p class="text-danger">No profile data found. Please submit request first.</p>
                    <%
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    %>

                </div>
            </div>

        </div>

    </body>
</html>