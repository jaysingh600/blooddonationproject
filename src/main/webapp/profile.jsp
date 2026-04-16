<%@ page import="java.sql.*" %>
<%@ page import="com.blooddonation.model.User" %>
<%@ page import="com.blooddonation.util.DBConnection" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // FULL USER DETAILS FROM DB
    String name = "";
    String email = "";
    String role = "";
    String phone = "";
    String bloodGroup = "";
    String city = "";
    String gender = "";

    try {
        Connection con = DBConnection.getConnection();
        String sql = "SELECT * FROM users WHERE email=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, user.getEmail());

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            name = rs.getString("name");
            email = rs.getString("email");
            role = rs.getString("role");
            phone = rs.getString("phone");
            bloodGroup = rs.getString("blood_group");
            city = rs.getString("city");
            gender = rs.getString("gender");
        }

    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Profile</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #111827, #1f2937);
            color: white;
        }

        .profile-card {
            width: 650px;
            margin: 60px auto;
            background: #111827;
            padding: 30px;
            border-radius: 16px;
            box-shadow: 0 0 20px rgba(0,0,0,0.4);
        }

        .title {
            text-align: center;
            color: #a78bfa;
            margin-bottom: 20px;
        }

        .table {
            color: white;
        }

        .badge-role {
            background: #a78bfa;
            padding: 5px 10px;
            border-radius: 8px;
        }
    </style>
</head>

<body>

<div class="profile-card">

    <h2 class="title">? My Profile</h2>

    <!-- BASIC INFO -->
    <table class="table table-bordered">
        <tr>
            <th>Name</th>
            <td><%= name %></td>
        </tr>

        <tr>
            <th>Email</th>
            <td><%= email %></td>
        </tr>

        <tr>
            <th>Role</th>
            <td><span class="badge-role"><%= role %></span></td>
        </tr>

        <tr>
            <th>Phone</th>
            <td><%= phone %></td>
        </tr>
        

        <tr>
            <th>Blood Group</th>
            <td><%= bloodGroup %></td>
        </tr>

        <tr>
            <th>Gender</th>
            <td><%= gender %></td>
        </tr>

        <tr>
            <th>City</th>
            <td><%= city %></td>
        </tr>
    </table>

    <!-- BACK BUTTON -->
    <div class="text-center mt-3">

        <% if ("donor".equals(role)) { %>
            <a href="donor-dashboard.jsp" class="btn btn-danger">Back</a>
        <% } else if ("requester".equals(role)) { %>
            <a href="user-dashboard.jsp" class="btn btn-danger">Back</a>
        <% } else { %>
            <a href="admin-dashboard.jsp" class="btn btn-danger">Back</a>
        <% } %>

    </div>

</div>

</body>
</html>