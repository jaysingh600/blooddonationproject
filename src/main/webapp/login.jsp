<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - JP Blood Donation</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: #f1f5f9;
        }

        /* NAVBAR */
        .navbar {
            background: linear-gradient(135deg, #0f172a, #1e293b);
        }

        /* MAIN CONTAINER */
        .main-box {
            width: 900px;
            height: 500px;
            margin: 60px auto;
            display: flex;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }

        /* LEFT SIDE */
        .left-box {
            width: 50%;
            background: linear-gradient(135deg, #0f172a, #1e293b, #1e40af);
            color: white;
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 40px;
        }

        .left-box h1 {
            font-weight: 600;
            font-size: 36px;
             text-shadow: 0 0 10px rgba(255,255,255,0.2);
        }

        .left-box p {
            margin-top: 20px;
            font-size: 14px;
            opacity: 0.9;
        }

        /* RIGHT SIDE */
        .right-box {
            width: 50%;
            background:rgba(255,255,255,0.9);
            padding: 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .form-control {
            border-radius: 10px;
            padding: 10px;
             border: 1px solid #cbd5e1;
    transition: 0.3s;
        }

        .btn-login {
            background: linear-gradient(to right,#1e293b, #1e40af);
            border: none;
            border-radius: 10px;
            padding: 12px;
            color: white;
            font-weight: 500;
            transition: 0.3s;
        }

        .btn-login:hover {
            background: linear-gradient(to right, #0f172a, #1e3a8a);
    transform: scale(1.02);
        }

        footer {
            background: linear-gradient(135deg, #0f172a, #1e293b);
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark px-4">
    <a class="navbar-brand fw-bold">🩸 LifeDrop</a>

    <div class="ms-auto">
        <a href="index.jsp" class="btn btn-outline-light btn-sm me-2">Home</a>
        <a href="About.jsp" class="btn btn-outline-light btn-sm me-2">About</a>
        <a href="Contact.jsp" class="btn btn-outline-light btn-sm">Contact</a>
    </div>
</nav>

<!-- MAIN LOGIN BOX -->
<div class="main-box">

    <!-- LEFT SIDE -->
    <div class="left-box">
        <h1>Secure Access Portal</h1>
        <p>
            Manage your blood donation activities and connect with people in need.
            Fast, secure, and transparent system.
        </p>
    </div>

    <!-- RIGHT SIDE -->
    <div class="right-box">

        <h3 class="mb-3 text-center">Login</h3>

        <!-- ERROR -->
        <%
            String error = request.getParameter("error");
            if (error != null) {
        %>
            <div class="alert alert-danger text-center">
                Invalid Email or Password!
            </div>
        <%
            }
        %>

        <form action="LoginServlet" method="post">

            <div class="mb-3">
                <input type="email" name="email" class="form-control" placeholder="Enter email" required>
            </div>

            <div class="mb-3">
                <input type="password" name="password" class="form-control" placeholder="Enter password" required>
            </div>

            <div class="mb-2 text-end">
                <a href="#" style="font-size: 13px;">Forgot Password?</a>
            </div>

            <button type="submit" class="btn btn-login w-100">
                Login
            </button>

            <div class="text-center mt-3">
                <a href="register.jsp">Create account? Signup</a>
            </div>

        </form>
    </div>

</div>

<!-- FOOTER -->
<footer class="text-white text-center p-3">
    <small>© 2026 JP Blood Donation | Every Drop Matters ❤️</small>
</footer>

</body>
</html>