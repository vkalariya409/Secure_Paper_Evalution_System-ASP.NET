<%@ Page Title="Theory Examination" Language="C#" MasterPageFile="~/Student/Student.master" AutoEventWireup="true" CodeBehind="Theory_Exam.aspx.cs" Inherits="Secure_Paper_Evalution_System.Student.Theory_Exam" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Online Theory Examination - SecurePaper</title>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container py-4">

        <div class="d-flex flex-wrap align-items-center justify-content-between gap-3 mb-4">

            <div>
                <h4 class="fw-bold text-dark mb-1">
                    <asp:Label ID="lblExamTitle" runat="server"></asp:Label>
                </h4>

                <span class="small text-muted">
                    <asp:Label ID="lblSubject" runat="server"></asp:Label>
                </span>
            </div>

            <div class="d-flex align-items-center gap-2">

                <span class="badge-sp danger">
                    <i class="bi bi-exclamation-triangle-fill"></i>
                    Violations:
                    <asp:Label ID="lblViolationCount" runat="server" Text="0"></asp:Label>
                </span>

                <span class="badge-sp primary fs-6 px-3 py-2">
                    <i class="bi bi-stopwatch-fill"></i>
                    <asp:Label ID="lblExamTimer" runat="server"></asp:Label>
                </span>

                <asp:Button ID="btnTopSubmit" runat="server"
                    Text="Submit Exam"
                    CssClass="btn btn-sp-primary btn-sm"
                    Enabled="false" />

            </div>

        </div>

        <div class="card p-4 p-md-5 text-center mx-auto"
            style="max-width:640px;">

            <div class="sp-brand-icon mx-auto mb-3">
                <i class="bi bi-file-earmark-lock2-fill"></i>
            </div>

            <h3 class="fw-bold mb-2">
                Ready to Start Theory Examination
            </h3>

            <p class="text-muted small mb-3">
                Subject:
                <asp:Label ID="lblStartSubject" runat="server"></asp:Label>
                | Questions:
                <asp:Label ID="lblTotalQuestions" runat="server"></asp:Label>
                | Duration:
                <asp:Label ID="lblDuration" runat="server"></asp:Label>
            </p>

            <div class="alert alert-light border text-start small text-muted mb-4">

                <i class="bi bi-shield-check text-primary me-1"></i>

                Questions are displayed inside the examination interface.
                Read the instructions carefully before starting the examination.

            </div>

            <asp:Button ID="btnStartExam" runat="server"
                Text="Start Theory Examination"
                CssClass="btn btn-sp-primary px-4 py-2 mx-auto"
                Enabled="false" />

        </div>

        <div class="row g-4 mt-3">

            <div class="col-lg-8">

                <div class="card">

                    <div class="card-header d-flex justify-content-between">

                        <span class="fw-bold text-primary">
                            Question
                            <asp:Label ID="lblCurrentQuestion" runat="server"></asp:Label>
                        </span>

                        <span class="small text-success fw-semibold">
                            <i class="bi bi-cloud-check"></i>
                            <asp:Label ID="lblSaveStatus" runat="server"></asp:Label>
                        </span>

                    </div>

                    <div class="card-body">

                        <asp:Label ID="lblQuestionText" runat="server"
                            CssClass="fw-bold d-block mb-2">
                        </asp:Label>

                        <p class="text-muted small mb-3">
                            <asp:Label ID="lblQuestionMarks" runat="server"></asp:Label>
                        </p>

                        <asp:TextBox ID="txtTheoryAnswer" runat="server"
                            CssClass="form-control"
                            TextMode="MultiLine"
                            Rows="8"
                            placeholder="Write your detailed answer here...">
                        </asp:TextBox>

                        <div class="d-flex justify-content-between align-items-center mt-4 pt-3 border-top">

                            <asp:Button ID="btnPreviousQuestion" runat="server"
                                Text="Previous"
                                CssClass="btn btn-sp-secondary"
                                Enabled="false" />

                            <asp:Button ID="btnNextQuestion" runat="server"
                                Text="Next"
                                CssClass="btn btn-sp-primary"
                                Enabled="false" />

                        </div>

                    </div>

                </div>

            </div>

            <div class="col-lg-4">

                <div class="card mb-3">

                    <div class="card-header">
                        Question Navigation
                    </div>

                    <div class="card-body">

                        <asp:DataList ID="dlQuestionNavigation" runat="server"
                            RepeatColumns="5"
                            RepeatDirection="Horizontal"
                            CssClass="w-100">

                            <ItemTemplate>

                                <div class="p-1">

                                    <asp:LinkButton ID="lnkQuestionNumber" runat="server"
                                        Text='<%# Eval("QuestionNumber") %>'
                                        CommandArgument='<%# Eval("QuestionID") %>'
                                        CssClass="btn btn-sm btn-outline-primary">
                                    </asp:LinkButton>

                                </div>

                            </ItemTemplate>

                        </asp:DataList>

                        <div class="mt-3 pt-3 border-top d-grid">

                            <asp:Button ID="btnSideSubmit" runat="server"
                                Text="Submit Exam"
                                CssClass="btn btn-sp-primary"
                                Enabled="false" />

                        </div>

                    </div>

                </div>

                <div class="card">

                    <div class="card-header">
                        <i class="bi bi-activity text-primary me-1"></i>
                        Examination Activity Log
                    </div>

                    <div class="card-body small">

                        <asp:GridView ID="gvActivityLog" runat="server"
                            AutoGenerateColumns="False"
                            CssClass="table table-sm table-hover"
                            GridLines="None"
                            EmptyDataText="No examination activity available.">

                            <Columns>

                                <asp:BoundField DataField="ActivityTime"
                                    HeaderText="Time" />

                                <asp:BoundField DataField="ActivityDescription"
                                    HeaderText="Activity" />

                            </Columns>

                        </asp:GridView>

                    </div>

                </div>

            </div>

        </div>

    </div>

</asp:Content>