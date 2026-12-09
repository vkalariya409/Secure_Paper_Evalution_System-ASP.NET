<%@ Page Title="Upcoming Exams" Language="C#" MasterPageFile="~/Student/Student.master" AutoEventWireup="true" CodeBehind="Upcoming_Exmas.aspx.cs" Inherits="Secure_Paper_Evalution_System.Student.Upcoming_Exmas" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Upcoming Exams - SecurePaper Student</title>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="sp-page-header">

        <div>

            <h1 class="sp-page-title">Upcoming Exams</h1>

            <nav aria-label="breadcrumb">

                <ol class="breadcrumb mb-0">

                    <li class="breadcrumb-item">
                        <a href="Dashboard.aspx">Dashboard</a>
                    </li>

                    <li class="breadcrumb-item active">
                        Upcoming Exams
                    </li>

                </ol>

            </nav>

        </div>

    </div>

    <div class="sp-content">

        <div class="card">

            <div class="card-header">

                <span>
                    <i class="bi bi-calendar-event text-primary me-2"></i>
                    Scheduled Examinations
                </span>

            </div>

            <div class="card-body p-0">

                <div class="table-responsive">

                    <asp:GridView ID="gvUpcomingExams" runat="server"
                        AutoGenerateColumns="False"
                        CssClass="table table-hover align-middle mb-0"
                        GridLines="None"
                        Width="100%"
                        EmptyDataText="No upcoming examinations scheduled.">

                        <Columns>

                            <asp:BoundField DataField="ExamName"
                                HeaderText="Exam Name" />

                            <asp:BoundField DataField="Subject"
                                HeaderText="Subject" />

                            <asp:TemplateField HeaderText="Exam Type">
                                <ItemTemplate>
                                    <span class="badge-sp secondary">
                                        <%# Eval("ExamType") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:BoundField DataField="ExamDate"
                                HeaderText="Date"
                                DataFormatString="{0:dd-MM-yyyy}" />

                            <asp:BoundField DataField="ExamTime"
                                HeaderText="Time" />

                            <asp:BoundField DataField="Duration"
                                HeaderText="Duration (Minutes)" />

                            <asp:TemplateField HeaderText="Exam Status">
                                <ItemTemplate>
                                    <span class="badge-sp primary">
                                        <%# Eval("ExamStatus") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>

                                    <asp:HyperLink ID="lnkStartExam" runat="server"
                                        NavigateUrl='<%# Eval("ExamPage") %>'
                                        CssClass="btn btn-sm btn-sp-primary">
                                        <i class="bi bi-play-fill"></i>
                                        Start Exam
                                    </asp:HyperLink>

                                </ItemTemplate>
                            </asp:TemplateField>

                        </Columns>

                    </asp:GridView>

                </div>

            </div>

        </div>

    </div>

</asp:Content>