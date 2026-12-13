<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="Secure_Paper_Evalution_System.Admin.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Profile - SecurePaper Admin
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    My Profile
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <li class="breadcrumb-item">
        <a href="Dashboard.aspx">Dashboard</a>
    </li>
    <li class="breadcrumb-item active" aria-current="page">Profile</li>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Profile Information -->
    <div class="row g-4">

        <div class="col-lg-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center p-4">

                    <div class="mb-3">
                        <div class="rounded-circle bg-light d-inline-flex align-items-center justify-content-center"
                             style="width: 110px; height: 110px;">
                            <i class="bi bi-person-circle text-secondary" style="font-size: 5rem;"></i>
                        </div>
                    </div>

                    <h5 class="fw-semibold mb-1">
                        <asp:Label ID="lblProfileName" runat="server"></asp:Label>
                    </h5>

                    <p class="text-muted mb-2">
                        <asp:Label ID="lblProfileRole" runat="server"></asp:Label>
                    </p>

                    <span class="badge bg-success-subtle text-success">Administrator</span>

                    <hr />

                    <div class="text-start">
                        <p class="mb-2">
                            <i class="bi bi-envelope me-2 text-muted"></i>
                            <asp:Label ID="lblProfileEmail" runat="server"></asp:Label>
                        </p>

                        <p class="mb-0">
                            <i class="bi bi-telephone me-2 text-muted"></i>
                            <asp:Label ID="lblProfilePhone" runat="server"></asp:Label>
                        </p>
                    </div>

                </div>
            </div>
        </div>

        <div class="col-lg-8">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white py-3">
                    <h5 class="mb-0 fw-semibold">
                        <i class="bi bi-person-lines-fill me-2"></i>
                        Personal Information
                    </h5>
                </div>

                <div class="card-body p-4">

                    <div class="row g-3">

                        <div class="col-md-6">
                            <label class="form-label">Full Name</label>
                            <asp:TextBox ID="txtFullName" runat="server"
                                CssClass="form-control" placeholder="Enter full name"></asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Email Address</label>
                            <asp:TextBox ID="txtEmail" runat="server"
                                CssClass="form-control" TextMode="Email"
                                placeholder="Enter email address"></asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Phone Number</label>
                            <asp:TextBox ID="txtPhone" runat="server"
                                CssClass="form-control" TextMode="Phone"
                                placeholder="Enter phone number"></asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Role</label>
                            <asp:TextBox ID="txtRole" runat="server"
                                CssClass="form-control" ReadOnly="true"
                                Text="Administrator"></asp:TextBox>
                        </div>

                    </div>

                    <hr class="my-4" />

                    <div class="d-flex justify-content-end gap-2">
                        <asp:Button ID="btnCancelProfile" runat="server"
                            Text="Cancel" CssClass="btn btn-light"
                            CausesValidation="false"
                            OnClick="btnCancelProfile_Click" />

                        <asp:Button ID="btnUpdateProfile" runat="server"
                            Text="Save Changes" CssClass="btn btn-primary"
                            OnClick="btnUpdateProfile_Click" />
                    </div>

                </div>
            </div>

            <!-- Change Password -->
            <div class="card border-0 shadow-sm mt-4">
                <div class="card-header bg-white py-3">
                    <h5 class="mb-0 fw-semibold">
                        <i class="bi bi-shield-lock me-2"></i>
                        Change Password
                    </h5>
                </div>

                <div class="card-body p-4">

                    <div class="row g-3">

                        <div class="col-12">
                            <label class="form-label">Current Password</label>
                            <asp:TextBox ID="txtCurrentPassword" runat="server"
                                CssClass="form-control" TextMode="Password"
                                placeholder="Enter current password"></asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">New Password</label>
                            <asp:TextBox ID="txtNewPassword" runat="server"
                                CssClass="form-control" TextMode="Password"
                                placeholder="Enter new password"></asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Confirm New Password</label>
                            <asp:TextBox ID="txtConfirmPassword" runat="server"
                                CssClass="form-control" TextMode="Password"
                                placeholder="Confirm new password"></asp:TextBox>
                        </div>

                    </div>

                    <div class="d-flex justify-content-end mt-4">
                        <asp:Button ID="btnChangePassword" runat="server"
                            Text="Change Password" CssClass="btn btn-primary"
                            OnClick="btnChangePassword_Click" />
                    </div>

                </div>
            </div>

        </div>

    </div>

</asp:Content>