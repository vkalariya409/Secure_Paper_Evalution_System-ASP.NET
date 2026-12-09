<%@ Page Title="Results" Language="C#" MasterPageFile="~/Student/Student.master" AutoEventWireup="true" CodeBehind="Results.aspx.cs" Inherits="Secure_Paper_Evalution_System.Student.Results" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Results - SecurePaper Student</title>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="sp-page-header">
        <div>
            <h1 class="sp-page-title">Examination Results</h1>

            <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="Dashboard.aspx">Dashboard</a>
                    </li>
                    <li class="breadcrumb-item active">Results</li>
                </ol>
            </nav>
        </div>
    </div>

    <div class="sp-content">

        <div class="card">

            <div class="card-header">
                <span>
                    <i class="bi bi-trophy text-primary me-2"></i>
                    Published Results
                </span>
            </div>

            <div class="card-body p-0">

                <div class="table-responsive">

                    <asp:GridView ID="gvResults" runat="server"
                        AutoGenerateColumns="False"
                        CssClass="table table-hover align-middle mb-0"
                        GridLines="None"
                        Width="100%"
                        EmptyDataText="No published examination results available.">

                        <Columns>

                            <asp:BoundField DataField="ExamName"
                                HeaderText="Exam Name" />

                            <asp:BoundField DataField="Subject"
                                HeaderText="Subject" />

                            <asp:BoundField DataField="TotalMarks"
                                HeaderText="Total Marks" />

                            <asp:BoundField DataField="ObtainedMarks"
                                HeaderText="Obtained Marks" />

                            <asp:TemplateField HeaderText="Result Status">
                                <ItemTemplate>
                                    <span class="badge-sp success">
                                        <%# Eval("ResultStatus") %>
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