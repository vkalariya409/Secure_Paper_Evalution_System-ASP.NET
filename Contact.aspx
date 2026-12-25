<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="Secure_Paper_Evalution_System.Contact" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Contact Us - SecurePaper</title>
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
                    <li class="nav-item"><a class="nav-link sp-nav-link active" href="Contact.aspx">Contact</a></li>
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
                <li class="breadcrumb-item active">Contact Us</li>
            </ol>
        </nav>

        <div class="row g-5">
            <div class="col-lg-5">
                <span class="sp-badge-pill sp-badge-primary mb-2">Examination Cell Support</span>
                <h1 class="fw-extrabold display-6 mb-3">Get in Touch</h1>
                <p class="text-muted mb-4">Have questions regarding exam schedules, portal access, or result verification? Contact the University Controller of Examinations office.</p>

                <div class="sp-feature-card p-4 mb-4">
                    <div class="d-flex align-items-center gap-3 mb-3">
                        <div class="sp-icon-square blue mb-0"><i class="bi bi-geo-alt-fill"></i></div>
                        <div>
                            <strong class="d-block text-dark">Examination Controller Office</strong>
                            <span class="text-muted small">Block A, Main University Campus</span>
                        </div>
                    </div>

                    <div class="d-flex align-items-center gap-3 mb-3">
                        <div class="sp-icon-square emerald mb-0"><i class="bi bi-telephone-fill"></i></div>
                        <div>
                            <strong class="d-block text-dark">Helpdesk Helpline</strong>
                            <span class="text-muted small">+1 (800) 555-EXAM / +91 (80) 2345-6789</span>
                        </div>
                    </div>

                    <div class="d-flex align-items-center gap-3">
                        <div class="sp-icon-square purple mb-0"><i class="bi bi-envelope-fill"></i></div>
                        <div>
                            <strong class="d-block text-dark">Official Email</strong>
                            <span class="text-muted small">exams@securepaper.edu</span>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-lg-7">
                <div class="sp-feature-card p-4">
                    <h3 class="fw-bold mb-4">Send an Institutional Inquiry</h3>

                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Your Full Name</label>
                            <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control rounded-3 py-2" placeholder="Enter your full name"></asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Email Address</label>
                            <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control rounded-3 py-2" placeholder="Enter email address"></asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Role Category</label>
                            <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-select rounded-3 py-2">
                                <asp:ListItem Text="Student" Value="Student"></asp:ListItem>
                                <asp:ListItem Text="Faculty" Value="Faculty"></asp:ListItem>
                                <asp:ListItem Text="Evaluator" Value="Evaluator"></asp:ListItem>
                                <asp:ListItem Text="Administrator" Value="Administrator"></asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Query Subject</label>
                            <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control rounded-3 py-2" placeholder="Enter query subject"></asp:TextBox>
                        </div>

                        <div class="col-12">
                            <label class="form-label fw-semibold">Detailed Message</label>
                            <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control rounded-3" placeholder="Describe your question or technical issue"></asp:TextBox>
                        </div>

                        <div class="col-12 mt-4">
                            <asp:Button ID="btnSendMessage" runat="server" Text="Send Message" CssClass="btn btn-sp-primary w-100 py-3" />
                        </div>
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