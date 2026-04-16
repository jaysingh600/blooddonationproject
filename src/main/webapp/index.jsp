<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>JP Blood Donation</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: #f4f6f9;
        }

        /* NAVBAR */
        .navbar {
            background: white;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .navbar-brand {
            font-weight: bold;
            color: #e60023 !important;
        }

        /* HERO */
        .hero {
            height: 90vh;
            background: linear-gradient(135deg, #0f172a, #1e293b);
            color: white;
            display: flex;
            align-items: center;
        }

        .hero h1 {
            font-size: 60px;
            font-weight: 700;
        }

        .hero span {
            color: #ff3b3b;
        }

        .hero p {
            color: #cbd5e1;
            margin-top: 15px;
        }

        .btn-red {
            background: #ff3b3b;
            color: white;
            border-radius: 30px;
            padding: 12px 25px;
        }

        .btn-outline-light {
            border-radius: 30px;
        }

        /* BLOOD CARDS */
        .section {
            padding: 60px 20px;
        }

        .card-box {
            background: white;
            border-radius: 15px;
            padding: 20px;
            transition: 0.3s;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
        }

        .card-box:hover {
            transform: translateY(-5px);
        }

        .blood-tag {
            background: #ff3b3b;
            color: white;
            padding: 10px 15px;
            border-radius: 10px;
            font-weight: bold;
            display: inline-block;
        }

        /* FOOTER */
        footer {
            background: #111827;
            color: #cbd5e1;
            padding: 20px;
            text-align: center;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand">🩸 LifeDrop</a>

        <div class="ms-auto">
            <a href="index.jsp" class=" btn btn-light me-3">Home</a>
            <a href="About.jsp" class=" btn btn-light me-3">About</a>
            <a href="Contact.jsp" class=" btn btn-light me-3">Contact</a>
            <a href="login.jsp" class="btn btn-outline-danger me-2">Login</a>
            <a href="register.jsp" class="btn btn-danger">Register</a>
        </div>
    </div>
</nav>

<!-- HERO SECTION -->
<div class="hero">
    <div class="container">
        <h1>
            Every Drop <span>Counts</span>, <br>
            Every Life Matters.
        </h1>

        <p>
            JP Blood Donation connects donors and patients quickly and safely.
            Help save lives by donating blood today.
        </p>

        <div class="mt-4">
            <a href="register.jsp" class="btn btn-red me-3">Start Saving Lives →</a>
            <a href="#about" class="btn btn-outline-light">Our Mission</a>
        </div>
    </div>
</div>

<!-- ABOUT -->
<div class="section text-center" id="about">
    <h2>About Our System</h2>
    <p class="mt-3">
        Our Blood Donation System connects donors with those in need.
        Admin manages requests and maintains real-time blood inventory.
    </p>
</div>

<!-- BLOOD COMPATIBILITY -->
<div class="section">
    <div class="container">
        <h2 class="text-center mb-5">Blood Compatibility Matrix</h2>

        <div class="row g-4">

            <!-- A+ -->
            <div class="col-md-3">
                <div class="card-box text-center">
                    <div class="blood-tag">A+</div>
                    <p class="mt-3"><b>Donate To:</b> A+, AB+</p>
                    <p><b>Receive From:</b> A+, A-, O+, O-</p>
                </div>
            </div>

            <!-- B+ -->
            <div class="col-md-3">
                <div class="card-box text-center">
                    <div class="blood-tag">B+</div>
                    <p class="mt-3"><b>Donate To:</b> B+, AB+</p>
                    <p><b>Receive From:</b> B+, B-, O+, O-</p>
                </div>
            </div>

            <!-- O+ -->
            <div class="col-md-3">
                <div class="card-box text-center">
                    <div class="blood-tag">O+</div>
                    <p class="mt-3"><b>Donate To:</b> O+, A+, B+, AB+</p>
                    <p><b>Receive From:</b> O+, O-</p>
                </div>
            </div>

            <!-- AB+ -->
            <div class="col-md-3">
                <div class="card-box text-center">
                    <div class="blood-tag">AB+</div>
                    <p class="mt-3"><b>Donate To:</b> AB+</p>
                    <p><b>Receive From:</b> All Groups</p>
                </div>
            </div>

            <!-- A- -->
            <div class="col-md-3">
                <div class="card-box text-center">
                    <div class="blood-tag">A-</div>
                    <p class="mt-3"><b>Donate To:</b> A+, A-, AB+, AB-</p>
                    <p><b>Receive From:</b> A-, O-</p>
                </div>
            </div>

            <!-- B- -->
            <div class="col-md-3">
                <div class="card-box text-center">
                    <div class="blood-tag">B-</div>
                    <p class="mt-3"><b>Donate To:</b> B+, B-, AB+, AB-</p>
                    <p><b>Receive From:</b> B-, O-</p>
                </div>
            </div>

            <!-- O- -->
            <div class="col-md-3">
                <div class="card-box text-center">
                    <div class="blood-tag">O-</div>
                    <p class="mt-3"><b>Donate To:</b> All Groups</p>
                    <p><b>Receive From:</b> O-</p>
                </div>
            </div>

            <!-- AB- -->
            <div class="col-md-3">
                <div class="card-box text-center">
                    <div class="blood-tag">AB-</div>
                    <p class="mt-3"><b>Donate To:</b> AB+, AB-</p>
                    <p><b>Receive From:</b> AB-, A-, B-, O-</p>
                </div>
            </div>

        </div>
    </div>
</div>

<!-- CONTACT -->
<div class="section text-center bg-light" id="contact">
    <h2>Contact Us</h2>
    <p>Email: support@blooddonation.com</p>
    <p>Phone: +91 9876543210</p>
</div>

<!-- FOOTER -->
<footer>
    <p>© 2026 JP Blood Donation System | Made with ❤️ by Jay Prakash</p>
</footer>

</body>
</html>