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
                                CssClass="form-control d-block"></asp:Label>
                        </div>

                        <div class="col-12">
                            <label class="form-label fw-semibold">Subject</label>
                            <asp:Label ID="lblSubject" runat="server"
                                CssClass="form-control d-block"></asp:Label>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Exam Date</label>
                            <asp:Label ID="lblExamDate" runat="server"
                                CssClass="form-control d-block"></asp:Label>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Duration</label>
                            <asp:Label ID="lblDuration" runat="server"
                                CssClass="form-control d-block"></asp:Label>
                        </div>

                    </div>

                </div>
            </div>

            <div class="alert alert-light border text-start small text-muted mb-4">
                <i class="bi bi-info-circle text-primary me-1"></i>
                Read all practical examination instructions carefully before starting.
            </div>

            <asp:Button ID="btnStartPractical" runat="server"
                Text="Start Practical Examination"
                CssClass="btn btn-sp-primary px-4 py-2"
                Enabled="false" />

        </div>

        <div class="row g-4 mt-2">

            <div class="col-lg-8">
                <div class="card">

                    <div class="card-header">
                        <span>
                            <i class="bi bi-file-earmark-text text-primary me-2"></i>
                            Practical Questions
                        </span>
                    </div>

                    <div class="card-body">

                        <asp:DataList ID="dlPracticalQuestions" runat="server"
                            Width="100%">

                            <ItemTemplate>

                                <div class="border rounded p-3 mb-3">

                                    <h6 class="fw-bold">
                                        <%# Eval("QuestionTitle") %>
                                    </h6>

                                    <p class="text-muted mb-2">
                                        <%# Eval("QuestionDescription") %>
                                    </p>

                                    <span class="badge-sp primary">
                                        <%# Eval("Marks") %> Marks
                                    </span>

                                </div>

                            </ItemTemplate>

                        </asp:DataList>

                    </div>

                </div>
            </div>

            <div class="col-lg-4">
                <div class="card">

                    <div class="card-header">
                        <i class="bi bi-pencil-square text-primary me-2"></i>
                        Submit Practical Answer
                    </div>

                    <div class="card-body">

                        <div class="mb-3">
                            <label class="form-label fw-semibold">
                                Your Answer
                            </label>

                            <asp:TextBox ID="txtPracticalAnswer" runat="server"
                                CssClass="form-control font-monospace"
                                TextMode="MultiLine"
                                Rows="9"
                                placeholder="Write your SQL queries or program solution here...">
                            </asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">
                                Upload Answer File
                            </label>

                            <asp:FileUpload ID="fuPracticalAnswer" runat="server"
                                CssClass="form-control" />
                        </div>

                        <asp:Button ID="btnSubmitPractical" runat="server"
                            Text="Submit Practical"
                            CssClass="btn btn-sp-primary w-100"
                            Enabled="false" />

                    </div>

                </div>
            </div>

        </div>

    </div>

</asp:Content>