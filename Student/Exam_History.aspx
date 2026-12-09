<%@ Page Title="Exam History" Language="C#" MasterPageFile="~/Student/Student.master" AutoEventWireup="true" CodeBehind="Exam_History.aspx.cs" Inherits="Secure_Paper_Evalution_System.Student.Exam_History" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Exam History - SecurePaper</title>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="sp-page-header">
        <div>
            <h1 class="sp-page-title">Exam History</h1>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="Dashboard.aspx">Dashboard</a>
                    </li>
                    <li class="breadcrumb-item active">Exam History</li>
                </ol>
            </nav>
        </div>
    </div>

    <div class="sp-content">
        <div class="card">

            <div class="card-header">
                <span>
                    <i class="bi bi-clock-history text-primary me-2"></i>
                    Completed Examinations
                </span>
            </div>

            <div class="card-body p-0">
                <div class="table-responsive">

                    <asp:GridView ID="gvExamHistory" runat="server"
                        AutoGenerateColumns="False"
                        CssClass="table table-hover align-middle mb-0"
                        GridLines="None"
                        EmptyDataText="No completed examinations found."
                        Width="100%">

                        <Columns>

                            <asp:BoundField DataField="ExamName"
                                HeaderText="Exam Name" />

                            <asp:BoundField DataField="Subject"
                                HeaderText="Subject" />

                            <asp:BoundField DataField="ExamDate"
                                HeaderText="Exam Date"
                                DataFormatString="{0:dd-MM-yyyy}" />

                            <asp:BoundField DataField="ExamType"
                                HeaderText="Exam Type" />

                            <asp:TemplateField HeaderText="Submission Status">
                                <ItemTemplate>
                                    <span class="badge-sp success">
                                        <%# Eval("SubmissionStatus") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>

                        </Columns>

                    </asp:GridView>

                </div>
            </div>

        </div>
    </div>

</asp:Content>