<%@ Page Title="" Language="C#" MasterPageFile="~/Evalutor/Evalutor.Master" AutoEventWireup="true" CodeBehind="Subjects.aspx.cs" Inherits="Secure_Paper_Evalution_System.Evalutor.Subjects" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Assigned Subjects
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Assigned Subjects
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
            <li class="breadcrumb-item active">Subjects</li>
        </ol>
    </nav>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Assigned Subjects -->
    <div class="row g-4">

        <asp:DataList ID="dlSubjects" runat="server"
            RepeatLayout="Flow"
            CssClass="w-100">

            <ItemTemplate>

                <div class="col-md-6 col-lg-4 mb-4 d-inline-block align-top">

                    <div class="card h-100">

                        <div class="card-body d-flex flex-column justify-content-between">

                            <div>

                                <div class="d-flex justify-content-between align-items-center mb-2">

                                    <span class="badge-sp primary">
                                        <%# Eval("SubjectCode") %>
                                    </span>

                                    <span class="badge-sp secondary">
                                        <%# Eval("Department") %>
                                    </span>

                                </div>

                                <h5 class="fw-bold mb-1">
                                    <%# Eval("SubjectName") %>
                                </h5>

                                <p class="text-muted small mb-3">
                                    Semester:
                                    <%# Eval("Semester") %>
                                </p>

                            </div>

                            <asp:HyperLink ID="lnkAnswerSheets" runat="server"
                                NavigateUrl='<%# "~/Evalutor/Answer_Sheets.aspx?Subject=" + Server.UrlEncode(Eval("SubjectName").ToString()) %>'
                                CssClass="btn btn-sm btn-sp-primary w-100">

                                View Answer Sheets

                            </asp:HyperLink>

                        </div>

                    </div>

                </div>

            </ItemTemplate>

        </asp:DataList>

    </div>

    <asp:Label ID="lblNoSubjects" runat="server"
        Text="No assigned subjects found."
        CssClass="text-muted text-center d-block mt-3"
        Visible="false">
    </asp:Label>

</asp:Content>