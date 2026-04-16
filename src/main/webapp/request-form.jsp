<%@ page import="com.blooddonation.model.User" %>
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
    <title>Blood Request Form</title>

    <!-- Bootstrap CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f5f5f5;
        }

        .form-box {
            width: 600px;
            margin: 50px auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px gray;
        }
    </style>
</head>

<body>

<div class="form-box">

    <h3 class="text-center mb-4">Blood Request Form</h3>

    <!-- Success Message -->
    <%
        String success = request.getParameter("success");
        if (success != null) {
    %>
        <div class="alert alert-success">Request Submitted Successfully!</div>
    <%
        }
    %>

    <!-- Form -->
    <form action="RequestServlet" method="post">

        <div class="mb-3">
            <label>Name</label>
            <input type="text" name="name" value="<%= user.getName() %>" class="form-control" required>
        </div>

        <div class="mb-3">
            <label>Email</label>
            <input type="email" name="email" value="<%= user.getEmail() %>" class="form-control" required>
        </div>

        <div class="mb-3">
            <label>Contact</label>
            <input type="text" name="contact" class="form-control" placeholder="Enter contact number" required>
        </div>
        <div class="mb-3">
    <label>Age</label>
    <input type="number" name="age" class="form-control" min="1" required>
</div>

<div class="mb-3">
    <label>Date of Birth</label>
    <input type="date" name="dob" class="form-control" required>
</div>

<div class="mb-3">
    <label>Address</label>
    <textarea name="address" class="form-control" rows="2" placeholder="Enter full address" required></textarea>
</div>

        <div class="mb-3">
            <label>Blood Group</label>
            <select name="blood_group" class="form-control" required>
                <option value="">-- Select Blood Group --</option>
                <option>A+</option>
                <option>A-</option>
                <option>B+</option>
                <option>B-</option>
                <option>O+</option>
                <option>O-</option>
                <option>AB+</option>
                <option>AB-</option>
            </select>
        </div>

        <div class="mb-3">
            <label>Units Required</label>
            <input type="number" name="units" class="form-control" min="1" required>
        </div>

        <div class="mb-3">
            <label>Hospital</label>
            <select name="hospital" class="form-control" required>
                <option value="">-- Select Hospital --</option>
                <option>City Hospital</option>
                
            </select>
        </div>

        <div class="mb-3">
            <label>Reason</label>
            <textarea name="reason" class="form-control" rows="3" placeholder="Enter reason for request" required></textarea>
        </div>

        <button type="submit" class="btn btn-danger w-100">Submit Request</button>

        <div class="text-center mt-3">
            <a href="user-dashboard.jsp">Back to Dashboard</a>
        </div>

    </form>

</div>

</body>
</html>
