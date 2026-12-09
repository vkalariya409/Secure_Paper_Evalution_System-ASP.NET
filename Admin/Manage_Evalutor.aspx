
<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Manage_Evalutor.aspx.cs" Inherits="Secure_Paper_Evalution_System.Admin.Manage_Evalutor" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Manage Evaluators - SecurePaper Admin
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Manage Evaluators
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    Manage Evaluators
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">

    <asp:Button ID="btnAddEvaluator"
        runat="server"
        Text="Add Evaluator"
        CssClass="btn btn-sp-primary"
        CausesValidation="False" />

</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Registered Evaluators -->

    <div class="card">

        <div class="card-header flex-wrap gap-2">

            <span>
                <i class="bi bi-pencil-square text-primary me-2"></i>
                Registered Evaluators
            </span>

            <asp:TextBox ID="txtSearchEvaluator"
                runat="server"
                CssClass="form-control form-control-sm"
                Style="max-width: 260px;"
                placeholder="Search evaluator...">
            </asp:TextBox>

        </div>


        <div class="card-body p-0">

            <div class="table-responsive">

                <asp:GridView ID="gvEvaluators"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-hover align-middle mb-0"
                    GridLines="None"
                    EmptyDataText="No evaluators found."
                    ShowHeaderWhenEmpty="True">

                    <Columns>

                        <!-- Evaluator ID -->

                        <asp:BoundField
                            DataField="EvaluatorID"
                            HeaderText="Evaluator ID" />


                        <!-- Name -->

                        <asp:BoundField
                            DataField="FullName"
                            HeaderText="Name" />


                        <!-- Email -->

                        <asp:BoundField
                            DataField="Email"
                            HeaderText="Email" />


                        <!-- Department -->

                        <asp:TemplateField HeaderText="Department">

                            <ItemTemplate>

                                <asp:Label ID="lblDepartment"
                                    runat="server"
                                    Text='<%# Eval("Department") %>'
                                    CssClass="badge-sp primary">
                                </asp:Label>

                            </ItemTemplate>

                        </asp:TemplateField>


                        <!-- Specialization -->

                        <asp:BoundField
                            DataField="Specialization"
                            HeaderText="Specialization" />


                        <!-- Status -->

                        <asp:TemplateField HeaderText="Status">

                            <ItemTemplate>

                                <asp:Label ID="lblStatus"
                                    runat="server"
                                    Text='<%# Eval("Status") %>'
                                    CssClass="badge-sp success">
                                </asp:Label>

                            </ItemTemplate>

                        </asp:TemplateField>


                        <!-- Actions -->

                        <asp:TemplateField HeaderText="Actions">

                            <ItemStyle HorizontalAlign="Right" />

                            <ItemTemplate>

                                <div class="d-inline-flex gap-1">

                                    <asp:LinkButton ID="btnEdit"
                                        runat="server"
                                        CssClass="sp-action-btn edit"
                                        CommandName="EditEvaluator"
                                        CommandArgument='<%# Eval("ID") %>'
                                        ToolTip="Edit"
                                        CausesValidation="False">

                                        <i class="bi bi-pencil"></i>

                                    </asp:LinkButton>


                                    <asp:LinkButton ID="btnDelete"
                                        runat="server"
                                        CssClass="sp-action-btn delete"
                                        CommandName="DeleteEvaluator"
                                        CommandArgument='<%# Eval("ID") %>'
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


    <!-- Add / Edit Evaluator Form -->

    <div class="card mt-4">

        <div class="card-header">

            <span>
                <i class="bi bi-pencil-square text-primary me-2"></i>

                <asp:Label ID="lblEvaluatorFormTitle"
                    runat="server"
                    Text="Add Evaluator">
                </asp:Label>

            </span>

        </div>


        <div class="card-body">

            <asp:HiddenField ID="hfEvaluatorID"
                runat="server" />


            <!-- Evaluator ID -->

            <div class="mb-3">

                <asp:Label ID="lblEvaluatorCode"
                    runat="server"
                    Text="Evaluator ID"
                    AssociatedControlID="txtEvaluatorCode"
                    CssClass="form-label fw-semibold small">
                </asp:Label>

                <asp:TextBox ID="txtEvaluatorCode"
                    runat="server"
                    CssClass="form-control"
                    placeholder="EVL-403"
                    MaxLength="30">
                </asp:TextBox>

                <asp:RequiredFieldValidator ID="rfvEvaluatorCode"
                    runat="server"
                    ControlToValidate="txtEvaluatorCode"
                    ErrorMessage="Evaluator ID is required."
                    CssClass="text-danger small"
                    Display="Dynamic"
                    ValidationGroup="Evaluator">
                </asp:RequiredFieldValidator>

            </div>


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


            <!-- Department and Specialization -->

            <div class="row g-3">

                <!-- Department -->

                <div class="col-md-6">

                    <asp:Label ID="lblDepartment"
                        runat="server"
                        Text="Department"
                        AssociatedControlID="ddlDepartment"
                        CssClass="form-label fw-semibold small">
                    </asp:Label>

                    <asp:DropDownList ID="ddlDepartment"
                        runat="server"
                        CssClass="form-select">

                        <asp:ListItem Text="Select Department" Value="" />

                        <asp:ListItem Text="BCA" Value="BCA" />

                        <asp:ListItem Text="MCA" Value="MCA" />

                        <asp:ListItem Text="BBA" Value="BBA" />

                        <asp:ListItem Text="B.Tech" Value="B.Tech" />

                    </asp:DropDownList>

                    <asp:RequiredFieldValidator ID="rfvDepartment"
                        runat="server"
                        ControlToValidate="ddlDepartment"
                        InitialValue=""
                        ErrorMessage="Please select department."
                        CssClass="text-danger small"
                        Display="Dynamic"
                        ValidationGroup="Evaluator">
                    </asp:RequiredFieldValidator>

                </div>


                <!-- Specialization -->

                <div class="col-md-6">

                    <asp:Label ID="lblSpecialization"
                        runat="server"
                        Text="Specialization"
                        AssociatedControlID="txtSpecialization"
                        CssClass="form-label fw-semibold small">
                    </asp:Label>

                    <asp:TextBox ID="txtSpecialization"
                        runat="server"
                        CssClass="form-control"
                        placeholder="e.g. .NET &amp; Security"
                        MaxLength="150">
                    </asp:TextBox>

                    <asp:RequiredFieldValidator ID="rfvSpecialization"
                        runat="server"
                        ControlToValidate="txtSpecialization"
                        ErrorMessage="Specialization is required."
                        CssClass="text-danger small"
                        Display="Dynamic"
                        ValidationGroup="Evaluator">
                    </asp:RequiredFieldValidator>

                </div>

            </div>


            <!-- Form Buttons -->

            <div class="d-flex gap-2 mt-4">

                <asp:Button ID="btnSaveEvaluator"
                    runat="server"
                    Text="Save Evaluator"
                    CssClass="btn btn-sp-primary"
                    ValidationGroup="Evaluator" />


                <asp:Button ID="btnCancel"
                    runat="server"
                    Text="Cancel"
                    CssClass="btn btn-sp-secondary"
                    CausesValidation="False" />

            </div>

        </div>

    </div>

</asp:Content>
