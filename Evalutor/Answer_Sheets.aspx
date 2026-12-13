<%@ Page Title="" Language="C#" MasterPageFile="~/Evalutor/Evalutor.Master" AutoEventWireup="true" CodeBehind="Answer_Sheets.aspx.cs" Inherits="Secure_Paper_Evalution_System.Evalutor.Answer_Sheets" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Answer Sheets
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Answer Sheets
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb mb-0">
            <li class="breadcrumb-item">
                <asp:HyperLink ID="lnkDashboard" runat="server" NavigateUrl="~/Evalutor/Dashboard.aspx">
                    Dashboard
                </asp:HyperLink>
            </li>
            <li class="breadcrumb-item active">Answer Sheets</li>
        </ol>
    </nav>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Submitted Answer Scripts -->
    <div class="card">

        <div class="card-header">
            <span>
                <i class="bi bi-files text-primary me-2"></i>
                Submitted Answer Scripts
            </span>
        </div>

        <div class="card-body p-0">

            <div class="table-responsive">

                <asp:GridView ID="gvAnswerSheets" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-hover align-middle mb-0"
                    GridLines="None"
                    EmptyDataText="No answer sheets found."
                    DataKeyNames="AnswerSheetID"
                    OnRowEditing="gvAnswerSheets_RowEditing"
                    OnRowDeleting="gvAnswerSheets_RowDeleting">

                    <Columns>

                        <asp:BoundField DataField="StudentName"
                            HeaderText="Student Name" />

                        <asp:TemplateField HeaderText="Department">
                            <ItemTemplate>
                                <span class="badge-sp primary">
                                    <%# Eval("Department") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="Subject"
                            HeaderText="Subject" />

                        <asp:BoundField DataField="ExamName"
                            HeaderText="Exam Name" />

                        <asp:BoundField DataField="ExamType"
                            HeaderText="Exam Type" />

                        <asp:TemplateField HeaderText="Uploaded PDF">
                            <ItemTemplate>
                                <asp:HyperLink ID="lnkPDF" runat="server"
                                    NavigateUrl='<%# Eval("PdfPath") %>'
                                    Target="_blank"
                                    CssClass="text-danger text-decoration-none">

                                    <i class="bi bi-file-earmark-pdf me-1"></i>
                                    <%# Eval("PdfName") %>

                                </asp:HyperLink>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="View Evaluation">
                            <ItemTemplate>

                                <asp:HyperLink ID="lnkEvaluate" runat="server"
                                    NavigateUrl='<%# Eval("AnswerSheetID", "~/Evalutor/Paper_Evaluation.aspx?id={0}") %>'
                                    CssClass="btn btn-sm btn-sp-primary">

                                    <i class="bi bi-layout-split"></i>
                                    Evaluate

                                </asp:HyperLink>

                                <span class="badge-sp success ms-1">
                                    <%# Eval("Status") %>
                                </span>

                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Edit / Delete">
                            <ItemTemplate>

                                <div class="d-inline-flex gap-1">

                                    <asp:LinkButton ID="btnEdit" runat="server"
                                        CommandName="Edit"
                                        CommandArgument='<%# Eval("AnswerSheetID") %>'
                                        CssClass="sp-action-btn edit"
                                        ToolTip="Edit">

                                        <i class="bi bi-pencil"></i>

                                    </asp:LinkButton>

                                    <asp:LinkButton ID="btnDelete" runat="server"
                                        CommandName="Delete"
                                        CommandArgument='<%# Eval("AnswerSheetID") %>'
                                        CssClass="sp-action-btn delete"
                                        ToolTip="Delete"
                                        OnClientClick="return confirm('Are you sure you want to delete this answer sheet?');">

                                        <i class="bi bi-trash"></i>

                                    </asp:LinkButton>

                                </div>

                            </ItemTemplate>
                        </asp:TemplateField>

                    </Columns>

                    <EmptyDataRowStyle CssClass="text-center text-muted py-4" />

                </asp:GridView>

            </div>

        </div>

    </div>

</asp:Content>