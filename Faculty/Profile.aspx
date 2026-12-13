<%@ Page Title="" Language="C#" MasterPageFile="~/Faculty/Faculty.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="Secure_Paper_Evalution_System.Faculty.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Faculty Profile
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Faculty Profile
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb mb-0">
            <li class="breadcrumb-item">
                <asp:HyperLink ID="lnkDashboard" runat="server"
                    NavigateUrl="~/Faculty/Dashboard.aspx">
                    Dashboard
                </asp:HyperLink>
            </li>
            <li class="breadcrumb-item active">Profile</li>
        </ol>
    </nav>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="row g-4">

        <!-- Faculty Profile Card -->
        <div class="col-md-4">

            <div class="card p-4 text-center">

                <div class="mb-3">
                    <i class="bi bi-person-circle text-secondary"
                        style="font-size: 100px;"></i>
                </div>

                <h4 class="fw-bold mb-1">
                    <asp:Label ID="lblFacultyName" runat="server"></asp:Label>
                </h4>

                <p class="text-primary fw-semibold small mb-2">
                    <asp:Label ID="lblDesignation" runat="server"></asp:Label>
                </p>

                <span class="badge-sp primary mx-auto">
                    <asp:Label ID="lblProfileDepartment" runat="server"></asp:Label>
                </span>

            </div>

        </div>

        <!-- Professional Details -->
        <div class="col-md-8">

            <div class="card p-4">

                <h5 class="fw-bold mb-3">
                    <i class="bi bi-person-lines-fill text-primary me-2"></i>
                    Professional Details
                </h5>

                <div class="row g-3">

                    <!-- Employee ID -->
                    <div class="col-md-6">

                        <label class="form-label fw-semibold">
                            Employee ID
                        </label>

                        <asp:TextBox ID="txtEmployeeID" runat="server"
                            CssClass="form-control"
                            ReadOnly="true">
                        </asp:TextBox>

                    </div>

                    <!-- Department -->
                    <div class="col-md-6">

                        <label class="form-label fw-semibold">
                            Department
                        </label>

                        <asp:TextBox ID="txtDepartment" runat="server"
                            CssClass="form-control"
                            ReadOnly="true">
                        </asp:TextBox>

                    </div>

                    <!-- Email Address -->
                    <div class="col-md-6">

                        <label class="form-label fw-semibold">
                            Email Address
                        </label>

                        <asp:TextBox ID="txtEmail" runat="server"
                            TextMode="Email"
                            CssClass="form-control">
                        </asp:TextBox>

                    </div>

                    <!-- Phone Number -->
                    <div class="col-md-6">

                        <label class="form-label fw-semibold">
                            Phone Number
                        </label>

                        <asp:TextBox ID="txtPhoneNumber" runat="server"
                            TextMode="Phone"
                            CssClass="form-control">
                        </asp:TextBox>

                    </div>

                    <!-- Update Profile -->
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

</asp:Content>
