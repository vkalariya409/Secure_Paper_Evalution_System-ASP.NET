<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Manage_Student.aspx.cs" Inherits="Secure_Paper_Evalution_System.Admin.Manage_Student" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Manage Students - SecurePaper Admin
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
    Manage Students
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <li class="breadcrumb-item">
        <a href="Dashboard.aspx">Dashboard</a>
    </li>
    <li class="breadcrumb-item active">Manage Students</li>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
    <asp:Button ID="btnAddStudent" runat="server"
        Text="Add Student"
        CssClass="btn btn-sp-primary"
        CausesValidation="false"
        OnClick="btnAddStudent_Click" />
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Registered Students -->
    <div class="card">

        <div class="card-header flex-wrap gap-2">
            <span>
                <i class="bi bi-mortarboard text-primary me-2"></i>
                Registered Students
            </span>
        </div>

        <div class="card-body p-0">
            <div class="table-responsive">

                <asp:GridView ID="gvStudents" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-hover align-middle mb-0"
                    GridLines="None"
                    DataKeyNames="U_Id"
                    EmptyDataText="No students found."
                    ShowHeaderWhenEmpty="true" OnRowCommand="gvStudents_RowCommand">

                    <Columns>

                        <asp:BoundField DataField="U_Id"
                            HeaderText="Student ID" />

                        <asp:BoundField DataField="FullName"
                            HeaderText="Student Name" />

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

                                    <asp:LinkButton ID="btnEditStudent" runat="server"
                                        CssClass="sp-action-btn edit"
                                        ToolTip="Edit"
                                        CommandName="EditStudent"
                                        CommandArgument='<%# Eval("U_Id") %>'
                                        CausesValidation="false">
                                        <i class="bi bi-pencil"></i>
                                    </asp:LinkButton>

                                    <asp:LinkButton ID="btnDeleteStudent" runat="server"
                                        CssClass="sp-action-btn delete"
                                        ToolTip="Delete"
                                        CommandName="DeleteStudent"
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


    <!-- Pop-up Modal for Add / Edit Student -->
    <div id="studentModal" runat="server" class="modal custom-modal-backdrop" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">

                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="bi bi-mortarboard text-primary me-2"></i>
                        <asp:Label ID="lblStudentFormTitle" runat="server" Text="Add Student"></asp:Label>
                    </h5>
                    <asp:LinkButton ID="btnCloseModal" runat="server" CssClass="btn-close" CausesValidation="False" OnClick="btnCancelStudent_Click"></asp:LinkButton>
                </div>

                <div class="modal-body">

                    <div class="mb-3">
                        <asp:Label ID="lblStudentName" runat="server"
                            Text="Full Name"
                            CssClass="form-label fw-semibold small">
                        </asp:Label>

                        <asp:TextBox ID="txtStudentName" runat="server"
                            CssClass="form-control"
                            placeholder="Student full name">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvStudentName" runat="server"
                            ControlToValidate="txtStudentName"
                            ErrorMessage="Full Name is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="Student">
                        </asp:RequiredFieldValidator>
                    </div>

                    <div class="mb-3">
                        <asp:Label ID="lblStudentEmail" runat="server"
                            Text="Email Address"
                            CssClass="form-label fw-semibold small">
                        </asp:Label>

                        <asp:TextBox ID="txtStudentEmail" runat="server"
                            TextMode="Email"
                            CssClass="form-control"
                            placeholder="student@university.edu">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvStudentEmail" runat="server"
                            ControlToValidate="txtStudentEmail"
                            ErrorMessage="Email Address is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="Student">
                        </asp:RequiredFieldValidator>
                    </div>

                    <div class="mb-3">
                        <asp:Label ID="lblStudentPassword" runat="server"
                            Text="Password"
                            CssClass="form-label fw-semibold small">
                        </asp:Label>

                        <asp:TextBox ID="txtStudentPassword" runat="server"
                            CssClass="form-control"
                            placeholder="Enter password">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvStudentPassword" runat="server"
                            ControlToValidate="txtStudentPassword"
                            ErrorMessage="Password is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="Student">
                        </asp:RequiredFieldValidator>
                    </div>

                </div>

                <div class="modal-footer">
                    <asp:Button ID="btnCancelStudent" runat="server"
                        Text="Cancel"
                        CssClass="btn btn-sp-secondary"
                        CausesValidation="false"
                        OnClick="btnCancelStudent_Click" />

                    <asp:Button ID="btnSaveStudent" runat="server"
                        Text="Save Student"
                        CssClass="btn btn-sp-primary"
                        ValidationGroup="Student"
                        OnClick="btnSaveStudent_Click" />
                </div>

            </div>
        </div>
    </div>

</asp:Content>