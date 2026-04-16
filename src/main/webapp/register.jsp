<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register - JP Blood Donation</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

    <style>
  body {
    margin: 0;
    font-family: 'Poppins', sans-serif;
    background: #e5e7eb;
}

/* NAVBAR (same as login) */
.navbar {
    background: linear-gradient(135deg, #0f172a, #1e293b);
}

/* MAIN CONTAINER */
.main-container {
    width: 70%;
    height: 80vh;
    margin: 50px auto;
    display: flex;
    border-radius: 20px;
    overflow: hidden;
    box-shadow: 0 10px 40px rgba(0,0,0,0.2);
}

/* LEFT SIDE (MATCH LOGIN DARK THEME) */
.left-box {
    width: 50%;
    background: linear-gradient(135deg, #0f172a, #1e293b, #1e40af);
    color: white;
    display: flex;
    flex-direction: column;
    justify-content: center;
    padding: 40px;
    text-align: center;
}

.left-box h1 {
    font-size: 32px;
    font-weight: 600;
    text-shadow: 0 0 10px rgba(255,255,255,0.2);
}

.left-box p {
    margin-top: 15px;
    font-size: 14px;
    color: #cbd5f5;
}

/* RIGHT SIDE (GLASS EFFECT LIKE LOGIN) */
.right-box {
    width: 50%;
    background: rgba(255,255,255,0.9);
    backdrop-filter: blur(10px);
    display: flex;
    justify-content: center;
    align-items: center;
}

/* CARD */
.register-card {
    width: 80%;
}

/* TITLE */
.register-card h2 {
    text-align: center;
    font-weight: 600;
    margin-bottom: 20px;
}

/* INPUT */
.form-control {
    border-radius: 10px;
    padding: 12px;
    font-size: 14px;
    border: 1px solid #cbd5e1;
    background: white;
    transition: 0.3s;
}

.form-control:focus {
    border-color: #1e40af;
    box-shadow: 0 0 8px rgba(30,64,175,0.3);
}

/* BUTTON (MATCH LOGIN) */
.btn-register {
    background: linear-gradient(to right, #1e293b, #1e40af);
    border: none;
    padding: 12px;
    border-radius: 10px;
    color: white;
    font-weight: 500;
    transition: 0.3s;
}

.btn-register:hover {
    background: linear-gradient(to right, #0f172a, #1e3a8a);
    transform: scale(1.02);
}

/* LINK */
.link {
    text-align: center;
    font-size: 14px;
    margin-top: 12px;
}

/* FOOTER */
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

<!-- MAIN -->
<div class="main-container">

    <!-- LEFT -->
    <div class="left-box">
        <h1>Join the Lifeline Network</h1>
        <p>
            Become a part of a powerful community saving lives every day.
            Register now and contribute to a better tomorrow.
        </p>
    </div>

    <!-- RIGHT -->
    <div class="right-box">

        <div class="register-card">

            <h2>Create Account</h2>

            <!-- ERROR -->
            <%
                String error = request.getParameter("error");
                if (error != null) {
            %>
                <div class="alert alert-danger text-center">
                    Registration Failed! Try again.
                </div>
            <%
                }
            %>

            <form action="RegisterServlet" method="post">

                <div class="mb-3">
                    <input type="text" name="name" class="form-control"
                           placeholder="Full Name" required>
                </div>

                <div class="mb-3">
                    <input type="email" name="email" class="form-control"
                           placeholder="Email Address" required>
                </div>

                <div class="mb-3">
                    <input type="password" name="password" class="form-control"
                           placeholder="Password" required>
                </div>

                <div class="mb-3">
                    <select name="role" class="form-control" required>
                        <option value="">-- Select Role --</option>
                        <option value="donor">🩸 Donor</option>
                        <option value="requester">📋 Requester</option>
                        <option value="admin">⚙️ Admin</option>
                    </select>
                </div>

                <button type="submit" class="btn btn-register w-100">
                    Register
                </button>

                <div class="link">
                    <a href="login.jsp">Already have an account? Login</a>
                </div>

            </form>

        </div>

    </div>

</div>

<!-- FOOTER -->
<footer class="text-white text-center p-3">
    <small>© 2026 JP Blood Donation | Every Drop Matters ❤️</small>
</footer>

</body>
</html>