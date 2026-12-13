<%@ Page Title="" Language="C#" MasterPageFile="~/Faculty/Faculty.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Secure_Paper_Evalution_System.Faculty.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Faculty Dashboard
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Faculty Dashboard
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb mb-0">
            <li class="breadcrumb-item">
                <asp:HyperLink ID="lnkFaculty" runat="server"
                    NavigateUrl="~/Faculty/Dashboard.aspx">
                    Faculty
                </asp:HyperLink>
            </li>
            <li class="breadcrumb-item active">Dashboard</li>
        </ol>
    </nav>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
    <asp:HyperLink ID="lnkUploadQuiz" runat="server"
        NavigateUrl="~/Faculty/Upload_Quiz.aspx"
        CssClass="btn btn-sp-primary">
        <i class="bi bi-plus-lg"></i>
        Upload Quiz
    </asp:HyperLink>

    <asp:HyperLink ID="lnkUploadTheory" runat="server"
        NavigateUrl="~/Faculty/Upload_Theory.aspx"
        CssClass="btn btn-sp-secondary">
        <i class="bi bi-file-earmark-lock"></i>
        Upload Theory
    </asp:HyperLink>
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Faculty Dashboard Statistics -->
    <div class="row g-3 mb-4">

        <!-- Total Assigned Subjects -->
        <div class="col-sm-6 col-xl-3">
            <div class="sp-stat-card">
                <div class="sp-stat-icon primary">
                    <i class="bi bi-journal-bookmark-fill"></i>
                </div>
                <div class="sp-stat-details">
                    <h3>
                        <asp:Label ID="lblTotalSubjects" runat="server"></asp:Label>
                    </h3>
                    <p>Total Assigned Subjects</p>
                </div>
            </div>
        </div>

        <!-- Total Students -->
        <div class="col-sm-6 col-xl-3">
            <div class="sp-stat-card">
                <div class="sp-stat-icon secondary">
                    <i class="bi bi-people-fill"></i>
                </div>
                <div class="sp-stat-details">
                    <h3>
                        <asp:Label ID="lblTotalStudents" runat="server"></asp:Label>
                    </h3>
                    <p>Total Students</p>
                </div>
            </div>
        </div>

        <!-- Total Exams -->
        <div class="col-sm-6 col-xl-3">
            <div class="sp-stat-card">
                <div class="sp-stat-icon warning">
                    <i class="bi bi-card-checklist"></i>
                </div>
                <div class="sp-stat-details">
                    <h3>
                        <asp:Label ID="lblTotalExams" runat="server"></asp:Label>
                    </h3>
                    <p>Scheduled Exams</p>
                </div>
            </div>
        </div>

        <!-- Uploaded Papers -->
        <div class="col-sm-6 col-xl-3">
            <div class="sp-stat-card">
                <div class="sp-stat-icon success">
                    <i class="bi bi-file-earmark-lock2-fill"></i>
                </div>
                <div class="sp-stat-details">
                    <h3>
                        <asp:Label ID="lblUploadedPapers" runat="server"></asp:Label>
                    </h3>
                    <p>Uploaded Papers</p>
                </div>
            </div>
        </div>

    </div>

    <!-- Admin Declared Exam Timetable -->
    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center flex-wrap gap-2">
            <span>
                <i class="bi bi-calendar3 text-primary me-2"></i>
                Official Exam Timetable (Scheduled by Admin)
            </span>

            <asp:DropDownList ID="ddlDeptFilter" runat="server"
                CssClass="form-select form-select-sm"
                Style="max-width: 220px;"
                AutoPostBack="true"
                OnSelectedIndexChanged="ddlDeptFilter_SelectedIndexChanged">
            </asp:DropDownList>
        </div>

        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvExamTimetable"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-hover align-middle mb-0"
                    GridLines="None"
                    EmptyDataText="No exam timetable has been scheduled by Admin yet."
                    ShowHeaderWhenEmpty="True">

                    <Columns>
                        <asp:BoundField DataField="ExamName" HeaderText="Dept &amp; Sem" />
                        <asp:BoundField DataField="Subject" HeaderText="Subject" />

                        <asp:TemplateField HeaderText="Exam Mode">
                            <ItemTemplate>
                                <span class="badge-sp primary"><%# Eval("ExamType") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="StartDate" HeaderText="Exam Date" DataFormatString="{0:dd-MM-yyyy}" />
                        <asp:BoundField DataField="StartTime" HeaderText="Time Slot" />

                        <asp:TemplateField HeaderText="Duration">
                            <ItemTemplate><%# Eval("Duration") %> mins</ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class="badge-sp success"><%# Eval("Status") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>

                </asp:GridView>
            </div>
        </div>
    </div>

</asp:Content>