<%@ Page Title="" Language="C#" MasterPageFile="~/Faculty/Faculty.Master" AutoEventWireup="true" CodeBehind="Upload_Quiz.aspx.cs" Inherits="Secure_Paper_Evalution_System.Faculty.Upload_Quiz" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Upload Quiz
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Upload Quiz
    <span class="text-muted small ms-2">/ Encrypted MCQ Builder</span>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <li class="breadcrumb-item">
        <asp:HyperLink ID="lnkDashboard" runat="server" NavigateUrl="~/Faculty/Dashboard.aspx">
            Dashboard
        </asp:HyperLink>
    </li>
    <li class="breadcrumb-item active">Upload Quiz</li>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
    <span class="badge bg-success-subtle text-success border border-success px-3 py-2">
        <i class="bi bi-shield-lock-fill me-1"></i>AES-256 Time-Lock Encryption Active
    </span>
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- 1. Quiz Details & Encryption Schedule -->
    <div class="card mb-4">
        <div class="card-header">
            <i class="bi bi-info-circle text-primary me-2"></i>
            Quiz Details &amp; Auto-Decrypt Schedule
        </div>

        <div class="card-body">
            <div class="row g-3">

                <div class="col-md-6">
                    <label class="form-label fw-semibold">Exam Name</label>
                    <asp:TextBox ID="txtExamName" runat="server"
                        CssClass="form-control"
                        placeholder="e.g. ASP.NET Unit-2 Quiz">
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

            </div>
        </div>
    </div>

    <!-- 2. Quiz Questions Builder -->
    <div class="card mb-4 sp-card">

        <div class="card-header bg-light d-flex justify-content-between align-items-center">
            <span class="fw-bold text-primary">
                <i class="bi bi-question-circle-fill me-2"></i>
                Add MCQ Question
            </span>
        </div>

        <div class="card-body">

            <div class="mb-3">
                <label class="form-label fw-semibold">Question Statement</label>
                <asp:TextBox ID="txtQuestionStatement" runat="server"
                    CssClass="form-control"
                    TextMode="MultiLine"
                    Rows="2"
                    placeholder="Enter full question description...">
                </asp:TextBox>
            </div>

            <!-- Options -->
            <div class="row g-3 mb-3">

                <div class="col-md-6">
                    <label class="form-label text-muted small">Option A</label>
                    <div class="input-group">
                        <span class="input-group-text">A</span>
                        <asp:TextBox ID="txtOptionA" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>
                </div>

                <div class="col-md-6">
                    <label class="form-label text-muted small">Option B</label>
                    <div class="input-group">
                        <span class="input-group-text">B</span>
                        <asp:TextBox ID="txtOptionB" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>
                </div>

                <div class="col-md-6">
                    <label class="form-label text-muted small">Option C</label>
                    <div class="input-group">
                        <span class="input-group-text">C</span>
                        <asp:TextBox ID="txtOptionC" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>
                </div>

                <div class="col-md-6">
                    <label class="form-label text-muted small">Option D</label>
                    <div class="input-group">
                        <span class="input-group-text">D</span>
                        <asp:TextBox ID="txtOptionD" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>
                </div>

            </div>

            <!-- Correct Answer and Marks -->
            <div class="row g-3 align-items-end">

                <div class="col-md-4">
                    <label class="form-label fw-semibold">Correct Answer</label>
                    <asp:DropDownList ID="ddlCorrectAnswer" runat="server" CssClass="form-select">
                        <asp:ListItem Value="A">Option A</asp:ListItem>
                        <asp:ListItem Value="B">Option B</asp:ListItem>
                        <asp:ListItem Value="C">Option C</asp:ListItem>
                        <asp:ListItem Value="D">Option D</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="col-md-4">
                    <label class="form-label fw-semibold">Marks</label>
                    <asp:TextBox ID="txtMarks" runat="server" CssClass="form-control" TextMode="Number" Text="2"></asp:TextBox>
                </div>

                <div class="col-md-4 text-end">
                    <asp:Button ID="btnAddQuestion" runat="server"
                        Text="+ Add Question"
                        CssClass="btn btn-sp-secondary w-100"
                        OnClick="btnAddQuestion_Click" />
                </div>

            </div>

        </div>
    </div>

    <!-- 3. Added Questions Preview Grid -->
    <div class="card mb-4">
        <div class="card-header d-flex justify-content-between align-items-center">
            <span>
                <i class="bi bi-list-ol text-primary me-2"></i>
                Added Questions
            </span>
            <asp:Label ID="lblTotalMarks" runat="server" CssClass="badge bg-primary" Text="Total Marks: 0"></asp:Label>
        </div>

        <div class="card-body">

            <asp:GridView ID="gvQuestions" runat="server"
                CssClass="table table-hover align-middle"
                AutoGenerateColumns="False"
                EmptyDataText="No questions added."
                ShowHeaderWhenEmpty="True"
                GridLines="None"
                OnRowCommand="gvQuestions_RowCommand">

                <Columns>
                    <asp:BoundField DataField="QuestionNumber" HeaderText="Q.No" />

                    <asp:TemplateField HeaderText="Question Statement">
                        <ItemTemplate>
                            <asp:TextBox ID="txtGridQuestion" runat="server"
                                Text='<%# Eval("QuestionStatement") %>'
                                CssClass="form-control form-control-sm">
                            </asp:TextBox>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="OptionA" HeaderText="A" />
                    <asp:BoundField DataField="OptionB" HeaderText="B" />
                    <asp:BoundField DataField="OptionC" HeaderText="C" />
                    <asp:BoundField DataField="OptionD" HeaderText="D" />
                    <asp:BoundField DataField="CorrectAnswer" HeaderText="Ans" />

                    <asp:TemplateField HeaderText="Marks">
                        <ItemTemplate>
                            <asp:TextBox ID="txtGridMarks" runat="server"
                                Text='<%# Eval("Marks") %>'
                                TextMode="Number"
                                Width="70px"
                                CssClass="form-control form-control-sm">
                            </asp:TextBox>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:Button ID="btnUpdateQ" runat="server"
                                Text="Update"
                                CommandName="UpdateQ"
                                CommandArgument='<%# Container.DataItemIndex %>'
                                CssClass="btn btn-sm btn-outline-primary me-1" />

                            <asp:Button ID="btnDeleteQ" runat="server"
                                Text="Delete"
                                CommandName="DeleteQ"
                                CommandArgument='<%# Container.DataItemIndex %>'
                                CssClass="btn btn-sm btn-outline-danger" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>

            </asp:GridView>
        </div>
    </div>

    <!-- 4. Encrypt & Submit Button -->
    <div class="d-flex justify-content-end gap-2">
        <asp:Button ID="btnSubmitQuiz" runat="server"
            Text="Encrypt & Submit for Admin Approval"
            CssClass="btn btn-sp-primary px-4"
            OnClick="btnSubmitQuiz_Click" />
    </div>

</asp:Content>
