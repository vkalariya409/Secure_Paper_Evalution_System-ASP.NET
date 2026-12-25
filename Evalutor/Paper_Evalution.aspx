<%@ Page Title="" Language="C#" MasterPageFile="~/Evalutor/Evalutor.Master" AutoEventWireup="true" CodeBehind="Paper_Evalution.aspx.cs" Inherits="Secure_Paper_Evalution_System.Evalutor.Paper_Evalution" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Paper Evaluation
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
    <style>
        .sp-eval-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1.25rem;
        }
        @media (max-width: 992px) {
            .sp-eval-container {
                grid-template-columns: 1fr;
            }
        }
        .sp-eval-pane {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
        }
        .sp-eval-pane-header {
            padding: 0.85rem 1.25rem;
            font-weight: 600;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .sp-eval-pane-body {
            padding: 1.25rem;
            height: 540px;
            overflow-y: auto;
            flex-grow: 1;
        }
        .student-answer-box {
            white-space: pre-wrap;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            font-size: 0.95rem;
            line-height: 1.7;
            color: #1e293b;
            background: #f8fafc;
            border: 1px solid #cbd5e1;
            border-radius: 10px;
            padding: 1.25rem;
            min-height: 430px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Paper Evaluation Workspace
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb mb-0">
            <li class="breadcrumb-item">
                <asp:HyperLink ID="lnkDashboard" runat="server" NavigateUrl="~/Evalutor/Dashboard.aspx">Dashboard</asp:HyperLink>
            </li>
            <li class="breadcrumb-item">
                <asp:HyperLink ID="lnkAnswerSheets" runat="server" NavigateUrl="~/Evalutor/Answer_Sheets.aspx">Answer Sheets</asp:HyperLink>
            </li>
            <li class="breadcrumb-item active">Paper Evaluation</li>
        </ol>
    </nav>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
    <asp:HyperLink ID="lnkBackToQueue" runat="server"
        NavigateUrl="~/Evalutor/Answer_Sheets.aspx"
        CssClass="btn btn-sm btn-sp-secondary">
        <i class="bi bi-arrow-left me-1"></i>
        Back to Queue
    </asp:HyperLink>
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Empty State: No Pending Papers / Already Declared -->
    <asp:Panel ID="pnlNoPending" runat="server" Visible="false">
        <div class="card shadow-sm border-0 rounded-4 p-5 text-center mx-auto my-5" style="max-width: 560px;">
            <div class="text-success fs-1 mb-3">
                <i class="bi bi-check-circle-fill"></i>
            </div>
            <h4 class="fw-bold mb-2">
                <asp:Label ID="lblNoPendingTitle" runat="server" Text="No Pending Papers to Evaluate"></asp:Label>
            </h4>
            <p class="text-muted small mb-4">
                <asp:Label ID="lblNoPendingMsg" runat="server" Text="All submitted answer sheets have already been evaluated and their results have been declared."></asp:Label>
            </p>
            <div class="d-flex justify-content-center gap-2">
                <asp:HyperLink ID="lnkEmptyAnswerSheets" runat="server"
                    NavigateUrl="~/Evalutor/Answer_Sheets.aspx"
                    CssClass="btn btn-sp-primary btn-sm px-3">
                    <i class="bi bi-files me-1"></i> Answer Sheets
                </asp:HyperLink>
                <asp:HyperLink ID="lnkEmptyDashboard" runat="server"
                    NavigateUrl="~/Evalutor/Dashboard.aspx"
                    CssClass="btn btn-sp-secondary btn-sm px-3">
                    <i class="bi bi-grid me-1"></i> Dashboard
                </asp:HyperLink>
            </div>
        </div>
    </asp:Panel>

    <!-- STEP 1: OTP Security Gate -->
    <asp:Panel ID="pnlOtpVerification" runat="server" Visible="true">
        <div class="row justify-content-center my-5">
            <div class="col-md-6 col-lg-5">
                <div class="card shadow border-0 rounded-4 overflow-hidden">
                    <div class="card-header bg-primary text-white text-center py-4">
                        <i class="bi bi-shield-lock-fill fs-1 d-block mb-2"></i>
                        <h5 class="mb-1 fw-bold">Evaluator Security Verification</h5>
                        <p class="small mb-0 opacity-75">AES-256 Encrypted Answer Sheet Protection</p>
                    </div>
                    <div class="card-body p-4">
                        <div class="alert alert-info small mb-3">
                            <i class="bi bi-envelope-check me-1"></i>
                            <asp:Label ID="lblOtpMessage" runat="server" Text="Enter the 6-digit OTP to unlock paper."></asp:Label>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold small">Enter 6-Digit OTP</label>
                            <asp:TextBox ID="txtOtpInput" runat="server"
                                CssClass="form-control form-control-lg text-center fw-bold"
                                MaxLength="6"
                                placeholder="------">
                            </asp:TextBox>
                        </div>
                        <asp:Label ID="lblOtpError" runat="server"
                            CssClass="text-danger small fw-semibold d-block mb-3"
                            Visible="false">
                        </asp:Label>
                        <div class="d-grid gap-2">
                            <asp:Button ID="btnVerifyOtp" runat="server"
                                Text="Verify OTP & Unlock Paper"
                                CssClass="btn btn-sp-primary fw-bold py-2"
                                CausesValidation="false"
                                OnClick="btnVerifyOtp_Click" />
                            <asp:Button ID="btnResendOtp" runat="server"
                                Text="Resend OTP"
                                CssClass="btn btn-outline-secondary btn-sm"
                                CausesValidation="false"
                                OnClick="btnResendOtp_Click" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- STEP 2: Evaluation Workspace -->
    <asp:Panel ID="pnlEvaluationWorkspace" runat="server" Visible="false">

        <!-- Student & Exam Info Bar -->
        <div class="card mb-3">
            <div class="card-body">
                <div class="row g-3">
                    <div class="col-md-3">
                        <label class="form-label fw-bold small text-muted mb-1">Script ID</label>
                        <div>
                            <asp:Label ID="lblScriptID" runat="server" CssClass="badge-sp primary"></asp:Label>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label fw-bold small text-muted mb-1">Student Name</label>
                        <asp:Label ID="lblStudentInfo" runat="server" CssClass="d-block fw-semibold text-dark"></asp:Label>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label fw-bold small text-muted mb-1">Subject</label>
                        <asp:Label ID="lblSubjectInfo" runat="server" CssClass="d-block fw-semibold text-dark"></asp:Label>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label fw-bold small text-muted mb-1">Exam Paper</label>
                        <asp:Label ID="lblExamInfo" runat="server" CssClass="d-block fw-semibold text-dark"></asp:Label>
                    </div>
                </div>
            </div>
        </div>

        <!-- Split Screen: Left = Decrypted Question Paper PDF | Right = Student Submitted Answer Sheet -->
        <div class="sp-eval-container mb-3">

            <!-- Left Pane: Faculty Question Paper PDF -->
            <div class="sp-eval-pane">
                <div class="sp-eval-pane-header bg-primary text-white">
                    <span>
                        <i class="bi bi-file-earmark-pdf-fill me-2"></i>
                        Decrypted Question Paper (PDF)
                    </span>
                    <asp:Label ID="lblPdfName" runat="server" CssClass="badge bg-light text-primary"></asp:Label>
                </div>

                <div class="sp-eval-pane-body bg-light p-2">
                    <iframe id="ifrQuestionPaper" runat="server"
                        class="w-100 h-100 bg-white rounded-3 border"
                        style="border: none;"></iframe>

                    <asp:Label ID="lblNoPdf" runat="server"
                        CssClass="text-muted text-center d-block p-5"
                        Text="Question Paper PDF not found."
                        Visible="false">
                    </asp:Label>
                </div>
            </div>

            <!-- Right Pane: Student Submitted Theory Answer -->
            <div class="sp-eval-pane">
                <div class="sp-eval-pane-header bg-dark text-white">
                    <span>
                        <i class="bi bi-pencil-square me-2 text-info"></i>
                        Student Submitted Answer Sheet
                    </span>
                    <span class="badge bg-success">
                        <i class="bi bi-check-circle me-1"></i>Submitted
                    </span>
                </div>

                <div class="sp-eval-pane-body">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <span class="small fw-bold text-muted">
                            Enrollment No: <asp:Label ID="lblEnrollmentNo" runat="server" CssClass="text-dark"></asp:Label>
                        </span>
                        <span class="small text-muted">
                            Submitted Date: <asp:Label ID="lblSubmittedDate" runat="server" CssClass="text-dark"></asp:Label>
                        </span>
                    </div>

                    <div class="student-answer-box">
                        <asp:Label ID="lblStudentSubmittedAnswer" runat="server"></asp:Label>
                    </div>
                </div>
            </div>

        </div>

        <!-- Bottom Card: Marks Entry & Finalization -->
        <div class="card p-4">
            <h5 class="fw-bold mb-3">
                <i class="bi bi-calculator-fill text-primary me-2"></i>
                Marks Entry &amp; Grading
            </h5>

            <div class="row g-3 align-items-end mb-3">
                <div class="col-md-4">
                    <label class="form-label fw-bold small">Maximum Marks</label>
                    <asp:TextBox ID="txtMaxMarks" runat="server"
                        CssClass="form-control bg-light fw-bold"
                        ReadOnly="true"
                        Text="100">
                    </asp:TextBox>
                </div>

                <div class="col-md-4">
                    <label class="form-label fw-bold small text-primary">Obtained Marks (Enter Score)</label>
                    <asp:TextBox ID="txtObtainedMarks" runat="server"
                        TextMode="Number"
                        CssClass="form-control border-primary fw-bold"
                        min="0"
                        max="100"
                        step="0.5"
                        placeholder="Enter marks e.g. 78">
                    </asp:TextBox>
                </div>

                <div class="col-md-4">
                    <asp:Button ID="btnCalculate" runat="server"
                        Text="Calculate Grade & Preview"
                        CssClass="btn btn-outline-primary w-100"
                        CausesValidation="false"
                        OnClick="btnCalculate_Click" />
                </div>
            </div>

            <!-- Result Summary Strip -->
            <div class="p-3 rounded-3 border bg-light mb-3">
                <div class="row g-3 text-center text-md-start">
                    <div class="col-md-3">
                        <span class="small text-muted d-block">Total Score</span>
                        <h5 class="fw-bold text-primary mb-0">
                            <asp:Label ID="lblTotalMarks" runat="server" Text="0"></asp:Label> /
                            <asp:Label ID="lblTotalMaximumMarks" runat="server" Text="100"></asp:Label>
                        </h5>
                    </div>
                    <div class="col-md-3">
                        <span class="small text-muted d-block">Percentage</span>
                        <h5 class="fw-bold text-primary mb-0">
                            <asp:Label ID="lblPercentage" runat="server" Text="0%"></asp:Label>
                        </h5>
                    </div>
                    <div class="col-md-3">
                        <span class="small text-muted d-block">Calculated Grade</span>
                        <h5 class="fw-bold text-primary mb-0">
                            <asp:Label ID="lblGrade" runat="server" Text="-"></asp:Label>
                        </h5>
                    </div>
                    <div class="col-md-3">
                        <span class="small text-muted d-block">Result Status</span>
                        <h5 class="fw-bold mb-0">
                            <asp:Label ID="lblResultStatus" runat="server" Text="Pending"></asp:Label>
                        </h5>
                    </div>
                </div>
            </div>

            <!-- Action Buttons -->
            <div class="d-flex flex-wrap justify-content-end gap-2">
                <asp:Button ID="btnSaveEvaluation" runat="server"
                    Text="Save Marks"
                    CssClass="btn btn-sp-secondary px-4"
                    OnClick="btnSaveEvaluation_Click" />

                <asp:Button ID="btnFinalizeEvaluation" runat="server"
                    Text="Finalize & Publish Result"
                    CssClass="btn btn-sp-primary px-4"
                    OnClick="btnFinalizeEvaluation_Click" />
            </div>
        </div>

    </asp:Panel>

</asp:Content>