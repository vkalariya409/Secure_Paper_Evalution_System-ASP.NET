<%@ Page Title="" Language="C#" MasterPageFile="~/Faculty/Faculty.Master" AutoEventWireup="true" CodeBehind="Exam_History.aspx.cs" Inherits="Secure_Paper_Evalution_System.Faculty.Exam_History" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Exam History
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Exam History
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
            <li class="breadcrumb-item active">Exam History</li>
        </ol>
    </nav>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Previously Uploaded Papers -->
    <div class="card">

        <div class="card-header">
            <span>
                <i class="bi bi-clock-history text-primary me-2"></i>
                Previously Uploaded Papers &amp; Approval Status
            </span>
        </div>

        <div class="card-body p-0">

            <div class="table-responsive">

                <asp:GridView ID="gvExamHistory" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-hover align-middle mb-0"
                    GridLines="None"
                    DataKeyNames="PaperID"
                    EmptyDataText="No uploaded paper history found.">

                    <Columns>

                        <asp:BoundField DataField="PaperName"
                            HeaderText="Paper Name" />

                        <asp:TemplateField HeaderText="Subject">
                            <ItemTemplate>
                                <span class="badge-sp primary">
                                    <%# Eval("Subject") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="ExamType"
                            HeaderText="Exam Type" />

                        <asp:BoundField DataField="UploadDate"
                            HeaderText="Upload Date" />

                        <asp:TemplateField HeaderText="Exam Schedule">
                            <ItemTemplate>
                                <span class="small text-muted">
                                    <%# Eval("ExamDate") %> (<%# Eval("StartTime") %> - <%# Eval("EndTime") %>)
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Encrypted File / Mode">
                            <ItemTemplate>
                                <code>
                                    <%# Eval("FilePath") %>
                                </code>
                                <span class="badge bg-secondary ms-1">
                                    <%# Eval("EncryptionStatus") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Approval Status">
                            <ItemTemplate>

                                <asp:Label ID="lblApprovalStatus" runat="server"
                                    Text='<%# Eval("ApprovalStatus") %>'
                                    CssClass='<%# Eval("ApprovalStatus").ToString() == "Approved" ? "badge-sp success" : Eval("ApprovalStatus").ToString() == "Rejected" ? "badge-sp danger" : "badge-sp warning" %>'>
                                </asp:Label>

                            </ItemTemplate>
                        </asp:TemplateField>

                    </Columns>

                    <EmptyDataRowStyle CssClass="text-center text-muted py-4" />

                </asp:GridView>

            </div>

        </div>

    </div>

</asp:Content>