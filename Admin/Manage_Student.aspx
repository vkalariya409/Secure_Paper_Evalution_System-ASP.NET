<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Manage_Student.aspx.cs" Inherits="Secure_Paper_Evalution_System.Admin.Manage_Student" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Manage Students - SecurePaper Admin
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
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
        CausesValidation="false" />
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Registered Students -->
    <div class="card">

        <div class="card-header flex-wrap gap-2">

            <span>
                <i class="bi bi-mortarboard text-primary me-2"></i>
                Registered Students
            </span>

            <div class="d-flex gap-2">

                <asp:TextBox ID="txtStudentSearch" runat="server"
                    CssClass="form-control form-control-sm"
                    placeholder="Search name or enrollment...">
                </asp:TextBox>

                <asp:DropDownList ID="ddlDepartmentFilter" runat="server"
                    CssClass="form-select form-select-sm"
                    Style="width: 140px;">

                    <asp:ListItem Text="All Depts" Value="" />
                    <asp:ListItem Text="BCA" Value="BCA" />
                    <asp:ListItem Text="MCA" Value="MCA" />
                    <asp:ListItem Text="BBA" Value="BBA" />
                    <asp:ListItem Text="B.Tech" Value="B.Tech" />

                </asp:DropDownList>

            </div>

        </div>

        <div class="card-body p-0">

            <div class="table-responsive">

                <asp:GridView ID="gvStudents" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-hover align-middle mb-0"
                    GridLines="None"
                    DataKeyNames="StudentID"
                    EmptyDataText="No students found."
                    ShowHeaderWhenEmpty="true">

                    <Columns>

                        <asp:BoundField DataField="EnrollmentNumber"
                            HeaderText="Enrollment No." />

                        <asp:BoundField DataField="StudentName"
                            HeaderText="Student Name" />

                        <asp:BoundField DataField="Email"
                            HeaderText="Email" />

                        <asp:TemplateField HeaderText="Department">
                            <ItemTemplate>
                                <span class="badge-sp primary">
                                    <%# Eval("Department") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="Semester"
                            HeaderText="Semester" />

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

                                    <asp:LinkButton ID="btnEditStudent" runat="server"
                                        CssClass="sp-action-btn edit"
                                        ToolTip="Edit"
                                        CommandName="EditStudent"
                                        CommandArgument='<%# Eval("StudentID") %>'
                                        CausesValidation="false">
                                        <i class="bi bi-pencil"></i>
                                    </asp:LinkButton>

                                    <asp:LinkButton ID="btnDeleteStudent" runat="server"
                                        CssClass="sp-action-btn delete"
                                        ToolTip="Delete"
                                        CommandName="DeleteStudent"
                                        CommandArgument='<%# Eval("StudentID") %>'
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


    <!-- Add / Edit Student Form -->
    <div class="card mt-4">

        <div class="card-header">
            <span>
                <i class="bi bi-person-plus text-primary me-2"></i>
                Add / Edit Student
            </span>
        </div>

        <div class="card-body">

            <asp:HiddenField ID="hfStudentID" runat="server" />

            <div class="mb-3">

                <asp:Label ID="lblEnrollment" runat="server"
                    Text="Enrollment Number"
                    CssClass="form-label fw-semibold small">
                </asp:Label>

                <asp:TextBox ID="txtEnrollment" runat="server"
                    CssClass="form-control"
                    placeholder="Enter Enrollment Number">
                </asp:TextBox>

                <asp:RequiredFieldValidator ID="rfvEnrollment" runat="server"
                    ControlToValidate="txtEnrollment"
                    ErrorMessage="Enrollment Number is required."
                    CssClass="text-danger small"
                    Display="Dynamic">
                </asp:RequiredFieldValidator>

            </div>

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
                    Display="Dynamic">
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
                    Display="Dynamic">
                </asp:RequiredFieldValidator>

                <asp:RegularExpressionValidator ID="revStudentEmail" runat="server"
                    ControlToValidate="txtStudentEmail"
                    ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                    ErrorMessage="Enter a valid email address."
                    CssClass="text-danger small"
                    Display="Dynamic">
                </asp:RegularExpressionValidator>

            </div>

            <div class="row g-3">

                <div class="col-6">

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

                <div class="col-6">

                    <asp:Label ID="lblSemester" runat="server"
                        Text="Semester"
                        CssClass="form-label fw-semibold small">
                    </asp:Label>

                    <asp:DropDownList ID="ddlSemester" runat="server"
                        CssClass="form-select">

                        <asp:ListItem Text="Select Semester" Value="" />
                        <asp:ListItem Text="Sem 1" Value="Sem 1" />
                        <asp:ListItem Text="Sem 2" Value="Sem 2" />
                        <asp:ListItem Text="Sem 3" Value="Sem 3" />
                        <asp:ListItem Text="Sem 4" Value="Sem 4" />

                    </asp:DropDownList>

                    <asp:RequiredFieldValidator ID="rfvSemester" runat="server"
                        ControlToValidate="ddlSemester"
                        InitialValue=""
                        ErrorMessage="Please select a semester."
                        CssClass="text-danger small"
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>

                </div>

            </div>

            <div class="mt-4">

                <asp:Button ID="btnSaveStudent" runat="server"
                    Text="Save Student"
                    CssClass="btn btn-sp-primary" />

                <asp:Button ID="btnCancelStudent" runat="server"
                    Text="Cancel"
                    CssClass="btn btn-sp-secondary ms-2"
                    CausesValidation="false" />

            </div>

        </div>

    </div>

</asp:Content>