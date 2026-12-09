<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FAQ.aspx.cs" Inherits="Secure_Paper_Evalution_System.FAQ" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Frequently Asked Questions - SecurePaper</title>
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
                    <li class="nav-item"><a class="nav-link sp-nav-link" href="About.aspx">About</a></li>
                    <li class="nav-item"><a class="nav-link sp-nav-link" href="Index.aspx#features">Features</a></li>
                    <li class="nav-item"><a class="nav-link sp-nav-link" href="Index.aspx#departments">Departments</a></li>
                    <li class="nav-item"><a class="nav-link sp-nav-link" href="Index.aspx#faculty">Faculty</a></li>
                    <li class="nav-item"><a class="nav-link sp-nav-link" href="Contact.aspx">Contact</a></li>
                    <li class="nav-item"><a class="nav-link sp-nav-link active" href="FAQ.aspx">FAQ</a></li>
                </ul>
                <a href="Login.aspx" class="btn btn-sp-primary"><i class="bi bi-box-arrow-in-right"></i> Login</a>
            </div>
        </div>
    </nav>

    <div class="container py-5 flex-grow-1">
        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="Index.aspx"><i class="bi bi-house me-1"></i> Home</a></li>
                <li class="breadcrumb-item active">FAQ</li>
            </ol>
        </nav>

        <div class="text-center mb-5">
            <span class="sp-badge-pill sp-badge-primary mb-2">Help Center</span>
            <h1 class="fw-extrabold display-5 mb-2">Frequently Asked Questions</h1>
            <p class="text-muted fs-6">Find quick answers to key questions about SecurePaper Examination Management System.</p>
        </div>

        <div class="accordion shadow-sm rounded-4 overflow-hidden" id="faqAccordion">

            <div class="accordion-item border-0 border-bottom">
                <h2 class="accordion-header">
                    <button class="accordion-button fw-bold py-3" type="button" data-bs-toggle="collapse" data-bs-target="#faq1">
                        <i class="bi bi-patch-question text-primary me-2 fs-5"></i>
                        How do students attempt live online quizzes?
                    </button>
                </h2>
                <div id="faq1" class="accordion-collapse collapse show" data-bs-parent="#faqAccordion">
                    <div class="accordion-body text-muted">
                        Students log into the Student Portal, select their active registered course, and start the timed test engine. The question palette updates as answers are submitted, with automatic submission when the timer expires.
                    </div>
                </div>
            </div>

            <div class="accordion-item border-0 border-bottom">
                <h2 class="accordion-header">
                    <button class="accordion-button collapsed fw-bold py-3" type="button" data-bs-toggle="collapse" data-bs-target="#faq2">
                        <i class="bi bi-diagram-3 text-info me-2 fs-5"></i>
                        How does Department-based subject filtering work for Faculty?
                    </button>
                </h2>
                <div id="faq2" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                    <div class="accordion-body text-muted">
                        Selecting a department updates the subject catalogue and course information, including subject code, credits, and paper upload options.
                    </div>
                </div>
            </div>

            <div class="accordion-item border-0 border-bottom">
                <h2 class="accordion-header">
                    <button class="accordion-button collapsed fw-bold py-3" type="button" data-bs-toggle="collapse" data-bs-target="#faq3">
                        <i class="bi bi-pencil-square text-warning me-2 fs-5"></i>
                        What is the Split-Screen Paper Evaluation feature?
                    </button>
                </h2>
                <div id="faq3" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                    <div class="accordion-body text-muted">
                        Evaluators view the question key on one side of the screen and the student's answer sheet on the other side, with total marks and percentage calculated as marks are entered.
                    </div>
                </div>
            </div>

            <div class="accordion-item border-0">
                <h2 class="accordion-header">
                    <button class="accordion-button collapsed fw-bold py-3" type="button" data-bs-toggle="collapse" data-bs-target="#faq4">
                        <i class="bi bi-shield-check text-success me-2 fs-5"></i>
                        Is this codebase prepared for ASP.NET Web Forms (C#) and SQL Server?
                    </button>
                </h2>
                <div id="faq4" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                    <div class="accordion-body text-muted">
                        Yes. The pages are structured for ASP.NET Web Forms server controls, C# Code-Behind files, and SQL Server integration.
                    </div>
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