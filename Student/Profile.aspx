<%@ Page Title="Student Profile" Language="C#" MasterPageFile="~/Student/Student.master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="Secure_Paper_Evalution_System.Student.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Student Profile - SecurePaper</title>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="sp-page-header">
        <div>
            <h1 class="sp-page-title">Student Profile</h1>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="Dashboard.aspx">Dashboard</a>
                    </li>
                    <li class="breadcrumb-item active">Profile</li>
                </ol>
            </nav>
        </div>
    </div>

    <div class="sp-content">

        <div class="row g-4">

            <div class="col-md-4">
                <div class="card p-4 text-center">

                    <div class="sp-brand-icon mx-auto mb-3">
                        <i class="bi bi-person-fill"></i>
                    </div>

                    <h4 class="fw-bold mb-1">
                        <asp:Label ID="lblStudentName" runat="server"></asp:Label>
                    </h4>

                    <p class="text-primary fw-semibold small mb-2">
                        <asp:Label ID="lblEnrollmentNumber" runat="server"></asp:Label>
                    </p>

                    <span class="badge-sp primary mx-auto">
                        <asp:Label ID="lblStudentSemester" runat="server"></asp:Label>
                    </span>

                </div>
            </div>

            <div class="col-md-8">
                <div class="card p-4">

                    <h5 class="fw-bold mb-3">
                        <i class="bi bi-person-lines-fill text-primary me-2"></i>
                        Student Details
                    </h5>

                    <div class="row g-3">

                        <div class="col-md-6">
                            <label class="form-label fw-semibold">
                                Enrollment Number
                            </label>

                            <asp:TextBox ID="txtEnrollmentNumber" runat="server"
                                CssClass="form-control"
                                ReadOnly="true">
                            </asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-semibold">
                                Department
                            </label>

                            <asp:TextBox ID="txtDepartment" runat="server"
                                CssClass="form-control"
                                ReadOnly="true">
                            </asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-semibold">
                                Email Address
                            </label>

                            <asp:TextBox ID="txtEmail" runat="server"
                                CssClass="form-control"
                                TextMode="Email">
                            </asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-semibold">
                                Semester
                            </label>

                            <asp:TextBox ID="txtSemester" runat="server"
                                CssClass="form-control"
                                ReadOnly="true">
                            </asp:TextBox>
                        </div>

                        <div class="col-12 mt-3">
                            <asp:Button ID="btnUpdateProfile" runat="server"
                                Text="Update Profile"
                                CssClass="btn btn-sp-primary"
                                OnClick="btnUpdateProfile_Click" />
                        </div>

                    </div>

                </div>
            </div>

        </div>

    </div>

</asp:Content>