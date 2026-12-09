<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="Secure_Paper_Evalution_System.About" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>About Us - SecurePaper</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="assets/css/style.css" />
</head>
<body class="d-flex flex-column min-vh-100">
<form id="form1" runat="server">

    <nav class="navbar navbar-expand-lg sticky-top sp-navbar">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center gap-2" href="Index.aspx">
                <div class="sp-brand-icon"><i class="bi bi-shield-lock-fill"></i></div>
                <span class="fs-4 fw-extrabold text-dark">Secure<span class="sp-text-gradient">Paper</span></span>
            </a>

            <button class="navbar-toggler border-0 shadow-none" type="button" data-bs-toggle="collapse" data-bs-target="#landingNavbar">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="landingNavbar">
                <ul class="navbar-nav mx-auto mb-2 mb-lg-0">
                    <li class="nav-item"><a class="nav-link sp-nav-link" href="Index.aspx">Home</a></li>
                    <li class="nav-item"><a class="nav-link sp-nav-link active" href="About.aspx">About</a></li>
                    <li class="nav-item"><a class="nav-link sp-nav-link" href="Index.aspx#features">Features</a></li>
                    <li class="nav-item"><a class="nav-link sp-nav-link" href="Index.aspx#departments">Departments</a></li>
                    <li class="nav-item"><a class="nav-link sp-nav-link" href="Index.aspx#faculty">Faculty</a></li>
                    <li class="nav-item"><a class="nav-link sp-nav-link" href="Contact.aspx">Contact</a></li>
                    <li class="nav-item"><a class="nav-link sp-nav-link" href="FAQ.aspx">FAQ</a></li>
                </ul>
                <a href="Login.aspx" class="btn btn-sp-primary"><i class="bi bi-box-arrow-in-right"></i> Login</a>
            </div>
        </div>
    </nav>

    <div class="container py-5 flex-grow-1">
        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="Index.aspx"><i class="bi bi-house me-1"></i> Home</a></li>
                <li class="breadcrumb-item active">About Us</li>
            </ol>
        </nav>

        <div class="text-center mb-5">
            <span class="sp-badge-pill sp-badge-primary mb-2">Institutional Mission</span>
            <h1 class="fw-extrabold display-5 mb-2">Empowering Educational Excellence</h1>
            <p class="text-muted fs-6">Enterprise grade architecture designed specifically for higher education academic examination management.</p>
        </div>

        <div class="row g-5 align-items-center mb-5">
            <div class="col-lg-6">
                <h3 class="fw-bold mb-3">Next-Generation Examination ERP</h3>
                <p class="text-muted mb-3">SecurePaper is engineered for higher education institutions, universities, and polytechnics seeking a secure and accessible digital examination infrastructure.</p>
                <p class="text-muted mb-4">The system separates student test workflows, faculty paper authoring, evaluator paper grading, and administrative governance into four distinct role-based security areas.</p>

                <div class="d-flex flex-column gap-2">
                    <div class="d-flex align-items-center gap-2">
                        <i class="bi bi-check-circle-fill text-success fs-5"></i>
                        <span class="fw-semibold">Question Paper Time-Lock Encryption</span>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <i class="bi bi-check-circle-fill text-success fs-5"></i>
                        <span class="fw-semibold">Split-Screen PDF Evaluation with Score Calculations</span>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <i class="bi bi-check-circle-fill text-success fs-5"></i>
                        <span class="fw-semibold">MCQ Quiz Engine with Timer Restrictions</span>
                    </div>
                </div>
            </div>

            <div class="col-lg-6">
                <div class="sp-feature-card p-4">
                    <h4 class="fw-bold mb-4 d-flex align-items-center gap-2">
                        <i class="bi bi-cpu-fill text-primary"></i> Technical Architecture
                    </h4>

                    <ul class="list-unstyled d-flex flex-column gap-3 mb-0">
                        <li class="d-flex align-items-start gap-3">
                            <div class="sp-icon-square blue p-2"><i class="bi bi-layers"></i></div>
                            <div>
                                <strong class="d-block text-dark">HTML5 & Plus Jakarta Sans UI</strong>
                                <span class="text-muted small">Responsive interface styled with CSS design tokens.</span>
                            </div>
                        </li>

                        <li class="d-flex align-items-start gap-3">
                            <div class="sp-icon-square cyan p-2"><i class="bi bi-bootstrap"></i></div>
                            <div>
                                <strong class="d-block text-dark">Bootstrap 5.3.3</strong>
                                <span class="text-muted small">Responsive grid and components for different screen sizes.</span>
                            </div>
                        </li>

                        <li class="d-flex align-items-start gap-3">
                            <div class="sp-icon-square purple p-2"><i class="bi bi-bar-chart"></i></div>
                            <div>
                                <strong class="d-block text-dark">Chart.js Visual Analytics</strong>
                                <span class="text-muted small">Graphic representation of department pass rates and throughput.</span>
                            </div>
                        </li>

                        <li class="d-flex align-items-start gap-3">
                            <div class="sp-icon-square emerald p-2"><i class="bi bi-code-slash"></i></div>
                            <div>
                                <strong class="d-block text-dark">ASP.NET Server Controls</strong>
                                <span class="text-muted small">Compatible with Web Forms Code-Behind (C#) and SQL Server.</span>
                            </div>
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </div>

    <footer class="sp-footer mt-auto">
        <div class="container">
            <div class="row g-4 mb-4">
                <div class="col-lg-4">
                    <div class="d-flex align-items-center gap-2 mb-3">
                        <div class="sp-brand-icon"><i class="bi bi-shield-lock-fill"></i></div>
                        <span class="fs-4 fw-extrabold text-white">SecurePaper</span>
                    </div>
                    <p class="small text-muted mb-0">College Examination Management System built for ASP.NET (C#) and SQL Server.</p>
                </div>

                <div class="col-6 col-lg-2">
                    <h6>Portals</h6>
                    <ul class="list-unstyled d-flex flex-column gap-2">
                        <li><a href="Login.aspx">Faculty Portal</a></li>
                        <li><a href="Login.aspx">Student Portal</a></li>
                        <li><a href="Login.aspx">Evaluator Portal</a></li>
                        <li><a href="Login.aspx">Admin Portal</a></li>
                    </ul>
                </div>

                <div class="col-6 col-lg-2">
                    <h6>Quick Links</h6>
                    <ul class="list-unstyled d-flex flex-column gap-2">
                        <li><a href="Index.aspx">Home</a></li>
                        <li><a href="About.aspx">About System</a></li>
                        <li><a href="FAQ.aspx">FAQ</a></li>
                        <li><a href="Contact.aspx">Contact Us</a></li>
                    </ul>
                </div>

                <div class="col-lg-4">
                    <h6>Examination Support</h6>
                    <p class="small text-muted mb-1"><i class="bi bi-envelope-fill text-primary me-2"></i> support@securepaper.edu</p>
                    <p class="small text-muted mb-0"><i class="bi bi-telephone-fill text-primary me-2"></i> +1 (800) 555-EXAM</p>
                </div>
            </div>

            <div class="border-top border-secondary border-opacity-25 pt-3 text-center small text-muted">
                &copy; 2026 SecurePaper Examination System. All rights reserved.
            </div>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</form>
</body>
</html>