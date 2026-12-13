<%@ Page Title="" Language="C#" MasterPageFile="~/Faculty/Faculty.Master" AutoEventWireup="true" CodeBehind="Upload_Theory.aspx.cs" Inherits="Secure_Paper_Evalution_System.Faculty.Upload_Theory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Upload Theory Paper
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Upload Theory Paper
    <span class="text-muted small ms-2">/ AES-256 Time-Lock Encryption</span>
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
    <span class="badge bg-success-subtle text-success border border-success px-3 py-2">
        <i class="bi bi-shield-lock-fill me-1"></i> AES-256 PDF File Encryption Active
    </span>
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="row g-4">

        <!-- Theory Paper Details -->
        <div class="col-lg-8">

            <div class="card">

                <div class="card-header">
                    <i class="bi bi-file-earmark-lock text-primary me-2"></i>
                    Theory Paper Details &amp; Auto-Decrypt Schedule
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
                            </asp:DropDownList>
                        </div>

                        <div class="col-md-4">
                            <label class="form-label fw-semibold">Exam Date (Unlock Date)</label>
                            <asp:TextBox ID="txtExamDate" runat="server"
                                CssClass="form-control"
                                TextMode="Date">
                            </asp:TextBox>
                        </div>

                        <div class="col-md-4">
                            <label class="form-label fw-semibold">Start Time (Auto Decrypt)</label>
                            <asp:TextBox ID="txtStartTime" runat="server"
                                CssClass="form-control"
                                TextMode="Time">
                            </asp:TextBox>
                        </div>

                        <div class="col-md-4">
                            <label class="form-label fw-semibold">End Time (Auto Lock)</label>
                            <asp:TextBox ID="txtEndTime" runat="server"
                                CssClass="form-control"
                                TextMode="Time">
                            </asp:TextBox>
                        </div>

                        <div class="col-12">
                            <label class="form-label fw-semibold">Question Paper PDF</label>
                            <asp:FileUpload ID="fileTheoryPDF" runat="server"
                                CssClass="form-control"
                                accept=".pdf" />

                            <div class="form-text">
                                Select a PDF file for the theory question paper.
                            </div>
                        </div>

                    </div>

                    <!-- Encryption Status Box -->
                    <div class="mt-4 p-3 rounded-3 border bg-light">

                        <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">

                            <span class="fw-bold text-dark">
                                <i class="bi bi-shield-lock-fill text-primary me-1"></i>
                                Encryption Status
                            </span>

                            <asp:Label ID="lblEncryptionStatus" runat="server"
                                CssClass="badge-sp warning"
                                Text="Ready to Encrypt on Submit">
                            </asp:Label>

                        </div>

                        <div class="small text-muted">

                            <div class="mb-2">
                                <strong>Selected Original File:</strong>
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
                                <code>
                                    <asp:Label ID="lblEncryptedOutput" runat="server" Text="-"></asp:Label>
                                </code>
                                <span>(Binary .enc container, unreadable without exam-time key)</span>
                            </div>

                            <div>
                                <strong>Approval Status:</strong>
                                <span class="badge-sp warning">Pending Admin Approval</span>
                            </div>

                        </div>

                    </div>

                    <!-- Submit Button -->
                    <div class="mt-4 d-flex justify-content-end">

                        <asp:Button ID="btnSubmitTheory" runat="server"
                            Text="Encrypt & Submit for Admin Approval"
                            CssClass="btn btn-sp-primary px-4"
                            OnClick="btnSubmitTheory_Click" />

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
                        When you submit a Theory PDF, the server encrypts the file
                        using <strong>AES-256</strong> into a protected <code>.enc</code>
                        container and immediately deletes the unencrypted PDF.
                    </p>

                    <p class="mb-0">
                        <strong>Time-Lock Protection:</strong>
                        The encrypted paper remains locked in storage and can only
                        be decrypted by Admin for verification or automatically
                        for Students during the scheduled <strong>Exam Date &amp; Time</strong>.
                    </p>

                </div>

            </div>

        </div>

    </div>

    <script type="text/javascript">
        var fileInput = document.getElementById('<%= fileTheoryPDF.ClientID %>');
        if (fileInput) {
            fileInput.addEventListener('change', function () {
                if (this.files && this.files.length > 0) {
                    var fname = this.files[0].name;
                    document.getElementById('<%= lblOriginalFileName.ClientID %>').innerText = fname;
                    document.getElementById('<%= lblEncryptedOutput.ClientID %>').innerText = "ENC_" + fname.replace(".pdf", "") + ".enc";
                }
            });
        }
    </script>

</asp:Content>