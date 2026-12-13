<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Paper_Approval.aspx.cs" Inherits="Secure_Paper_Evalution_System.Admin.Paper_Approval" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Paper Approval - SecurePaper Admin
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
    <style>
        .custom-modal-backdrop {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            z-index: 1050;
            display: none;
        }
        .custom-modal-backdrop.show-modal {
            display: block !important;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Paper Approval
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <li class="breadcrumb-item">
        <a href="Dashboard.aspx">Dashboard</a>
    </li>
    <li class="breadcrumb-item active">Paper Approval</li>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Submitted Question Papers -->
    <div class="card">

        <div class="card-header flex-wrap gap-2">

            <span>
                <i class="bi bi-file-earmark-check text-primary me-2"></i>
                Submitted Question Papers
            </span>

            <asp:DropDownList ID="ddlApprovalFilter" runat="server"
                CssClass="form-select form-select-sm"
                Style="max-width: 180px;"
                AutoPostBack="true"
                OnSelectedIndexChanged="ddlApprovalFilter_SelectedIndexChanged">

                <asp:ListItem Text="All Status" Value="" />
                <asp:ListItem Text="Pending" Value="Pending" />
                <asp:ListItem Text="Approved" Value="Approved" />
                <asp:ListItem Text="Rejected" Value="Rejected" />

            </asp:DropDownList>

        </div>

        <div class="card-body p-0">

            <div class="table-responsive">

                <asp:GridView ID="gvPaperApproval" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-hover align-middle mb-0"
                    GridLines="None"
                    DataKeyNames="PaperID"
                    EmptyDataText="No submitted question papers found."
                    ShowHeaderWhenEmpty="true"
                    OnRowCommand="gvPaperApproval_RowCommand">

                    <Columns>

                        <asp:BoundField DataField="PaperName"
                            HeaderText="Paper Name" />

                        <asp:BoundField DataField="FacultyName"
                            HeaderText="Faculty Name" />

                        <asp:BoundField DataField="Subject"
                            HeaderText="Subject" />

                        <asp:BoundField DataField="ExamType"
                            HeaderText="Exam Type" />

                        <asp:BoundField DataField="UploadDate"
                            HeaderText="Upload Date"
                            DataFormatString="{0:dd-MM-yyyy}" />

                        <asp:TemplateField HeaderText="Encryption Status">
                            <ItemTemplate>
                                <span class="badge-sp success">
                                    <%# Eval("EncryptionStatus") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Approval Status">
                            <ItemTemplate>
                                <span class="badge-sp primary">
                                    <%# Eval("ApprovalStatus") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Actions">
                            <ItemStyle HorizontalAlign="Right" />

                            <ItemTemplate>

                                <div class="d-inline-flex gap-1">

                                    <asp:LinkButton ID="btnViewPaper" runat="server"
                                        CssClass="sp-action-btn edit"
                                        ToolTip="View Paper Details"
                                        CommandName="ViewPaper"
                                        CommandArgument='<%# Eval("PaperID") %>'
                                        CausesValidation="false">
                                        <i class="bi bi-eye"></i>
                                    </asp:LinkButton>

                                    <asp:LinkButton ID="btnApprovePaper" runat="server"
                                        CssClass="sp-action-btn edit"
                                        ToolTip="Approve Paper"
                                        CommandName="ApprovePaper"
                                        CommandArgument='<%# Eval("PaperID") %>'
                                        CausesValidation="false">
                                        <i class="bi bi-check-lg"></i>
                                    </asp:LinkButton>

                                    <asp:LinkButton ID="btnRejectPaper" runat="server"
                                        CssClass="sp-action-btn delete"
                                        ToolTip="Reject Paper"
                                        CommandName="RejectPaper"
                                        CommandArgument='<%# Eval("PaperID") %>'
                                        CausesValidation="false">
                                        <i class="bi bi-x-lg"></i>
                                    </asp:LinkButton>

                                </div>

                            </ItemTemplate>
                        </asp:TemplateField>

                    </Columns>

                </asp:GridView>

            </div>

        </div>

    </div>


    <!-- Pop-up Modal for Paper Details -->
    <div id="paperModal" runat="server" class="modal custom-modal-backdrop" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">

                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="bi bi-file-earmark-text text-primary me-2"></i>
                        Paper Details
                    </h5>
                    <asp:LinkButton ID="btnCloseModal" runat="server" CssClass="btn-close" CausesValidation="False" OnClick="btnCloseModal_Click"></asp:LinkButton>
                </div>

                <div class="modal-body">

                    <div class="row g-3">

                        <div class="col-md-6">
                            <asp:Label ID="lblPaperName" runat="server"
                                Text="Paper Name"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:TextBox ID="txtPaperName" runat="server"
                                CssClass="form-control"
                                ReadOnly="true">
                            </asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <asp:Label ID="lblFacultyName" runat="server"
                                Text="Faculty Name"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:TextBox ID="txtFacultyName" runat="server"
                                CssClass="form-control"
                                ReadOnly="true">
                            </asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <asp:Label ID="lblPaperSubject" runat="server"
                                Text="Subject"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:TextBox ID="txtPaperSubject" runat="server"
                                CssClass="form-control"
                                ReadOnly="true">
                            </asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <asp:Label ID="lblExamType" runat="server"
                                Text="Exam Type"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:TextBox ID="txtExamType" runat="server"
                                CssClass="form-control"
                                ReadOnly="true">
                            </asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <asp:Label ID="lblUploadDate" runat="server"
                                Text="Upload Date"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:TextBox ID="txtUploadDate" runat="server"
                                CssClass="form-control"
                                ReadOnly="true">
                            </asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <asp:Label ID="lblEncryptionStatus" runat="server"
                                Text="Encryption Status"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:TextBox ID="txtEncryptionStatus" runat="server"
                                CssClass="form-control"
                                ReadOnly="true">
                            </asp:TextBox>
                        </div>

                        <div class="col-md-6">
                            <asp:Label ID="lblApprovalStatus" runat="server"
                                Text="Approval Status"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:TextBox ID="txtApprovalStatus" runat="server"
                                CssClass="form-control"
                                ReadOnly="true">
                            </asp:TextBox>
                        </div>

                        <div class="col-md-6" id="divPaperFile" runat="server">
                            <asp:Label ID="lblQuestionPaperFile" runat="server"
                                Text="Question Paper File"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:LinkButton ID="btnDownloadPaper" runat="server"
                                CssClass="btn btn-sp-secondary d-block text-start"
                                CausesValidation="false"
                                OnClick="btnDownloadPaper_Click">
                                <i class="bi bi-file-earmark-pdf me-2"></i>
                                Decrypt &amp; View Question Paper
                            </asp:LinkButton>
                        </div>

                        <!-- Quiz Questions Preview (Fkt Quiz hoy tyare j dekhashe) -->
                        <div class="col-12 mt-3" id="divQuizPreview" runat="server" visible="false">
                            <label class="form-label fw-semibold small text-primary">
                                <i class="bi bi-list-check me-1"></i> Quiz Questions (Decrypted Preview for Admin Verification)
                            </label>
                            <div class="table-responsive border rounded">
                                <asp:GridView ID="gvQuizPreview" runat="server"
                                    AutoGenerateColumns="False"
                                    CssClass="table table-sm table-hover mb-0"
                                    GridLines="None">
                                    <Columns>
                                        <asp:BoundField DataField="QuestionNumber" HeaderText="Q.No" />
                                        <asp:BoundField DataField="QuestionStatement" HeaderText="Question" />
                                        <asp:BoundField DataField="CorrectAnswer" HeaderText="Ans" />
                                        <asp:BoundField DataField="Marks" HeaderText="Marks" />
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>

                    </div>

                </div>

                <div class="modal-footer">
                    <asp:Button ID="btnClose" runat="server"
                        Text="Close"
                        CssClass="btn btn-sp-secondary"
                        CausesValidation="false"
                        OnClick="btnCloseModal_Click" />

                    <asp:Button ID="btnReject" runat="server"
                        Text="Reject Paper"
                        CssClass="btn btn-danger"
                        CausesValidation="false"
                        OnClick="btnReject_Click" />

                    <asp:Button ID="btnApprove" runat="server"
                        Text="Approve Paper"
                        CssClass="btn btn-sp-primary"
                        CausesValidation="false"
                        OnClick="btnApprove_Click" />
                </div>

            </div>
        </div>
    </div>

</asp:Content>