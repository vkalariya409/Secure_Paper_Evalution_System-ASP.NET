<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Manage_Departments.aspx.cs" Inherits="Secure_Paper_Evalution_System.Admin.Manage_Departments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Manage Departments - SecurePaper Admin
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
    Manage Departments
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <li class="breadcrumb-item">
        <a href="Dashboard.aspx">Dashboard</a>
    </li>
    <li class="breadcrumb-item active">Manage Departments</li>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
    <asp:Button ID="btnAddDepartment"
        runat="server"
        Text="Add Department"
        CssClass="btn btn-sp-primary"
        CausesValidation="False"
        OnClick="btnAddDepartment_Click" />
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Departments List -->
    <div class="card">

        <div class="card-header">
            <span>
                <i class="bi bi-building text-primary me-2"></i>
                Departments List
            </span>
        </div>

        <div class="card-body p-0">
            <div class="table-responsive">

                <asp:GridView ID="gvDepartments"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-hover align-middle mb-0"
                    GridLines="None"
                    DataKeyNames="DepartmentID"
                    EmptyDataText="No departments found."
                    ShowHeaderWhenEmpty="True"
                    OnRowCommand="gvDepartments_RowCommand">

                    <Columns>

                        <asp:TemplateField HeaderText="Dept Code">
                            <ItemTemplate>
                                <asp:Label ID="lblDepartmentCode"
                                    runat="server"
                                    Text='<%# Eval("DepartmentCode") %>'
                                    CssClass="badge-sp primary">
                                </asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField
                            DataField="DepartmentName"
                            HeaderText="Department Name" />

                        <asp:BoundField
                            DataField="HeadOfDepartment"
                            HeaderText="Head of Department" />

                        <asp:TemplateField HeaderText="Actions">
                            <ItemStyle HorizontalAlign="Right" />
                            <ItemTemplate>
                                <div class="d-inline-flex gap-1">
                                    <asp:LinkButton ID="btnEdit"
                                        runat="server"
                                        CssClass="sp-action-btn edit"
                                        CommandName="EditDepartment"
                                        CommandArgument='<%# Eval("DepartmentID") %>'
                                        ToolTip="Edit"
                                        CausesValidation="False">
                                        <i class="bi bi-pencil"></i>
                                    </asp:LinkButton>

                                    <asp:LinkButton ID="btnDelete"
                                        runat="server"
                                        CssClass="sp-action-btn delete"
                                        CommandName="DeleteDepartment"
                                        CommandArgument='<%# Eval("DepartmentID") %>'
                                        ToolTip="Delete"
                                        CausesValidation="False">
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


    <!-- Pop-up Modal for Add / Edit Department -->
    <div id="deptModal" runat="server" class="modal custom-modal-backdrop" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">

                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="bi bi-building text-primary me-2"></i>
                        <asp:Label ID="lblFormTitle" runat="server" Text="Add Department"></asp:Label>
                    </h5>
                    <asp:LinkButton ID="btnCloseModal" runat="server" CssClass="btn-close" CausesValidation="False" OnClick="btnCancel_Click"></asp:LinkButton>
                </div>

                <div class="modal-body">

                    <!-- Department Code -->
                    <div class="mb-3">
                        <asp:Label ID="lblDepartmentCode"
                            runat="server"
                            Text="Department Code"
                            AssociatedControlID="txtDepartmentCode"
                            CssClass="form-label fw-semibold small">
                        </asp:Label>

                        <asp:TextBox ID="txtDepartmentCode"
                            runat="server"
                            CssClass="form-control"
                            placeholder="e.g. BCA"
                            MaxLength="20">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvDepartmentCode"
                            runat="server"
                            ControlToValidate="txtDepartmentCode"
                            ErrorMessage="Department code is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="Department">
                        </asp:RequiredFieldValidator>
                    </div>

                    <!-- Department Name -->
                    <div class="mb-3">
                        <asp:Label ID="lblDepartmentName"
                            runat="server"
                            Text="Department Name"
                            AssociatedControlID="txtDepartmentName"
                            CssClass="form-label fw-semibold small">
                        </asp:Label>

                        <asp:TextBox ID="txtDepartmentName"
                            runat="server"
                            CssClass="form-control"
                            placeholder="Bachelor of Computer Applications"
                            MaxLength="150">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvDepartmentName"
                            runat="server"
                            ControlToValidate="txtDepartmentName"
                            ErrorMessage="Department name is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="Department">
                        </asp:RequiredFieldValidator>
                    </div>

                    <!-- Head of Department -->
                    <div class="mb-3">
                        <asp:Label ID="lblHeadOfDepartment"
                            runat="server"
                            Text="Head of Department"
                            AssociatedControlID="txtHeadOfDepartment"
                            CssClass="form-label fw-semibold small">
                        </asp:Label>

                        <asp:TextBox ID="txtHeadOfDepartment"
                            runat="server"
                            CssClass="form-control"
                            placeholder="Enter Head of Department"
                            MaxLength="100">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvHeadOfDepartment"
                            runat="server"
                            ControlToValidate="txtHeadOfDepartment"
                            ErrorMessage="Head of Department is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="Department">
                        </asp:RequiredFieldValidator>
                    </div>

                </div>

                <div class="modal-footer">
                    <asp:Button ID="btnCancel"
                        runat="server"
                        Text="Cancel"
                        CssClass="btn btn-sp-secondary"
                        CausesValidation="False"
                        OnClick="btnCancel_Click" />

                    <asp:Button ID="btnSaveDepartment"
                        runat="server"
                        Text="Save Department"
                        CssClass="btn btn-sp-primary"
                        ValidationGroup="Department"
                        OnClick="btnSaveDepartment_Click" />
                </div>

            </div>
        </div>
    </div>

</asp:Content>