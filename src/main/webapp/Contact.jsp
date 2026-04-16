<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Contact - JP Blood Donation</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f5f5f5;
        }

        .box {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        .info-card {
            background: #ffecec;
            padding: 12px;
            border-radius: 10px;
        }

        input, textarea {
            border-radius: 8px !important;
        }
        .baground{
            background: linear-gradient(135deg, #0f172a, #1e293b);
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark baground">
    <div class="container">
        <a class="navbar-brand"> 🩸 LifeDrop</a>

        <div class="ms-auto">
            <a href="index.jsp" class="btn btn-light me-2">Home</a>
            <a href="About.jsp" class="btn btn-light me-2">About</a>
            <a href="Contact.jsp" class="btn btn-light me-2">Contact</a>
            <a href="login.jsp" class="btn btn-dark">Login</a>
        </div>
    </div>
</nav>

<div class="container mt-5">

    <div class="row g-4">

        <!-- LEFT SIDE (CONTACT INFO) -->
        <div class="col-lg-5">
            <div class="box">

                <p class="text-danger fw-bold text-uppercase">Contact Us</p>

                <h2 class="fw-bold">We Are Here To Help</h2>

                <p class="text-muted mt-2">
                    Reach us for emergency support, onboarding help, partnership, or technical assistance.
                </p>

                <div class="mt-4">

                    <div class="info-card mb-3">
                        <b>Emergency Helpline</b><br>
                        +91 90000 00000
                    </div>

                    <div class="info-card mb-3">
                        <b>Email Support</b><br>
                        support@jpblood.org
                    </div>

                    <div class="info-card">
                        <b>Address</b><br>
                        JP Blood Coordination Center, New Delhi, India
                    </div>

                </div>

            </div>
        </div>

        <!-- RIGHT SIDE (FORM) -->
        <div class="col-lg-7">
            <div class="box">

                <h4 class="fw-bold">Send a Message</h4>
                <p class="text-muted small">This form is currently informational and will be wired next.</p>

                <form class="mt-4">

                    <div class="mb-3">
                        <label class="form-label">Full Name</label>
                        <input type="text" class="form-control" placeholder="Your full name">
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Email</label>
                        <input type="email" class="form-control" placeholder="you@example.com">
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Subject</label>
                        <input type="text" class="form-control" placeholder="How can we help?">
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Message</label>
                        <textarea rows="5" class="form-control" placeholder="Write your message"></textarea>
                    </div>

                    <button type="button" class="btn btn-danger w-100">
                        Send Message
                    </button>

                </form>

            </div>
        </div>

    </div>

</div>

<!-- FOOTER -->
<footer class="baground text-white text-center mt-5 p-3">
    <p>© 2026 JP Blood Donation | All Rights Reserved ❤️</p>
</footer>

</body>
</html>