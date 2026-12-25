<%@ Page Title="" Language="C#" MasterPageFile="~/Evalutor/Evalutor.Master" AutoEventWireup="true" CodeBehind="Subjects.aspx.cs" Inherits="Secure_Paper_Evalution_System.Evalutor.Subjects" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Assigned Subjects
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
    <style>
        .eval-subject-card {
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            transition: transform 0.2s ease, box-shadow 0.2s ease, border-color 0.2s ease;
            background: #ffffff;
        }
        .eval-subject-card:hover {
            transform: translateY(-4px);
            border-color: #4f46e5;
            box-shadow: 0 10px 24px rgba(15, 23, 42, 0.08);
        }
        .eval-subject-icon {
            width: 44px;
            height: 44px;
            border-radius: 12px;
            background: #eef2ff;
            color: #4f46e5;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 1.25rem;
            flex-shrink: 0;
        }
        .eval-subject-title {
            font-size: 1.08rem;
            line-height: 1.35;
            color: #0f172a;
        }
    </style>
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
    <div class="card border-0 bg-transparent shadow-none">

        <asp:DataList ID="dlSubjects" runat="server"
            RepeatColumns="3"
            RepeatDirection="Horizontal"
            CellPadding="0"
            CssClass="w-100"
            ItemStyle-Width="33.33%"
            ItemStyle-VerticalAlign="Top">

            <ItemTemplate>

                <div class="p-2 h-100">

                    <div class="card eval-subject-card h-100">

                        <div class="card-body d-flex flex-column justify-content-between p-4">

                            <div>

                                <div class="d-flex align-items-center justify-content-between gap-2 mb-3">
                                    <div class="eval-subject-icon">
                                        <i class="bi bi-journal-bookmark-fill"></i>
                                    </div>

                                    <span class="badge-sp primary">
                                        <%# Eval("SubjectCode") %>
                                    </span>
                                </div>

                                <h5 class="fw-bold eval-subject-title mb-2">
                                    <%# Eval("SubjectName") %>
                                </h5>

                                <div class="d-flex flex-wrap gap-2 mb-3">
                                    <span class="badge-sp secondary">
                                        <i class="bi bi-building me-1"></i>
                                        <%# Eval("Department") %>
                                    </span>
                                    <span class="badge bg-light text-dark border rounded-pill px-2 py-1 small">
                                        <i class="bi bi-layers me-1 text-primary"></i>
                                        <%# Eval("Semester") %>
                                    </span>
                                </div>

                            </div>

                            <div class="pt-3 border-top">
                                <asp:HyperLink ID="lnkAnswerSheets" runat="server"
                                    NavigateUrl='<%# "~/Evalutor/Answer_Sheets.aspx?Subject=" + Server.UrlEncode(Eval("SubjectName").ToString()) %>'
                                    CssClass="btn btn-sm btn-sp-primary w-100 py-2">

                                    <i class="bi bi-files me-1"></i>
                                    View Answer Sheets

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
        CssClass="alert alert-light border text-muted text-center d-block mt-3"
        Visible="false">
    </asp:Label>

</asp:Content>