<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Secure_Paper_Evalution_System.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login - SecurePaper Examination Management System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet" />
    <link rel="stylesheet" href="assets/css/style.css" />
</head>
<body>
<form id="form1" runat="server">

    <div class="sp-auth-container">
        <div class="sp-auth-card">
            <div class="sp-auth-header">
                <a href="Index.aspx" class="d-inline-flex align-items-center gap-2 mb-3 text-decoration-none">
                    <div class="sp-brand-icon"><i class="bi bi-shield-lock-fill"></i></div>
                    <span class="fs-4 fw-extrabold text-dark">SecurePaper</span>
                </a>

                <h2 class="fw-bold mb-1">Welcome Back</h2>
                <p class="text-muted small mb-0">Sign in to access your SecurePaper Examination Portal</p>
            </div>

            <asp:Label ID="lblLoginMessage" runat="server" CssClass="alert alert-danger d-none py-2 small" role="alert"></asp:Label>

            <div class="mb-3">
                <label class="form-label fw-semibold small">Select Role</label>
                <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-select">
                    <asp:ListItem Text="-- Choose Your Role --" Value=""></asp:ListItem>
                    <asp:ListItem Text="Admin" Value="admin"></asp:ListItem>
                    <asp:ListItem Text="Faculty" Value="faculty"></asp:ListItem>
                    <asp:ListItem Text="Student" Value="student"></asp:ListItem>
                    <asp:ListItem Text="Evaluator" Value="evaluator"></asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold small">Email / Enrollment Number / User ID</label>
                <div class="input-group">
                    <span class="input-group-text bg-light"><i class="bi bi-person-badge text-primary"></i></span>
                    <asp:TextBox ID="txtIdentifier" runat="server" CssClass="form-control" placeholder="Enter email, enrollment number, or user ID"></asp:TextBox>
                </div>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold small">Password</label>
                <div class="input-group">
                    <span class="input-group-text bg-light"><i class="bi bi-lock text-primary"></i></span>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter your password"></asp:TextBox>
                </div>
            </div>

            <div class="d-grid mt-4">
<asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn btn-sp-primary py-2" OnClick="btnLogin_Click" />            </div>

            <div class="mt-4 pt-3 border-top text-center">
                <p class="small text-muted mb-2">
                    Don't have an account?
                    <a href="Registration.aspx" class="fw-bold">Register Here</a>
                </p>
                <p class="small text-muted mb-0">
                    <a href="Index.aspx">Back to Home</a>
                </p>
            </div>
        </div>
    </div>

</form>
</body>
</html>