<%@ Page Title="" Language="C#" MasterPageFile="~/Faculty/Faculty.Master" AutoEventWireup="true" CodeBehind="Subjects.aspx.cs" Inherits="Secure_Paper_Evalution_System.Faculty.Subjects" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    My Subjects
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    My Subjects
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb mb-0">
            <li class="breadcrumb-item">
                <asp:HyperLink ID="lnkDashboard" runat="server"
                    NavigateUrl="~/Faculty/Dashboard.aspx">
                    Dashboard
                </asp:HyperLink>
            </li>
            <li class="breadcrumb-item active">My Subjects</li>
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

                <div class="col-md-6 col-lg-4 mb-4">

                    <div class="card h-100">

                        <div class="card-body d-flex flex-column justify-content-between">

                            <div>

                                <div class="d-flex justify-content-between align-items-center mb-3">

                                    <span class="badge-sp primary">
                                        <%# Eval("SubjectCode") %>
                                    </span>

                                    <span class="badge-sp secondary">
                                        <%# Eval("Semester") %>
                                    </span>

                                </div>

                                <h5 class="fw-bold mb-1">
                                    <%# Eval("SubjectName") %>
                                </h5>

                                <p class="text-muted small mb-3">
                                    Department:
                                    <strong>
                                        <%# Eval("Department") %>
                                    </strong>
                                </p>

                            </div>

                            <div class="pt-3 border-top d-flex flex-wrap gap-2">

                                <asp:HyperLink ID="lnkQuiz" runat="server"
                                    NavigateUrl='<%# Eval("SubjectCode", "~/Faculty/Upload_Quiz.aspx?subject={0}") %>'
                                    CssClass="btn btn-sm btn-sp-primary">

                                    <i class="bi bi-patch-question"></i>
                                    Quiz

                                </asp:HyperLink>

                                <asp:HyperLink ID="lnkTheory" runat="server"
                                    NavigateUrl='<%# Eval("SubjectCode", "~/Faculty/Upload_Theory.aspx?subject={0}") %>'
                                    CssClass="btn btn-sm btn-sp-secondary">

                                    <i class="bi bi-file-earmark-pdf"></i>
                                    Theory

                                </asp:HyperLink>

                                <asp:HyperLink ID="lnkPractical" runat="server"
                                    NavigateUrl='<%# Eval("SubjectCode", "~/Faculty/Upload_Practical.aspx?subject={0}") %>'
                                    CssClass="btn btn-sm btn-sp-outline">

                                    <i class="bi bi-code-square"></i>
                                    Practical

                                </asp:HyperLink>

                            </div>

                        </div>

                    </div>

                </div>

            </ItemTemplate>

        </asp:DataList>

    </div>

    <asp:Label ID="lblNoSubjects" runat="server"
        Text="No assigned subjects found."
        CssClass="text-muted text-center d-block mt-3">
    </asp:Label>

</asp:Content>