<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Manage_Faculty.aspx.cs" Inherits="Secure_Paper_Evalution_System.Admin.Manage_Faculty" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Manage Faculty - SecurePaper Admin
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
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
        CausesValidation="false" />
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Faculty Directory -->
    <div class="card">

        <div class="card-header flex-wrap gap-2">
            <span>
                <i class="bi bi-person-badge text-primary me-2"></i>
                Faculty Directory
            </span>

            <asp:TextBox ID="txtFacultySearch" runat="server"
                CssClass="form-control form-control-sm"
                Style="max-width: 260px;"
                placeholder="Search faculty name or ID...">
            </asp:TextBox>
        </div>

        <div class="card-body p-0">

            <div class="table-responsive">

                <asp:GridView ID="gvFaculty" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-hover align-middle mb-0"
                    GridLines="None"
                    DataKeyNames="EmployeeID"
                    EmptyDataText="No faculty members found."
                    ShowHeaderWhenEmpty="true">

                    <Columns>

                        <asp:BoundField DataField="EmployeeID"
                            HeaderText="Employee ID" />

                        <asp:BoundField DataField="FacultyName"
                            HeaderText="Faculty Name" />

                        <asp:BoundField DataField="Email"
                            HeaderText="Email" />

                        <asp:TemplateField HeaderText="Department">
                            <ItemTemplate>
                                <span class="badge-sp primary">
                                    <%# Eval("Department") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="Designation"
                            HeaderText="Designation" />

                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class="badge-sp success">
                                    <%# Eval("Status") %>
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
                                        CommandArgument='<%# Eval("EmployeeID") %>'
                                        CausesValidation="false">
                                        <i class="bi bi-pencil"></i>
                                    </asp:LinkButton>

                                    <asp:LinkButton ID="btnDeleteFaculty" runat="server"
                                        CssClass="sp-action-btn delete"
                                        ToolTip="Delete"
                                        CommandName="DeleteFaculty"
                                        CommandArgument='<%# Eval("EmployeeID") %>'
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


    <!-- Add / Edit Faculty Form -->
    <div class="card mt-4">

        <div class="card-header">
            <span>
                <i class="bi bi-person-plus text-primary me-2"></i>
                Add / Edit Faculty
            </span>
        </div>

        <div class="card-body">

            <asp:HiddenField ID="hfFacultyID" runat="server" />

            <div class="mb-3">
                <asp:Label ID="lblEmployeeID" runat="server"
                    Text="Employee ID"
                    CssClass="form-label fw-semibold small">
                </asp:Label>

                <asp:TextBox ID="txtEmployeeID" runat="server"
                    CssClass="form-control"
                    placeholder="Enter Employee ID">
                </asp:TextBox>

                <asp:RequiredFieldValidator ID="rfvEmployeeID" runat="server"
                    ControlToValidate="txtEmployeeID"
                    ErrorMessage="Employee ID is required."
                    CssClass="text-danger small"
                    Display="Dynamic">
                </asp:RequiredFieldValidator>
            </div>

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
                    Display="Dynamic">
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
                    Display="Dynamic">
                </asp:RequiredFieldValidator>

                <asp:RegularExpressionValidator ID="revEmail" runat="server"
                    ControlToValidate="txtEmail"
                    ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                    ErrorMessage="Enter a valid email address."
                    CssClass="text-danger small"
                    Display="Dynamic">
                </asp:RegularExpressionValidator>
            </div>

            <div class="row g-3">

                <div class="col-md-6">

                    <asp:Label ID="lblDepartment" runat="server"
                        Text="Department"
                        CssClass="form-label fw-semibold small">
                    </asp:Label>

                    <asp:DropDownList ID="ddlDepartment" runat="server"
                        CssClass="form-select">

                        <asp:ListItem Text="Select Department" Value="" />
                        <asp:ListItem Text="BCA" Value="BCA" />
                        <asp:ListItem Text="MCA" Value="MCA" />
                        <asp:ListItem Text="BBA" Value="BBA" />
                        <asp:ListItem Text="B.Tech" Value="B.Tech" />

                    </asp:DropDownList>

                    <asp:RequiredFieldValidator ID="rfvDepartment" runat="server"
                        ControlToValidate="ddlDepartment"
                        InitialValue=""
                        ErrorMessage="Please select a department."
                        CssClass="text-danger small"
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>

                </div>

                <div class="col-md-6">

                    <asp:Label ID="lblDesignation" runat="server"
                        Text="Designation"
                        CssClass="form-label fw-semibold small">
                    </asp:Label>

                    <asp:TextBox ID="txtDesignation" runat="server"
                        CssClass="form-control"
                        placeholder="Assistant Professor">
                    </asp:TextBox>

                    <asp:RequiredFieldValidator ID="rfvDesignation" runat="server"
                        ControlToValidate="txtDesignation"
                        ErrorMessage="Designation is required."
                        CssClass="text-danger small"
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>

                </div>

            </div>

            <div class="mt-4">

                <asp:Button ID="btnSaveFaculty" runat="server"
                    Text="Save Faculty"
                    CssClass="btn btn-sp-primary" />

                <asp:Button ID="btnCancelFaculty" runat="server"
                    Text="Cancel"
                    CssClass="btn btn-sp-secondary ms-2"
                    CausesValidation="false" />

            </div>

        </div>
    </div>

</asp:Content>