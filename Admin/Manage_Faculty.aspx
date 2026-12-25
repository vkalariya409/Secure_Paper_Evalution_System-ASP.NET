<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Manage_Faculty.aspx.cs" Inherits="Secure_Paper_Evalution_System.Admin.Manage_Faculty" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Manage Faculty - SecurePaper Admin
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
    Manage Faculty
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <li class="breadcrumb-item">
        <a href="Dashboard.aspx">Dashboard</a>
    </li>
    <li class="breadcrumb-item active">Manage Faculty</li>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
    <asp:Button ID="btnAddFaculty" runat="server"
        Text="Add Faculty"
        CssClass="btn btn-sp-primary"
        CausesValidation="false"
        OnClick="btnAddFaculty_Click" />
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Faculty Directory -->
    <div class="card">

        <div class="card-header flex-wrap gap-2">
            <span>
                <i class="bi bi-person-badge text-primary me-2"></i>
                Faculty Directory
            </span>
        </div>

        <div class="card-body p-0">
            <div class="table-responsive">

                <asp:GridView ID="gvFaculty" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-hover align-middle mb-0"
                    GridLines="None"
                    DataKeyNames="U_Id"
                    EmptyDataText="No faculty members found."
                    ShowHeaderWhenEmpty="true" OnRowCommand="gvFaculty_RowCommand">

                    <Columns>

                        <asp:BoundField DataField="U_Id"
                            HeaderText="Faculty ID" />

                        <asp:BoundField DataField="FullName"
                            HeaderText="Faculty Name" />

                        <asp:BoundField DataField="Email"
                            HeaderText="Email" />

                        <asp:TemplateField HeaderText="Role">
                            <ItemTemplate>
                                <span class="badge-sp primary">
                                    <%# Eval("Role") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Actions">
                            <ItemStyle HorizontalAlign="Right" />

                            <ItemTemplate>
                                <div class="d-inline-flex gap-1">

                                    <asp:LinkButton ID="btnEditFaculty" runat="server"
                                        CssClass="sp-action-btn edit"
                                        ToolTip="Edit"
                                        CommandName="EditFaculty"
                                        CommandArgument='<%# Eval("U_Id") %>'
                                        CausesValidation="false">
                                        <i class="bi bi-pencil"></i>
                                    </asp:LinkButton>

                                    <asp:LinkButton ID="btnDeleteFaculty" runat="server"
                                        CssClass="sp-action-btn delete"
                                        ToolTip="Delete"
                                        CommandName="DeleteFaculty"
                                        CommandArgument='<%# Eval("U_Id") %>'
                                        CausesValidation="false">
                                        <i class="bi bi-trash"></i>
                                    </asp:LinkButton>

                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>

                    </Columns>

                </asp:GridView>

            </div>
        </div>
    </div>


    <!-- Pop-up Modal for Add / Edit Faculty -->
    <div id="facultyModal" runat="server" class="modal custom-modal-backdrop" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">

                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="bi bi-person-badge text-primary me-2"></i>
                        <asp:Label ID="lblFacultyFormTitle" runat="server" Text="Add Faculty"></asp:Label>
                    </h5>
                    <asp:LinkButton ID="btnCloseModal" runat="server" CssClass="btn-close" CausesValidation="False" OnClick="btnCancelFaculty_Click"></asp:LinkButton>
                </div>

                <div class="modal-body">

                    <div class="mb-3">
                        <asp:Label ID="lblFacultyName" runat="server"
                            Text="Full Name"
                            CssClass="form-label fw-semibold small">
                        </asp:Label>

                        <asp:TextBox ID="txtFacultyName" runat="server"
                            CssClass="form-control"
                            placeholder="Faculty full name">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvFacultyName" runat="server"
                            ControlToValidate="txtFacultyName"
                            ErrorMessage="Full Name is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="Faculty">
                        </asp:RequiredFieldValidator>
                    </div>

                    <div class="mb-3">
                        <asp:Label ID="lblEmail" runat="server"
                            Text="Email Address"
                            CssClass="form-label fw-semibold small">
                        </asp:Label>

                        <asp:TextBox ID="txtEmail" runat="server"
                            TextMode="Email"
                            CssClass="form-control"
                            placeholder="faculty@university.edu">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                            ControlToValidate="txtEmail"
                            ErrorMessage="Email Address is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="Faculty">
                        </asp:RequiredFieldValidator>
                    </div>

                    <div class="mb-3">
                        <asp:Label ID="lblPassword" runat="server"
                            Text="Password"
                            CssClass="form-label fw-semibold small">
                        </asp:Label>

                        <asp:TextBox ID="txtPassword" runat="server"
                            CssClass="form-control"
                            placeholder="Enter password">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                            ControlToValidate="txtPassword"
                            ErrorMessage="Password is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="Faculty">
                        </asp:RequiredFieldValidator>
                    </div>

                </div>

                <div class="modal-footer">
                    <asp:Button ID="btnCancelFaculty" runat="server"
                        Text="Cancel"
                        CssClass="btn btn-sp-secondary"
                        CausesValidation="false"
                        OnClick="btnCancelFaculty_Click" />

                    <asp:Button ID="btnSaveFaculty" runat="server"
                        Text="Save Faculty"
                        CssClass="btn btn-sp-primary"
                        ValidationGroup="Faculty"
                        OnClick="btnSaveFaculty_Click" />
                </div>

            </div>
        </div>
    </div>

</asp:Content>