<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
    <head>
        <title>About - Blood Donation</title>

        <!-- Bootstrap -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

        <style>
            body {
                background: #f5f5f5;
            }

            .section-box {
                background: white;
                border-radius: 15px;
                padding: 30px;
                box-shadow: 0 0 10px rgba(0,0,0,0.1);
            }

            .step-card {
                background: #ffecec;
                border-radius: 10px;
                padding: 15px;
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

            <!-- ABOUT SECTION -->
            <div class="section-box mb-4">
                <p class="text-uppercase text-danger fw-bold">About JP Blood Donation</p>

                <h2 class="fw-bold">
                    A Unified Platform For Faster Blood Coordination
                </h2>

                <p class="text-muted mt-3">
                    We built this platform to reduce delays between blood donation, blood requests, and hospital
                    response. By connecting roles with clear workflows and secure approval systems, we make critical
                    blood support more reliable.
                </p>
            </div>

            <!-- MISSION & VISION -->
            <div class="row mb-4">
                <div class="col-md-6">
                    <div class="section-box">
                        <h4 class="fw-bold">Our Mission</h4>
                        <p class="text-muted mt-2">
                            Create a transparent and accountable blood management ecosystem where every approved action is
                            traceable and every unit movement is synchronized.
                        </p>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="section-box">
                        <h4 class="fw-bold">Our Vision</h4>
                        <p class="text-muted mt-2">
                            A future where no urgent patient waits due to process inefficiency, and every donor contribution
                            is routed quickly and safely.
                        </p>
                    </div>
                </div>
            </div>

            <!-- HOW IT WORKS -->
            <div class="section-box">
                <h4 class="fw-bold mb-3">How The Platform Works</h4>

                <div class="row g-3">

                    <!-- Step 1 -->
                    <div class="col-md-6">
                        <div class="step-card">
                            <small class="text-danger fw-bold">Step 1</small>
                            <h6 class="fw-bold">Submit Request</h6>
                            <p class="text-muted small">
                                Donors and blood requesters submit forms with hospital selection and required details.
                            </p>
                        </div>
                    </div>

                    <!-- Step 2 -->
                    <div class="col-md-6">
                        <div class="step-card">
                            <small class="text-danger fw-bold">Step 2</small>
                            <h6 class="fw-bold">Admin Verification</h6>
                            <p class="text-muted small">
                                Admin reviews requests and approves or rejects based on policy and availability.
                            </p>
                        </div>
                    </div>

                    <!-- Step 3 -->
                    <div class="col-md-6">
                        <div class="step-card">
                            <small class="text-danger fw-bold">Step 3</small>
                            <h6 class="fw-bold">Inventory Sync</h6>
                            <p class="text-muted small">
                                Approved donor requests add stock and approved blood requests deduct stock safely.
                            </p>
                        </div>
                    </div>

                    <!-- Step 4 -->
                    <div class="col-md-6">
                        <div class="step-card">
                            <small class="text-danger fw-bold">Step 4</small>
                            <h6 class="fw-bold">Status Transparency</h6>
                            <p class="text-muted small">
                                All stakeholders track status and notifications across their dashboards.
                            </p>
                        </div>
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
