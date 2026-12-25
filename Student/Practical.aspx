<%@ Page Title="Practical Examination" Language="C#" MasterPageFile="~/Student/Student.master" AutoEventWireup="true" CodeBehind="Practical.aspx.cs" Inherits="Secure_Paper_Evalution_System.Student.Practical" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Practical Examination - SecurePaper</title>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="sp-page-header">
        <div>
            <h1 class="sp-page-title">Practical Examination</h1>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="Dashboard.aspx">Dashboard</a>
                    </li>
                    <li class="breadcrumb-item active">Practical Examination</li>
                </ol>
            </nav>
        </div>

        <a href="Upcoming_Exams.aspx" class="btn btn-sp-secondary">
            <i class="bi bi-arrow-left"></i> Exit
        </a>
    </div>

    <div class="sp-content">

        <!-- Step 1: Exam Start / Time-Lock Verification Card -->
        <asp:Panel ID="pnlStartScreen" runat="server">
            <div class="card p-4 p-md-5 text-center mx-auto"
                style="max-width: 640px;">

                <div class="sp-brand-icon mx-auto mb-3">
                    <i class="bi bi-code-square"></i>
                </div>

                <h3 class="fw-bold mb-2">Practical Examination</h3>

                <p class="text-muted small mb-4">
                    Review the examination details before starting your practical examination.
                </p>

                <div class="card text-start mb-4">
                    <div class="card-body">

                        <div class="row g-3">

                            <div class="col-12">
                                <label class="form-label fw-semibold">Exam Name</label>
                                <asp:Label ID="lblExamName" runat="server"
                                    CssClass="form-control d-block bg-light"></asp:Label>
                            </div>

                            <div class="col-12">
                                <label class="form-label fw-semibold">Subject</label>
                                <asp:Label ID="lblSubject" runat="server"
                                    CssClass="form-control d-block bg-light"></asp:Label>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Exam Date</label>
                                <asp:Label ID="lblExamDate" runat="server"
                                    CssClass="form-control d-block bg-light"></asp:Label>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Schedule Window</label>
                                <asp:Label ID="lblDuration" runat="server"
                                    CssClass="form-control d-block bg-light"></asp:Label>
                            </div>

                        </div>

                    </div>
                </div>

                <div class="alert alert-light border text-start small text-muted mb-4">
                    <i class="bi bi-shield-lock text-primary me-1"></i>
                    <asp:Label ID="lblScheduleMsg" runat="server"
                        Text="Read all practical examination instructions carefully before starting."></asp:Label>
                </div>

                <asp:Button ID="btnStartPractical" runat="server"
                    Text="Start Practical Examination"
                    CssClass="btn btn-sp-primary px-4 py-2"
                    Enabled="false"
                    OnClick="btnStartPractical_Click" />

            </div>
        </asp:Panel>

        <!-- Step 2: Active Practical Exam Panel (Unlocks on Exam Time) -->
        <asp:Panel ID="pnlExamArea" runat="server" Visible="false">
            <div class="row g-4">

                <!-- Left: AES-256 Decrypted Practical Question Paper PDF -->
                <div class="col-lg-8">
                    <div class="card">

                        <div class="card-header d-flex justify-content-between align-items-center">
                            <span>
                                <i class="bi bi-file-earmark-pdf text-primary me-2"></i>
                                Decrypted Practical Problem Set (AES-256 Unlocked)
                            </span>
                            <span class="badge bg-success-subtle text-success border border-success">
                                <i class="bi bi-unlock-fill me-1"></i> Active Session
                            </span>
                        </div>

                        <div class="card-body p-2">
                            <iframe id="pdfViewerFrame" runat="server"
                                style="width: 100%; height: 650px; border: 1px solid #e2e8f0; border-radius: 8px;">
                            </iframe>
                        </div>

                    </div>
                </div>

                <!-- Right: Practical Answer Submission -->
                <div class="col-lg-4">
                    <div class="card">

                        <div class="card-header">
                            <i class="bi bi-pencil-square text-primary me-2"></i>
                            Submit Practical Answer
                        </div>

                        <div class="card-body">

                            <div class="mb-3">
                                <label class="form-label fw-semibold">
                                    Your Code / Output Solution
                                </label>

                                <asp:TextBox ID="txtPracticalAnswer" runat="server"
                                    CssClass="form-control font-monospace"
                                    TextMode="MultiLine"
                                    Rows="12"
                                    placeholder="Write your SQL queries, code, or program output here...">
                                </asp:TextBox>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-semibold">
                                    Upload Answer File (Optional ZIP / PDF / TXT)
                                </label>

                                <asp:FileUpload ID="fuPracticalAnswer" runat="server"
                                    CssClass="form-control" />
                            </div>

                            <asp:Button ID="btnSubmitPractical" runat="server"
                                Text="Submit Practical"
                                CssClass="btn btn-sp-primary w-100 py-2"
                                OnClick="btnSubmitPractical_Click" />

                        </div>

                    </div>
                </div>

            </div>
        </asp:Panel>

    </div>

    <!-- Tab-Switch / Alt+Tab Violation Detection for Practical Exam -->
    <asp:HiddenField ID="hfExamActive" runat="server" Value="0" />
    <asp:HiddenField ID="hfViolationCount" runat="server" Value="0" />
    <asp:Button ID="btnLogViolation" runat="server" Style="display:none;" OnClick="btnLogViolation_Click" CausesValidation="false" />

    <script type="text/javascript">
        var isPracticalActive = document.getElementById('<%= hfExamActive.ClientID %>').value === "1";
        var lastViolationTime = 0;

        function triggerPracticalViolation(reason) {
            if (!isPracticalActive) return;

            var now = new Date().getTime();
            if (now - lastViolationTime < 1500) return;
            lastViolationTime = now;

            var hfCount = document.getElementById('<%= hfViolationCount.ClientID %>');
            var count = parseInt(hfCount.value || "0") + 1;
            hfCount.value = count;

            if (count >= 3) {
                alert("SECURITY VIOLATION (" + count + "/3): " + reason + "\nMaximum limit reached! Your practical exam is being auto-submitted.");
                document.getElementById('<%= btnSubmitPractical.ClientID %>').click();
            } else {
                alert("WARNING! Violation (" + count + "/3): " + reason + "\nDo NOT switch tabs or press Alt+Tab during the practical exam.");
                document.getElementById('<%= btnLogViolation.ClientID %>').click();
            }
        }

        document.addEventListener("visibilitychange", function () {
            if (document.hidden && isPracticalActive) {
                triggerPracticalViolation("Browser Tab Switched or Minimized");
            }
        });

        window.addEventListener("blur", function () {
            if (isPracticalActive) {
                setTimeout(function () {
                    if (document.activeElement && document.activeElement.tagName === "IFRAME") {
                        return;
                    }
                    if (!document.hasFocus()) {
                        triggerPracticalViolation("Window Focus Lost (Alt+Tab or External App Opened)");
                    }
                }, 150);
            }
        });
    </script>

</asp:Content>