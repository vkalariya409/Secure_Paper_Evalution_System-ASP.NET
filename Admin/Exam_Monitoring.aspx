
<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Exam_Monitoring.aspx.cs" Inherits="Secure_Paper_Evalution_System.Admin.Exam_Monitoring" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Exam Monitoring - SecurePaper Admin
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
    <meta http-equiv="refresh" content="10" />
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Exam Monitoring
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    Exam Monitoring
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
    <asp:Button ID="btnRefresh"
        runat="server"
        Text="Refresh"
        CssClass="btn btn-sp-secondary btn-sm"
        CausesValidation="False"
        OnClick="btnRefresh_Click" />
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Live Tab-Switching Violation Notification Banner -->
    <asp:Panel ID="pnlViolationAlert" runat="server" Visible="false" CssClass="alert alert-danger d-flex align-items-start gap-2 mb-3">
        <i class="bi bi-exclamation-triangle-fill fs-5 mt-1"></i>
        <div>
            <strong>Tab-Switch Violation Alert!</strong>
            <div>
                <asp:Label ID="lblViolationMessage" runat="server"></asp:Label>
            </div>
        </div>
    </asp:Panel>

<%--     Active and Recent Examination Sessions --%>

    <div class="card">

        <div class="card-header">

            <span>
                <i class="bi bi-broadcast text-primary me-2"></i>
                Active &amp; Recent Examination Sessions
            </span>

        </div>

        <div class="card-body p-0">

            <div class="table-responsive">

                <asp:GridView ID="gvExamMonitoring"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-hover align-middle mb-0"
                    GridLines="None"
                    EmptyDataText="No examination sessions found."
                    ShowHeaderWhenEmpty="True">

                    <Columns>

                      <%--   Exam Name --%>
                        <asp:BoundField
                            DataField="ExamName"
                            HeaderText="Exam Name" />

<%--                         Total Students --%>
                        <asp:BoundField
                            DataField="TotalStudents"
                            HeaderText="Total Students" />

                      <%--   Active Students --%>
                        <asp:TemplateField HeaderText="Active Students">

                            <ItemTemplate>

                                <asp:Label ID="lblActiveStudents"
                                    runat="server"
                                    Text='<%# Eval("ActiveStudents") %>'
                                    CssClass="badge-sp primary">
                                </asp:Label>

                            </ItemTemplate>

                        </asp:TemplateField>

                       <%--  Completed Students --%>
                        <asp:BoundField
                            DataField="CompletedStudents"
                            HeaderText="Completed Students" />

                      <%--   Tab Change Violations --%>
                        <asp:TemplateField HeaderText="Tab Change Violations">

                            <ItemTemplate>

                                <asp:Label ID="lblViolations"
                                    runat="server"
                                    Text='<%# Eval("Violations") %>'
                                    CssClass='<%# Convert.ToInt32(Eval("Violations")) > 0 ? "badge-sp danger" : "badge-sp success" %>'>
                                </asp:Label>

                            </ItemTemplate>

                        </asp:TemplateField>

                       <%--  Exam Status --%>
                        <asp:TemplateField HeaderText="Exam Status">

                            <ItemTemplate>

                                <asp:Label ID="lblExamStatus"
                                    runat="server"
                                    Text='<%# Eval("Status") %>'
                                    CssClass='<%# Eval("Status").ToString() == "Live" ? "badge-sp warning" : "badge-sp success" %>'>
                                </asp:Label>

                            </ItemTemplate>

                        </asp:TemplateField>

                    </Columns>

                </asp:GridView>

            </div>

        </div>

    </div>

</asp:Content>
