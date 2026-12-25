<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Manage_Evalutor.aspx.cs" Inherits="Secure_Paper_Evalution_System.Admin.Manage_Evalutor" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Manage Evaluators - SecurePaper Admin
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
    Manage Evaluators
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <li class="breadcrumb-item">
        <a href="Dashboard.aspx">Dashboard</a>
    </li>
    <li class="breadcrumb-item active">Manage Evaluators</li>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
    <asp:Button ID="btnAddEvaluator"
        runat="server"
        Text="Add Evaluator"
        CssClass="btn btn-sp-primary"
        CausesValidation="False"
        OnClick="btnAddEvaluator_Click" />
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Registered Evaluators -->
    <div class="card">

        <div class="card-header flex-wrap gap-2">
            <span>
                <i class="bi bi-pencil-square text-primary me-2"></i>
                Registered Evaluators
            </span>
        </div>

        <div class="card-body p-0">
            <div class="table-responsive">

                <asp:GridView ID="gvEvaluators"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-hover align-middle mb-0"
                    GridLines="None"
                    DataKeyNames="U_Id"
                    EmptyDataText="No evaluators found."
                    ShowHeaderWhenEmpty="True"
                    OnRowCommand="gvEvaluators_RowCommand">

                    <Columns>

                        <asp:BoundField
                            DataField="U_Id"
                            HeaderText="Evaluator ID" />

                        <asp:BoundField
                            DataField="FullName"
                            HeaderText="Name" />

                        <asp:BoundField
                            DataField="Email"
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

                                    <asp:LinkButton ID="btnEdit"
                                        runat="server"
                                        CssClass="sp-action-btn edit"
                                        CommandName="EditEvaluator"
                                        CommandArgument='<%# Eval("U_Id") %>'
                                        ToolTip="Edit"
                                        CausesValidation="False">
                                        <i class="bi bi-pencil"></i>
                                    </asp:LinkButton>

                                    <asp:LinkButton ID="btnDelete"
                                        runat="server"
                                        CssClass="sp-action-btn delete"
                                        CommandName="DeleteEvaluator"
                                        CommandArgument='<%# Eval("U_Id") %>'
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


    <!-- Pop-up Modal for Add / Edit Evaluator -->
    <div id="evaluatorModal" runat="server" class="modal custom-modal-backdrop" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">

                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="bi bi-pencil-square text-primary me-2"></i>
                        <asp:Label ID="lblEvaluatorFormTitle"
                            runat="server"
                            Text="Add Evaluator">
                        </asp:Label>
                    </h5>
                    <asp:LinkButton ID="btnCloseModal" runat="server" CssClass="btn-close" CausesValidation="False" OnClick="btnCancel_Click"></asp:LinkButton>
                </div>

                <div class="modal-body">

                    <!-- Full Name -->
                    <div class="mb-3">
                        <asp:Label ID="lblFullName"
                            runat="server"
                            Text="Full Name"
                            AssociatedControlID="txtFullName"
                            CssClass="form-label fw-semibold small">
                        </asp:Label>

                        <asp:TextBox ID="txtFullName"
                            runat="server"
                            CssClass="form-control"
                            placeholder="Evaluator full name"
                            MaxLength="100">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvFullName"
                            runat="server"
                            ControlToValidate="txtFullName"
                            ErrorMessage="Full name is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="Evaluator">
                        </asp:RequiredFieldValidator>
                    </div>

                    <!-- Email Address -->
                    <div class="mb-3">
                        <asp:Label ID="lblEmail"
                            runat="server"
                            Text="Email Address"
                            AssociatedControlID="txtEmail"
                            CssClass="form-label fw-semibold small">
                        </asp:Label>

                        <asp:TextBox ID="txtEmail"
                            runat="server"
                            TextMode="Email"
                            CssClass="form-control"
                            placeholder="evaluator@university.edu"
                            MaxLength="150">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvEmail"
                            runat="server"
                            ControlToValidate="txtEmail"
                            ErrorMessage="Email address is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="Evaluator">
                        </asp:RequiredFieldValidator>
                    </div>

                    <!-- Password -->
                    <div class="mb-3">
                        <asp:Label ID="lblPassword"
                            runat="server"
                            Text="Password"
                            AssociatedControlID="txtPassword"
                            CssClass="form-label fw-semibold small">
                        </asp:Label>

                        <asp:TextBox ID="txtPassword"
                            runat="server"
                            CssClass="form-control"
                            placeholder="Enter password"
                            MaxLength="100">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvPassword"
                            runat="server"
                            ControlToValidate="txtPassword"
                            ErrorMessage="Password is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="Evaluator">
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

                    <asp:Button ID="btnSaveEvaluator"
                        runat="server"
                        Text="Save Evaluator"
                        CssClass="btn btn-sp-primary"
                        ValidationGroup="Evaluator"
                        OnClick="btnSaveEvaluator_Click" />
                </div>

            </div>
        </div>
    </div>

</asp:Content>