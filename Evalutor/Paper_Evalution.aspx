<%@ Page Title="" Language="C#" MasterPageFile="~/Evalutor/Evalutor.Master" AutoEventWireup="true" CodeBehind="Paper_Evalution.aspx.cs" Inherits="Secure_Paper_Evalution_System.Evalutor.Paper_Evalution" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Paper Evaluation
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Paper Evaluation Workspace
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb mb-0">
            <li class="breadcrumb-item">
                <asp:HyperLink ID="lnkDashboard" runat="server"
                    NavigateUrl="~/Evalutor/Dashboard.aspx">
                    Dashboard
                </asp:HyperLink>
            </li>
            <li class="breadcrumb-item">
                <asp:HyperLink ID="lnkAnswerSheets" runat="server"
                    NavigateUrl="~/Evalutor/Answer_Sheets.aspx">
                    Answer Sheets
                </asp:HyperLink>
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

    <!-- Evaluation Information -->
    <div class="card mb-3">

        <div class="card-body">

            <div class="row g-3">

                <div class="col-md-3">
                    <label class="form-label fw-bold">Script ID</label>
                    <asp:Label ID="lblScriptID" runat="server"
                        CssClass="d-block badge-sp primary">
                    </asp:Label>
                </div>

                <div class="col-md-3">
                    <label class="form-label fw-bold">Student</label>
                    <asp:Label ID="lblStudentInfo" runat="server"
                        CssClass="d-block text-muted">
                    </asp:Label>
                </div>

                <div class="col-md-3">
                    <label class="form-label fw-bold">Subject</label>
                    <asp:Label ID="lblSubjectInfo" runat="server"
                        CssClass="d-block text-muted">
                    </asp:Label>
                </div>

                <div class="col-md-3">
                    <label class="form-label fw-bold">Exam</label>
                    <asp:Label ID="lblExamInfo" runat="server"
                        CssClass="d-block text-muted">
                    </asp:Label>
                </div>

            </div>

        </div>

    </div>

    <!-- Split Screen Evaluation Workspace -->
    <div class="sp-eval-container mb-3">

        <!-- Left Side: Question Paper and Answer Key -->
        <div class="sp-eval-pane">

            <div class="sp-eval-pane-header bg-primary text-white">

                <span>
                    <i class="bi bi-file-earmark-text-fill me-2"></i>
                    Question Paper &amp; Answer Key
                </span>

                <span class="badge bg-light text-primary">
                    Total:
                    <asp:Label ID="lblMaximumMarks" runat="server"></asp:Label>
                    Marks
                </span>

            </div>

            <div class="sp-eval-pane-body">

                <asp:DataList ID="dlQuestionPaper" runat="server"
                    CssClass="w-100">

                    <ItemTemplate>

                        <div class="p-3 bg-light rounded-3 border mb-3">

                            <h6 class="fw-bold text-primary">
                                <%# Eval("QuestionTitle") %>
                            </h6>

                            <p class="small text-muted mb-0">
                                <%# Eval("ExpectedAnswer") %>
                            </p>

                            <span class="small text-muted">
                                Maximum Marks:
                                <%# Eval("MaximumMarks") %>
                            </span>

                        </div>

                    </ItemTemplate>

                </asp:DataList>

                <asp:Label ID="lblNoQuestions" runat="server"
                    CssClass="text-muted text-center d-block"
                    Text="No question paper available."
                    Visible="false">
                </asp:Label>

            </div>

        </div>

        <!-- Right Side: Student Answer Sheet PDF -->
        <div class="sp-eval-pane">

            <div class="sp-eval-pane-header text-white"
                style="background-color: var(--sp-secondary);">

                <span>
                    <i class="bi bi-file-earmark-pdf-fill me-2"></i>
                    Student Answer Sheet PDF Preview
                </span>

                <asp:Label ID="lblPdfName" runat="server"
                    CssClass="badge bg-light text-dark">
                </asp:Label>

            </div>

            <div class="sp-eval-pane-body bg-light">

                <div class="p-3 bg-white rounded-3 mb-3 border">

                    <h6 class="fw-bold mb-1">
                        STUDENT ANSWER SHEET PDF VIEWER
                    </h6>

                    <asp:Label ID="lblPdfDetails" runat="server"
                        CssClass="small text-muted">
                    </asp:Label>

                </div>

                <div class="bg-white rounded-3 border p-2">

                    <iframe id="ifrAnswerSheet" runat="server"
                        class="w-100"
                        style="height: 450px; border: none;">
                    </iframe>

                    <asp:Label ID="lblNoPdf" runat="server"
                        CssClass="text-muted text-center d-block p-3"
                        Text="No answer sheet PDF available."
                        Visible="false">
                    </asp:Label>

                </div>

            </div>

        </div>

    </div>

    <!-- Marks Entry and Feedback -->
    <div class="card p-4">

        <h5 class="fw-bold mb-3">
            <i class="bi bi-calculator-fill text-primary me-2"></i>
            Paper Evaluation Marks Entry &amp; Feedback
        </h5>

        <!-- Question-wise Marks -->
        <div class="row g-3">

            <div class="col-12">

                <asp:DataList ID="dlQuestionMarks" runat="server"
                    RepeatLayout="Flow"
                    CssClass="w-100">

                    <ItemTemplate>

                        <div class="row g-3 mb-3 align-items-end">

                            <div class="col-md-5">

                                <label class="form-label fw-bold">
                                    <%# Eval("QuestionTitle") %>
                                </label>

                            </div>

                            <div class="col-md-3">

                                <label class="form-label small">
                                    Maximum Marks
                                </label>

                                <asp:Label ID="lblQuestionMaximumMarks"
                                    runat="server"
                                    Text='<%# Eval("MaximumMarks") %>'
                                    CssClass="form-control">
                                </asp:Label>

                            </div>

                            <div class="col-md-4">

                                <label class="form-label small">
                                    Marks Awarded
                                </label>

                                <asp:TextBox ID="txtMarksAwarded"
                                    runat="server"
                                    Text='<%# Eval("MarksAwarded") %>'
                                    TextMode="Number"
                                    CssClass="form-control"
                                    min="0"
                                    step="0.5">
                                </asp:TextBox>

                            </div>

                        </div>

                    </ItemTemplate>

                </asp:DataList>

            </div>

            <!-- Final Marks Summary -->
            <div class="col-12">

                <div class="p-3 rounded-3 border bg-light">

                    <div class="row g-3">

                        <div class="col-md-3">
                            <span class="fs-6">Total Marks</span>
                            <h5 class="fw-bold text-primary">
                                <asp:Label ID="lblTotalMarks" runat="server" Text="0"></asp:Label>
                                /
                                <asp:Label ID="lblTotalMaximumMarks" runat="server" Text="100"></asp:Label>
                            </h5>
                        </div>

                        <div class="col-md-3">
                            <span class="fs-6">Percentage</span>
                            <h5 class="fw-bold text-primary">
                                <asp:Label ID="lblPercentage" runat="server" Text="0%"></asp:Label>
                            </h5>
                        </div>

                        <div class="col-md-3">
                            <span class="fs-6">Calculated Grade</span>
                            <h5 class="fw-bold text-primary">
                                <asp:Label ID="lblGrade" runat="server" Text="-"></asp:Label>
                            </h5>
                        </div>

                        <div class="col-md-3">
                            <span class="fs-6">Result Status</span>
                            <h5>
                                <asp:Label ID="lblResultStatus" runat="server" Text="Pending"></asp:Label>
                            </h5>
                        </div>

                    </div>

                </div>

            </div>

            <!-- Evaluator Feedback -->
            <div class="col-12">

                <label class="form-label fw-semibold">
                    Evaluator Feedback
                </label>

                <asp:TextBox ID="txtEvaluatorFeedback" runat="server"
                    TextMode="MultiLine"
                    Rows="3"
                    CssClass="form-control"
                    placeholder="Write remarks for student marksheet...">
                </asp:TextBox>

            </div>

            <!-- Action Buttons -->
            <div class="col-12 d-flex flex-wrap justify-content-end gap-2 mt-3">

                <asp:Button ID="btnSaveEvaluation" runat="server"
                    Text="Save Evaluation"
                    CssClass="btn btn-sp-secondary px-4"
                    OnClick="btnSaveEvaluation_Click" />

                <asp:Button ID="btnFinalizeEvaluation" runat="server"
                    Text="Finalize Evaluation"
                    CssClass="btn btn-sp-primary px-4"
                    OnClick="btnFinalizeEvaluation_Click" />

            </div>

        </div>

    </div>

</asp:Content>