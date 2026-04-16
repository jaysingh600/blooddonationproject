<%@ page import="java.sql.*" %>
<%@ page import="com.blooddonation.model.User" %>
<%@ page import="com.blooddonation.util.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null || !user.getRole().equals("admin")) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <title>Admin Dashboard</title>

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
    color: #f87171;
    margin-bottom: 30px;
}

.sidebar button {
    width: 100%;
    background: none;
    border: none;
    color: #cbd5e1;
    padding: 12px;
    text-align: left;
    border-radius: 10px;
    transition: 0.3s;
}

.sidebar button:hover,
.sidebar button.active {
    background: linear-gradient(to right, #ef4444, #3b82f6);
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

/* CARDS */
.card-box {
    background: linear-gradient(135deg, #ffffff, #f8fafc);
    padding: 25px;
    border-radius: 18px;
    text-align: center;
    border: none;

    position: relative;
    overflow: hidden;

    box-shadow:
        0 15px 35px rgba(0,0,0,0.08),
        0 5px 15px rgba(0,0,0,0.05);

    transition: 0.3s;
}

.card-box h3 {
    font-size: 28px;
    font-weight: 700;
    margin-top: 10px;
}

.card-box:hover {
    transform: translateY(-8px);
    box-shadow:
        0 25px 50px rgba(0,0,0,0.12),
        0 10px 25px rgba(0,0,0,0.08);
}

/* TOP LINE EFFECT */
.card-box::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    height: 5px;
    width: 100%;
    background: linear-gradient(to right, #ef4444, #3b82f6);
}

/* GRID GAP */
.row {
    row-gap: 25px;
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
    font-weight: 500;
}

.modern-table td {
    padding: 12px;
    border-bottom: 1px solid #eee;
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

/* SECTION */
.section {
    display: none;
}

.section.active {
    display: block;
}

h3 {
    margin-bottom: 20px;
}
        </style>

        <script>
            function showSection(id) {
                document.querySelectorAll(".section").forEach(s => s.classList.remove("active"));
                document.getElementById(id).classList.add("active");

                document.querySelectorAll(".menu-btn").forEach(b => b.classList.remove("active"));
                event.target.classList.add("active");
            }

            function rejectAction(id, type) {
                let reason = prompt("Enter rejection reason:");

                if (reason != null && reason.trim() !== "") {
                    window.location.href =
                            "AdminServlet?action=reject&type=" + type +
                            "&id=" + id +
                            "&reason=" + encodeURIComponent(reason);
                } else {
                    alert("Reason is required!");
                }
            }

        </script>

    </head>

    <body>
        
        
        <!-- SIDEBAR -->
        <div class="sidebar">
            <h4>🩸 LifeDrop</h4>
            
            <h4>Admin</h4>

            <button class="menu-btn active" onclick="showSection('stats')">Dashboard</button>
            <button class="menu-btn" onclick="showSection('inventory')">Inventory</button>
            <button class="menu-btn" onclick="showSection('donors')">Donors</button>
            <button class="menu-btn" onclick="showSection('requests')">Requests</button>
            <button class="menu-btn" onclick="showSection('users')">Users</button>

            <a href="LogoutServlet" class="btn btn-danger mt-3 w-100">Logout</a>
        </div>

        <div class="main">
            <!-- TOP HEADER -->
            <div class="top-header">
                <div>
                    <h2>Admin Dashboard</h2>
                    <p>Welcome back, manage everything from here</p>
                </div>

                <div class="admin-info">
                    <span>👤 Admin</span>
                    <span class="badge bg-success">Online</span>
                </div>
            </div>


            <%
                Connection con = DBConnection.getConnection();
                ResultSet rs;

                /* COUNTS */
                int td = 0, pd = 0, ad = 0, rd = 0;
                int tr = 0, pr = 0, ar = 0, rr = 0;

                rs = con.createStatement().executeQuery("SELECT COUNT(*) FROM donors");
                if (rs.next()) {
                    td = rs.getInt(1);
                }
                rs = con.createStatement().executeQuery("SELECT COUNT(*) FROM donors WHERE status='Pending'");
                if (rs.next()) {
                    pd = rs.getInt(1);
                }
                rs = con.createStatement().executeQuery("SELECT COUNT(*) FROM donors WHERE status='Approved'");
                if (rs.next()) {
                    ad = rs.getInt(1);
                }
                rs = con.createStatement().executeQuery("SELECT COUNT(*) FROM donors WHERE status='Rejected'");
                if (rs.next()) {
                    rd = rs.getInt(1);
                }

                rs = con.createStatement().executeQuery("SELECT COUNT(*) FROM blood_requests");
                if (rs.next()) {
                    tr = rs.getInt(1);
                }
                rs = con.createStatement().executeQuery("SELECT COUNT(*) FROM blood_requests WHERE status='Pending'");
                if (rs.next()) {
                    pr = rs.getInt(1);
                }
                rs = con.createStatement().executeQuery("SELECT COUNT(*) FROM blood_requests WHERE status='Approved'");
                if (rs.next()) {
                    ar = rs.getInt(1);
                }
                rs = con.createStatement().executeQuery("SELECT COUNT(*) FROM blood_requests WHERE status='Rejected'");
                if (rs.next())
                    rr = rs.getInt(1);
            %>

            <!-- DASHBOARD -->
            <div id="stats" class="section active">
                <div class="row">

                    <div class="col-md-3"><div class="card-box">Total Donors<h3><%=td%></h3></div></div>
                    <div class="col-md-3"><div class="card-box text-warning">Pending<h3><%=pd%></h3></div></div>
                    <div class="col-md-3"><div class="card-box text-success">Approved<h3><%=ad%></h3></div></div>
                    <div class="col-md-3"><div class="card-box text-danger">Rejected<h3><%=rd%></h3></div></div>

                    <div class="col-md-3"><div class="card-box">Total Requests<h3><%=tr%></h3></div></div>
                    <div class="col-md-3"><div class="card-box text-warning">Pending<h3><%=pr%></h3></div></div>
                    <div class="col-md-3"><div class="card-box text-success">Approved<h3><%=ar%></h3></div></div>
                    <div class="col-md-3"><div class="card-box text-danger">Rejected<h3><%=rr%></h3></div></div>

                </div>
            </div>

            <!-- INVENTORY -->
            <div id="inventory" class="section">
                <h3>Blood Inventory</h3>
                <div class="row">

                    <%
                        rs = con.createStatement().executeQuery("SELECT * FROM blood_inventory");
                        while (rs.next()) {
                    %>

                    <div class="col-md-3 mb-3">
                        <div class="card-box">
                            <h5><%=rs.getString("blood_group")%></h5>
                            <h3><%=rs.getInt("units_available")%> unit</h3>
                        </div>
                    </div>

                    <% } %>

                </div>
            </div>
            <!-- ================= DONORS ================= -->
            <div id="donors" class="section">
                <h3>Donors</h3>

                <table class="modern-table">
                    <tr>
                        <th>Name</th>
                        <th>Contact</th>
                        <th>Blood</th>
                        <th>Units</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>

                    <%
                        rs = con.createStatement().executeQuery("SELECT * FROM donors");

                        while (rs.next()) {
                            String status = rs.getString("status");
                    %>

                    <tr>
                        <td><%= rs.getString("name")%></td>
                        <td><%= rs.getString("contact")%></td>
                        <td><%= rs.getString("blood_group")%></td>
                        <td><%= rs.getInt("units")%></td>

                        <td>
                            <% if ("Pending".equals(status)) { %>
                            <span class="badge-pending">Pending</span>
                            <% } else if ("Approved".equals(status)) { %>
                            <span class="badge-approved">Approved</span>
                            <% } else {%>
                            <span class="badge-rejected">Rejected</span><br>
                            <small class="text-danger">
                                Reason: <%= rs.getString("reason")%>
                            </small>
                            <% } %>
                        </td>

                        <td>
                            <% if ("Pending".equals(status)) {%>

                            <a href="AdminServlet?action=approveDonor&id=<%= rs.getInt("id")%>"
                               class="btn btn-success btn-sm">Approve</a>

                            <button onclick="rejectAction(<%= rs.getInt("id")%>, 'donor')"
                                    class="btn btn-danger btn-sm">Reject</button>

                            <% } else { %>
                            <span class="text-muted">Completed</span>
                            <% } %>
                        </td>
                    </tr>

                    <% } %>
                </table>
            </div>


            <!-- ================= REQUESTS ================= -->
            <div id="requests" class="section">
                <h3>Requests</h3>

                <table class="modern-table">
                    <tr>
                        <th>Name</th>
                        <th>Contact</th>
                        <th>Blood</th>
                        <th>Units</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>

                    <%
                        rs = con.createStatement().executeQuery("SELECT * FROM blood_requests");

                        while (rs.next()) {
                            String status = rs.getString("status");
                    %>

                    <tr>
                        <td><%= rs.getString("name")%></td>
                        <td><%= rs.getString("contact")%></td>
                        <td><%= rs.getString("blood_group")%></td>
                        <td><%= rs.getInt("units")%></td>

                        <td>
                            <% if ("Pending".equals(status)) { %>
                            <span class="badge-pending">Pending</span>
                            <% } else if ("Approved".equals(status)) { %>
                            <span class="badge-approved">Approved</span>
                            <% } else {%>
                            <span class="badge-rejected">Rejected</span><br>
                            <small class="text-danger">
                                Reason: <%= rs.getString("reason")%>
                            </small>
                            <% } %>
                        </td>

                        <td>
                            <% if ("Pending".equals(status)) {%>

                            <a href="AdminServlet?action=approveRequest&id=<%= rs.getInt("id")%>"
                               class="btn btn-success btn-sm">Approve</a>

                            <button onclick="rejectAction(<%= rs.getInt("id")%>, 'request')"
                                    class="btn btn-danger btn-sm">Reject</button>

                            <% } else { %>
                            <span class="text-muted">Completed</span>
                            <% } %>
                        </td>
                    </tr>

                    <% } %>
                </table>
            </div>

            <!-- USERS -->
            <div id="users" class="section">
                <h3>Users</h3>

                <table class="modern-table">
                    <tr><th>Name</th><th>Email</th><th>Role</th><th>Action</th></tr>

                    <%
                        rs = con.createStatement().executeQuery("SELECT * FROM users");
                        while (rs.next()) {
                    %>

                    <tr>
                        <td><%=rs.getString("name")%></td>
                        <td><%=rs.getString("email")%></td>
                        <td><%=rs.getString("role")%></td>
                        <td>
                            <a href="AdminServlet?action=deleteUser&id=<%=rs.getInt("id")%>"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Delete user?')">Delete</a>
                        </td>
                    </tr>

                    <% }%>

                </table>
            </div>

        </div>

    </body>
</html>