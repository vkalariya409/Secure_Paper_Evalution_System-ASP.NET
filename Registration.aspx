<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="Secure_Paper_Evalution_System.Registration" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Registration | SecurePaper</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet" />
    <link href="assets/css/style.css" rel="stylesheet" />

    <style>
        body {
            background: #f3f6fd;
            font-family: Arial, sans-serif;
        }

        .registration-container {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px 15px;
        }

        .registration-card {
            width: 100%;
            max-width: 480px;
            background: #ffffff;
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 5px 25px rgba(0, 0, 0, 0.08);
        }

        .registration-title {
            text-align: center;
            margin-bottom: 8px;
            color: #243047;
            font-weight: 700;
        }

        .registration-subtitle {
            text-align: center;
            color: #777;
            margin-bottom: 25px;
        }

        .form-label {
            font-weight: 600;
            color: #344054;
        }

        .form-control,
        .form-select {
            min-height: 45px;
            border-radius: 8px;
        }

        .register-btn {
            width: 100%;
            min-height: 46px;
            background: #4f46e5;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            margin-top: 10px;
        }

        .register-btn:hover {
            background: #4338ca;
            color: #ffffff;
        }

        .login-link {
            text-align: center;
            margin-top: 20px;
            color: #666;
        }

        .login-link a {
            color: #4f46e5;
            text-decoration: none;
            font-weight: 600;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="registration-container">
            <div class="registration-card">

                <h2 class="registration-title">Create Account</h2>
                <p class="registration-subtitle">
                    Register to access SecurePaper
                </p>

                <!-- 1. Select Role -->
                <div class="mb-3">
                    <asp:Label ID="lblRole" runat="server"
                        Text="Select Role"
                        CssClass="form-label"></asp:Label>

                    <asp:DropDownList ID="ddlRole" runat="server"
                        CssClass="form-select"
                        AutoPostBack="true"
                        OnSelectedIndexChanged="ddlRole_SelectedIndexChanged">
                        <asp:ListItem Text="Select Role" Value="" />
                        <asp:ListItem Text="Student" Value="Student" />
                        <asp:ListItem Text="Faculty" Value="Faculty" />
                        <asp:ListItem Text="Evaluator" Value="Evaluator" />
                    </asp:DropDownList>
                </div>

                <!-- Student Specific Fields (Visible only when Role = Student) -->
                <asp:Panel ID="pnlStudentFields" runat="server" Visible="false">

                    <!-- Enrollment No -->
                    <div class="mb-3">
                        <asp:Label ID="lblEnrollment" runat="server"
                            Text="Enrollment No."
                            CssClass="form-label"></asp:Label>

                        <asp:TextBox ID="txtEnrollment" runat="server"
                            CssClass="form-control"
                            placeholder="e.g. 24010101001"></asp:TextBox>
                    </div>

                    <!-- Department -->
                    <div class="mb-3">
                        <asp:Label ID="lblDepartment" runat="server"
                            Text="Department"
                            CssClass="form-label"></asp:Label>

                        <asp:DropDownList ID="ddlDepartment" runat="server"
                            CssClass="form-select">
                        </asp:DropDownList>
                    </div>

                    <!-- Semester -->
                    <div class="mb-3">
                        <asp:Label ID="lblSemester" runat="server"
                            Text="Semester"
                            CssClass="form-label"></asp:Label>

                        <asp:DropDownList ID="ddlSemester" runat="server"
                            CssClass="form-select">
                            <asp:ListItem Text="Select Semester" Value="" />
                            <asp:ListItem Text="Sem 1" Value="Sem 1" />
                            <asp:ListItem Text="Sem 2" Value="Sem 2" />
                            <asp:ListItem Text="Sem 3" Value="Sem 3" />
                            <asp:ListItem Text="Sem 4" Value="Sem 4" />
                            <asp:ListItem Text="Sem 5" Value="Sem 5" />
                            <asp:ListItem Text="Sem 6" Value="Sem 6" />
                        </asp:DropDownList>
                    </div>

                </asp:Panel>

                <!-- 2. Full Name -->
                <div class="mb-3">
                    <asp:Label ID="lblFullName" runat="server"
                        Text="Full Name"
                        CssClass="form-label"></asp:Label>

                    <asp:TextBox ID="txtFullName" runat="server"
                        CssClass="form-control"
                        placeholder="Enter your full name"></asp:TextBox>
                </div>

                <!-- 3. Email Address -->
                <div class="mb-3">
                    <asp:Label ID="lblEmail" runat="server"
                        Text="Email Address"
                        CssClass="form-label"></asp:Label>

                    <asp:TextBox ID="txtEmail" runat="server"
                        CssClass="form-control"
                        TextMode="Email"
                        placeholder="Enter your email address"></asp:TextBox>
                </div>

                <!-- 4. Password -->
                <div class="mb-3">
                    <asp:Label ID="lblPassword" runat="server"
                        Text="Password"
                        CssClass="form-label"></asp:Label>

                    <asp:TextBox ID="txtPassword" runat="server"
                        CssClass="form-control"
                        TextMode="Password"
                        placeholder="Enter your password"></asp:TextBox>
                </div>

                <!-- 5. Confirm Password -->
                <div class="mb-3">
                    <asp:Label ID="lblConfirmPassword" runat="server"
                        Text="Confirm Password"
                        CssClass="form-label"></asp:Label>

                    <asp:TextBox ID="txtConfirmPassword" runat="server"
                        CssClass="form-control"
                        TextMode="Password"
                        placeholder="Confirm your password"></asp:TextBox>
                </div>

                <!-- Register Button -->
                <asp:Button ID="btnRegister" runat="server"
                    Text="Create Account"
                    CssClass="register-btn"
                    OnClick="btnRegister_Click" />

                <div class="login-link">
                    Already have an account?
                    <a href="Login.aspx">Login</a>
                </div>

            </div>
        </div>

    </form>
</body>
</html>