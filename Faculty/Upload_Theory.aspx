<%@ Page Title="" Language="C#" MasterPageFile="~/Faculty/Faculty.Master" AutoEventWireup="true" CodeBehind="Upload_Theory.aspx.cs" Inherits="Secure_Paper_Evalution_System.Faculty.Upload_Theory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Upload Theory Paper
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Upload Theory Paper
    <span class="text-muted small ms-2">/ AES-GCM Encryption Demo</span>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <li class="breadcrumb-item">
        <asp:HyperLink ID="lnkDashboard" runat="server" NavigateUrl="~/Faculty/Dashboard.aspx">
            Dashboard
        </asp:HyperLink>
    </li>
    <li class="breadcrumb-item active">Upload Theory</li>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="row g-4">

        <!-- Theory Paper Details -->
        <div class="col-lg-8">

            <div class="card">

                <div class="card-header">
                    <i class="bi bi-file-earmark-lock text-primary me-2"></i>
                    Theory Paper Details &amp; Encryption
                </div>

                <div class="card-body">

                    <div class="row g-3">

                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Exam Name</label>
                            <asp:TextBox ID="txtExamName" runat="server"
                                CssClass="form-control"
                                placeholder="e.g. ASP.NET End-Sem Theory">
                            </asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Subject</label>
                            <asp:DropDownList ID="ddlSubject" runat="server"
                                CssClass="form-select">
                                <asp:ListItem Value="">-- Select Subject --</asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Exam Date</label>
                            <asp:TextBox ID="txtExamDate" runat="server"
                                CssClass="form-control"
                                TextMode="Date">
                            </asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Duration (Minutes)</label>
                            <asp:TextBox ID="txtDuration" runat="server"
                                CssClass="form-control"
                                TextMode="Number"
                                Text="90">
                            </asp:TextBox>
                        </div>

                        <div class="col-12">
                            <label class="form-label fw-semibold">Question Paper PDF</label>
                            <asp:FileUpload ID="fileTheoryPDF" runat="server"
                                CssClass="form-control" />

                            <div class="form-text">
                                Select a PDF file for the theory question paper.
                            </div>
                        </div>

                    </div>

                    <!-- Encryption Demonstration Status -->
                    <div class="mt-4 p-3 rounded-3 border bg-light">

                        <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">

                            <span class="fw-bold text-dark">
                                <i class="bi bi-shield-lock-fill text-primary me-1"></i>
                                Encryption Demonstration Status
                            </span>

                            <asp:Label ID="lblEncryptionStatus" runat="server"
                                CssClass="badge-sp warning"
                                Text="Waiting for File">
                            </asp:Label>

                        </div>

                        <div class="small text-muted">

                            <div class="mb-2">
                                <strong>Selected File:</strong>
                                <asp:Label ID="lblOriginalFileName" runat="server" Text="-">
                                </asp:Label>
                            </div>

                            <div class="mb-2">
                                <strong>Upload Status:</strong>
                                <asp:Label ID="lblUploadStatus" runat="server" Text="Ready">
                                </asp:Label>
                            </div>

                            <div class="mb-2">
                                <strong>Encrypted Output:</strong>
                                <asp:Label ID="lblEncryptedOutput" runat="server" Text="-">
                                </asp:Label>
                                <span>(Binary .spenc container, not a readable PDF)</span>
                            </div>

                            <div>
                                <strong>Approval Status:</strong>
                                <span class="badge-sp warning">Pending Admin Approval</span>
                            </div>

                        </div>

                        <div class="mt-3">
                            <asp:HyperLink ID="lnkDownloadEncrypted" runat="server"
                                CssClass="btn btn-sm btn-sp-outline"
                                Visible="false">
                                <i class="bi bi-download"></i>
                                Download Encrypted Demo (.spenc)
                            </asp:HyperLink>
                        </div>

                    </div>

                    <!-- Submit Button -->
                    <div class="mt-4 d-flex justify-content-end">

                        <asp:Button ID="btnSubmitTheory" runat="server"
                            Text="Submit for Admin Approval"
                            CssClass="btn btn-sp-primary px-4"
                            Enabled="false" />

                    </div>

                </div>

            </div>

        </div>

        <!-- Security Notice -->
        <div class="col-lg-4">

            <div class="card">

                <div class="card-header">
                    <i class="bi bi-info-circle text-primary me-2"></i>
                    Security Notice
                </div>

                <div class="card-body small text-muted">

                    <p class="mb-2">
                        When you select a PDF, the browser generates an ephemeral
                        256-bit AES-GCM key and random 12-byte IV to produce an
                        encrypted .spenc demo file.
                    </p>

                    <p class="mb-0">
                        <strong>Frontend Limitation:</strong>
                        This is a frontend-only demonstration. No production
                        secret key is stored or hardcoded here. Real key
                        management, storage, and protected delivery require
                        a trusted backend.
                    </p>

                </div>

            </div>

        </div>

    </div>

</asp:Content>