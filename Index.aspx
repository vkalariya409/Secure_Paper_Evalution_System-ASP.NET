<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="Secure_Paper_Evalution_System.Index" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>SecurePaper - College Examination Management System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="assets/css/style.css" />
</head>
<body>
<form id="form1" runat="server">

    <!-- Navbar -->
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
                    <li class="nav-item"><a class="nav-link sp-nav-link active" href="Index.aspx">Home</a></li>
                    <li class="nav-item"><a class="nav-link sp-nav-link" href="About.aspx">About</a></li>
                    <li class="nav-item"><a class="nav-link sp-nav-link" href="#features">Features</a></li>
                    <li class="nav-item"><a class="nav-link sp-nav-link" href="#departments">Departments</a></li>
                    <li class="nav-item"><a class="nav-link sp-nav-link" href="#faculty">Faculty</a></li>
                    <li class="nav-item"><a class="nav-link sp-nav-link" href="Contact.aspx">Contact</a></li>
                    <li class="nav-item"><a class="nav-link sp-nav-link" href="FAQ.aspx">FAQ</a></li>
                </ul>

                <div class="d-flex align-items-center gap-3">
                    <a href="Login.aspx" class="btn btn-sp-primary">
                        <i class="bi bi-box-arrow-in-right"></i> Login
                    </a>
                </div>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="sp-landing-hero">
        <div class="container">
            <div class="row align-items-center g-5">

                <div class="col-lg-6">
                    <span class="sp-badge-pill sp-badge-primary mb-3">
                        <i class="bi bi-shield-check"></i> Secure Examination Platform
                    </span>

                    <h1 class="display-4 fw-extrabold mb-3 leading-tight">
                        Secure, Smart
                        <span class="sp-text-gradient">Examination Management</span>
                        for Modern Colleges
                    </h1>

                    <p class="lead text-muted mb-4">
                        SecurePaper unifies faculty, students, evaluators and administrators on one examination management platform for quizzes, theory papers, practicals, evaluations, results and analytics.
                    </p>

                    <div class="d-flex flex-wrap gap-3 mb-4">
                        <a href="Login.aspx" class="btn btn-sp-primary btn-lg">
                            <i class="bi bi-rocket-takeoff-fill"></i> Get Started
                        </a>

                        <a href="#features" class="btn btn-sp-secondary btn-lg">
                            <i class="bi bi-grid"></i> Explore Features
                        </a>
                    </div>

                    <div class="d-flex flex-wrap gap-3">
                        <span class="text-muted small">
                            <i class="bi bi-shield-lock-fill text-primary me-1"></i>
                            Secure Examination
                        </span>
                        <span class="text-muted small">
                            <i class="bi bi-people-fill text-primary me-1"></i>
                            Role-Based Portals
                        </span>
                        <span class="text-muted small">
                            <i class="bi bi-file-earmark-check-fill text-primary me-1"></i>
                            Digital Evaluation
                        </span>
                    </div>
                </div>

                <div class="col-lg-6">
                    <div class="sp-feature-card p-4">
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <div>
                                <h5 class="fw-bold mb-1">SecurePaper Examination Portal</h5>
                                <p class="text-muted small mb-0">Examination Management Workspace</p>
                            </div>
                            <div class="sp-icon-square blue">
                                <i class="bi bi-shield-lock-fill"></i>
                            </div>
                        </div>

                        <div class="row g-3">
                            <div class="col-6">
                                <div class="p-3 rounded-3 bg-body-tertiary text-center">
                                    <i class="bi bi-person-workspace fs-2 text-primary"></i>
                                    <h6 class="fw-bold mt-2 mb-1">Faculty</h6>
                                    <p class="small text-muted mb-0">Paper Management</p>
                                </div>
                            </div>

                            <div class="col-6">
                                <div class="p-3 rounded-3 bg-body-tertiary text-center">
                                    <i class="bi bi-mortarboard fs-2 text-success"></i>
                                    <h6 class="fw-bold mt-2 mb-1">Students</h6>
                                    <p class="small text-muted mb-0">Online Examinations</p>
                                </div>
                            </div>

                            <div class="col-6">
                                <div class="p-3 rounded-3 bg-body-tertiary text-center">
                                    <i class="bi bi-clipboard-check fs-2 text-warning"></i>
                                    <h6 class="fw-bold mt-2 mb-1">Evaluators</h6>
                                    <p class="small text-muted mb-0">Paper Evaluation</p>
                                </div>
                            </div>

                            <div class="col-6">
                                <div class="p-3 rounded-3 bg-body-tertiary text-center">
                                    <i class="bi bi-gear fs-2 text-info"></i>
                                    <h6 class="fw-bold mt-2 mb-1">Admin</h6>
                                    <p class="small text-muted mb-0">System Management</p>
                                </div>
                            </div>
                        </div>

                        <div class="border-top mt-4 pt-3 text-center">
                            <span class="sp-badge-pill sp-badge-primary">
                                <i class="bi bi-shield-check"></i> ASP.NET & SQL Server Ready
                            </span>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </section>

    <!-- Feature Cards Section -->
    <section class="py-5" id="features">
        <div class="container py-4">

            <div class="text-center mb-5">
                <span class="sp-badge-pill sp-badge-primary mb-2">Platform Capabilities</span>
                <h2 class="fw-extrabold display-6 mb-2">Everything your examination cell needs</h2>
                <p class="text-muted fs-6">
                    A complete, role-based toolkit designed to run secure examinations end-to-end.
                </p>
            </div>

            <div class="row g-4">

                <div class="col-md-6 col-lg-4">
                    <div class="sp-feature-card p-4 h-100">
                        <div class="sp-icon-square blue mb-3">
                            <i class="bi bi-ui-checks"></i>
                        </div>
                        <h5 class="fw-bold">Online Quiz Builder</h5>
                        <p class="text-muted mb-0">
                            Create MCQ quizzes with timers, difficulty levels, marks and auto-evaluation with instant results.
                        </p>
                    </div>
                </div>

                <div class="col-md-6 col-lg-4">
                    <div class="sp-feature-card p-4 h-100">
                        <div class="sp-icon-square purple mb-3">
                            <i class="bi bi-file-earmark-pdf"></i>
                        </div>
                        <h5 class="fw-bold">Theory Paper Upload</h5>
                        <p class="text-muted mb-0">
                            Upload question papers as PDF or DOC with instructions, duration, time-locks and mark schemes.
                        </p>
                    </div>
                </div>

                <div class="col-md-6 col-lg-4">
                    <div class="sp-feature-card p-4 h-100">
                        <div class="sp-icon-square emerald mb-3">
                            <i class="bi bi-file-earmark-code"></i>
                        </div>
                        <h5 class="fw-bold">Practical Submissions</h5>
                        <p class="text-muted mb-0">
                            Students submit practical files, source code and images with evaluator feedback and verification.
                        </p>
                    </div>
                </div>

                <div class="col-md-6 col-lg-4">
                    <div class="sp-feature-card p-4 h-100">
                        <div class="sp-icon-square cyan mb-3">
                            <i class="bi bi-clipboard-check"></i>
                        </div>
                        <h5 class="fw-bold">Digital Evaluation</h5>
                        <p class="text-muted mb-0">
                            Side-by-side question paper and answer sheet view for transparent grading and total calculation.
                        </p>
                    </div>
                </div>

                <div class="col-md-6 col-lg-4">
                    <div class="sp-feature-card p-4 h-100">
                        <div class="sp-icon-square blue mb-3">
                            <i class="bi bi-bar-chart-line"></i>
                        </div>
                        <h5 class="fw-bold">Analytics & Reports</h5>
                        <p class="text-muted mb-0">
                            Department, batch and semester-wise visual performance reports with export options.
                        </p>
                    </div>
                </div>

                <div class="col-md-6 col-lg-4">
                    <div class="sp-feature-card p-4 h-100">
                        <div class="sp-icon-square purple mb-3">
                            <i class="bi bi-shield-lock"></i>
                        </div>
                        <h5 class="fw-bold">Role-Based Security</h5>
                        <p class="text-muted mb-0">
                            Separate secure portals for faculty, students, evaluators and administrators.
                        </p>
                    </div>
                </div>

            </div>
        </div>
    </section>

    <!-- Departments Section -->
    <section class="py-5 bg-body-tertiary" id="departments">
        <div class="container py-4">

            <div class="text-center mb-5">
                <span class="sp-badge-pill sp-badge-secondary mb-2">Academic Catalog</span>
                <h2 class="fw-extrabold display-6 mb-2">Our Departments</h2>
                <p class="text-muted fs-6">
                    Departments with dedicated subject catalogues and examination workflows.
                </p>
            </div>

            <asp:DataList ID="dlDepartments" runat="server" RepeatColumns="3" RepeatDirection="Horizontal" CellPadding="0" CssClass="w-100" ItemStyle-Width="33.33%" ItemStyle-VerticalAlign="Top">
                <ItemTemplate>
                    <div class="p-2 h-100">
                        <div class="sp-department-card h-100">
                            <div class="sp-dept-icon">
                                <i class="bi bi-building"></i>
                            </div>
                            <span class="sp-badge-pill sp-badge-secondary mb-2">
                                <%# Eval("DepartmentCode") %>
                            </span>
                            <h5 class="fw-extrabold mb-1 text-dark">
                                <%# Eval("DepartmentName") %>
                            </h5>
                            <p class="text-muted small mb-3">
                                HOD: <%# Eval("HeadOfDepartment") %>
                            </p>
                            <span class="sp-badge-pill sp-badge-primary mt-auto">
                                <%# Eval("SubjectCount") %> Subjects
                            </span>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:DataList>

        </div>
    </section>

    <!-- Faculty Section -->
    <section class="py-5" id="faculty">
        <div class="container py-4">

            <div class="text-center mb-5">
                <span class="sp-badge-pill sp-badge-purple mb-2">Academic Leadership</span>
                <h2 class="fw-extrabold display-6 mb-2">Distinguished Faculty</h2>
                <p class="text-muted fs-6">
                    Faculty members managing examinations across departments.
                </p>
            </div>

            <asp:DataList ID="dlFaculty" runat="server" RepeatColumns="3" RepeatDirection="Horizontal" CellPadding="0" CssClass="w-100" ItemStyle-Width="33.33%" ItemStyle-VerticalAlign="Top">
                <ItemTemplate>
                    <div class="p-2 h-100">
                        <div class="sp-faculty-card h-100">
                            <div class="sp-faculty-banner"></div>

                            <div class="sp-faculty-avatar d-flex align-items-center justify-content-center bg-primary text-white fs-2">
                                <i class="bi bi-person-fill"></i>
                            </div>

                            <div class="text-center p-3">
                                <h5 class="fw-bold mb-1">
                                    <%# Eval("FacultyName") %>
                                </h5>
                                <p class="text-muted small mb-2">
                                    <%# Eval("Designation") %>
                                </p>
                                <p class="text-primary small mb-3">
                                    <i class="bi bi-envelope me-1"></i><%# Eval("Email") %>
                                </p>
                                <div class="border-top pt-3 text-muted small">
                                    <i class="bi bi-building me-1"></i><%# Eval("DepartmentName") %>
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:DataList>

        </div>
    </section>

    <!-- CTA Banner Section -->
    <div class="container my-5">
        <div class="sp-cta-banner">
            <h2 class="display-6 fw-extrabold mb-3">
                Ready to modernize your examination system?
            </h2>
            <p class="lead opacity-90 mb-4">
                Choose your portal and experience SecurePaper's examination management platform.
            </p>
            <a href="Login.aspx" class="btn btn-sp-white btn-lg">
                <i class="bi bi-box-arrow-in-right"></i> Select Your Portal
            </a>
        </div>
    </div>

    <!-- Footer -->
    <footer class="sp-footer">
        <div class="container">

            <div class="row g-4 mb-5">

                <div class="col-lg-4">
                    <div class="d-flex align-items-center gap-2 mb-3">
                        <div class="sp-brand-icon"><i class="bi bi-shield-lock-fill"></i></div>
                        <span class="fs-4 fw-extrabold text-white">SecurePaper</span>
                    </div>

                    <p class="small text-muted mb-4">
                        College Examination Management System built with ASP.NET Web Forms (C#) and SQL Server database integration.
                    </p>

                    <div class="d-flex align-items-center gap-2">
                        <a href="#" class="sp-social-btn"><i class="bi bi-linkedin"></i></a>
                        <a href="#" class="sp-social-btn"><i class="bi bi-twitter-x"></i></a>
                        <a href="#" class="sp-social-btn"><i class="bi bi-github"></i></a>
                        <a href="#" class="sp-social-btn"><i class="bi bi-youtube"></i></a>
                    </div>
                </div>

                <div class="col-6 col-lg-2">
                    <h6>Platform</h6>
                    <ul class="list-unstyled mb-0 d-flex flex-column gap-2">
                        <li><a href="Index.aspx">Home Overview</a></li>
                        <li><a href="About.aspx">About System</a></li>
                        <li><a href="#features">Features</a></li>
                        <li><a href="#departments">Departments</a></li>
                        <li><a href="#faculty">Faculty Directory</a></li>
                        <li><a href="FAQ.aspx">System FAQ</a></li>
                    </ul>
                </div>

                <div class="col-6 col-lg-2">
                    <h6>Portals</h6>
                    <ul class="list-unstyled mb-0 d-flex flex-column gap-2">
                        <li><a href="Login.aspx">Faculty Portal</a></li>
                        <li><a href="Login.aspx">Student Portal</a></li>
                        <li><a href="Login.aspx">Evaluator Portal</a></li>
                        <li><a href="Login.aspx">Admin Portal</a></li>
                    </ul>
                </div>

                <div class="col-lg-4">
                    <h6>Examination Helpdesk</h6>
                    <p class="small text-muted mb-2">
                        <i class="bi bi-geo-alt-fill text-primary me-2"></i>
                        Controller of Examinations, Main Campus Block A
                    </p>
                    <p class="small text-muted mb-2">
                        <i class="bi bi-envelope-fill text-primary me-2"></i>
                        exams@university.edu.in
                    </p>
                    <p class="small text-muted mb-0">
                        <i class="bi bi-telephone-fill text-primary me-2"></i>
                        +1 (800) 555-EXAM / +91 (80) 2345-6789
                    </p>
                </div>

            </div>

            <div class="border-top border-secondary border-opacity-25 pt-4 text-center small text-muted">
                &copy; 2026 SecurePaper Examination System. All rights reserved.
            </div>

        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</form>
</body>
</html>