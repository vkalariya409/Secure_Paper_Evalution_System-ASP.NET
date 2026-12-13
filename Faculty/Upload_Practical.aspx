<%@ Page Title="" Language="C#" MasterPageFile="~/Faculty/Faculty.Master" AutoEventWireup="true" CodeBehind="Upload_Practical.aspx.cs" Inherits="Secure_Paper_Evalution_System.Faculty.Upload_Practical" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Upload Practical
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Upload Practical
    <span class="text-muted small ms-2">/ Lab Problem Set</span>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <li class="breadcrumb-item">
        <asp:HyperLink ID="lnkDashboard" runat="server" NavigateUrl="~/Faculty/Dashboard.aspx">
            Dashboard
        </asp:HyperLink>
    </li>
    <li class="breadcrumb-item active">Upload Practical</li>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
    <span class="badge bg-success-subtle text-success border border-success px-3 py-2">
        <i class="bi bi-shield-lock-fill me-1"></i> AES-256 PDF File Encryption Active
    </span>
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="card">
        <div class="card-header">
            <i class="bi bi-code-square text-primary me-2"></i>
            Practical Exam Submission &amp; Auto-Decrypt Schedule
        </div>

        <div class="card-body">

            <div class="row g-3">

                <div class="col-md-6">
                    <label class="form-label fw-semibold">Practical Exam Name</label>
                    <asp:TextBox ID="txtPracticalName" runat="server"
                        CssClass="form-control"
                        placeholder="e.g. Java Lab Practical Exam">
                    </asp:TextBox>
                </div>

                <div class="col-md-6">
                    <label class="form-label fw-semibold">Subject</label>
                    <asp:DropDownList ID="ddlSubject" runat="server"
                        CssClass="form-select">
                    </asp:DropDownList>
                </div>

                <!-- Auto-Decrypt Schedule (Quiz ni jem j) -->
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Exam Date (Unlock Date)</label>
                    <asp:TextBox ID="txtExamDate" runat="server"
                        TextMode="Date"
                        CssClass="form-control">
                    </asp:TextBox>
                </div>

                <div class="col-md-4">
                    <label class="form-label fw-semibold">Start Time (Auto Decrypt)</label>
                    <asp:TextBox ID="txtStartTime" runat="server"
                        TextMode="Time"
                        CssClass="form-control">
                    </asp:TextBox>
                </div>

                <div class="col-md-4">
                    <label class="form-label fw-semibold">End Time (Auto Lock)</label>
                    <asp:TextBox ID="txtEndTime" runat="server"
                        TextMode="Time"
                        CssClass="form-control">
                    </asp:TextBox>
                </div>

                <div class="col-12">
                    <label class="form-label fw-semibold">Practical Details</label>
                    <asp:TextBox ID="txtPracticalDetails" runat="server"
                        CssClass="form-control"
                        TextMode="MultiLine"
                        Rows="3"
                        placeholder="Describe lab tasks, constraints, and evaluation criteria...">
                    </asp:TextBox>
                </div>

                <div class="col-12">
                    <label class="form-label fw-semibold">File Upload (PDF Only)</label>
                    <asp:FileUpload ID="filePractical" runat="server"
                        CssClass="form-control"
                        accept=".pdf" />
                </div>

            </div>

            <!-- Live Encryption Status Box -->
            <div class="mt-4 p-3 rounded-3 border bg-light">

                <div class="d-flex justify-content-between align-items-center mb-2">
                    <strong class="small">Encryption Status</strong>

                    <asp:Label ID="lblEncryptionStatus" runat="server"
                        CssClass="badge-sp warning"
                        Text="Ready to Encrypt on Submit">
                    </asp:Label>
                </div>

                <div class="small text-muted">

                    <div class="mb-2">
                        Selected Original File:
                        <strong>
                            <asp:Label ID="lblOriginalFileName" runat="server" Text="-"></asp:Label>
                        </strong>
                    </div>

                    <div class="mb-2">
                        Encrypted Output File:
                        <code>
                            <asp:Label ID="lblEncryptedFileName" runat="server" Text="-"></asp:Label>
                        </code>
                    </div>

                    <div>
                        Approval:
                        <span class="badge-sp warning">Pending Admin Approval</span>
                    </div>

                </div>

            </div>

            <div class="mt-4 d-flex justify-content-end">

                <asp:Button ID="btnSubmitPractical" runat="server"
                    Text="Encrypt & Submit for Admin Approval"
                    CssClass="btn btn-sp-primary px-4"
                    OnClick="btnSubmitPractical_Click" />

            </div>

        </div>
    </div>

</asp:Content>