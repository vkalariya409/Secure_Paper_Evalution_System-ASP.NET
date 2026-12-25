<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Manage_Subject.aspx.cs" Inherits="Secure_Paper_Evalution_System.Admin.Manage_Subject" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Manage Subjects - SecurePaper Admin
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
    Manage Subjects
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <li class="breadcrumb-item">
        <a href="Dashboard.aspx">Dashboard</a>
    </li>
    <li class="breadcrumb-item active">Manage Subjects</li>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
    <asp:Button ID="btnAddSubject" runat="server"
        Text="Add Subject"
        CssClass="btn btn-sp-primary"
        CausesValidation="false"
        OnClick="btnAddSubject_Click" />
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Subject Directory -->
    <div class="card">

        <div class="card-header flex-wrap gap-2">
            <span>
                <i class="bi bi-book text-primary me-2"></i>
                Subject Directory
            </span>
        </div>

        <div class="card-body p-0">
            <div class="table-responsive">

                <asp:GridView ID="gvSubjects" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-hover align-middle mb-0"
                    GridLines="None"
                    DataKeyNames="SubjectID"
                    EmptyDataText="No subjects found."
                    ShowHeaderWhenEmpty="true"
                    OnRowCommand="gvSubjects_RowCommand">

                    <Columns>

                        <asp:BoundField DataField="SubjectCode"
                            HeaderText="Subject Code" />

                        <asp:BoundField DataField="SubjectName"
                            HeaderText="Subject Name" />

                        <asp:BoundField DataField="Department"
                            HeaderText="Department" />

                        <asp:BoundField DataField="Semester"
                            HeaderText="Semester" />

                        <asp:BoundField DataField="FacultyName"
                            HeaderText="Faculty" />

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

                                    <asp:LinkButton ID="btnEditSubject" runat="server"
                                        CssClass="sp-action-btn edit"
                                        ToolTip="Edit"
                                        CommandName="EditSubject"
                                        CommandArgument='<%# Eval("SubjectID") %>'
                                        CausesValidation="false">
                                        <i class="bi bi-pencil"></i>
                                    </asp:LinkButton>

                                    <asp:LinkButton ID="btnDeleteSubject" runat="server"
                                        CssClass="sp-action-btn delete"
                                        ToolTip="Delete"
                                        CommandName="DeleteSubject"
                                        CommandArgument='<%# Eval("SubjectID") %>'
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


    <!-- Pop-up Modal for Add / Edit Subject -->
    <div id="subjectModal" runat="server" class="modal custom-modal-backdrop" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">

                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="bi bi-journal-plus text-primary me-2"></i>
                        <asp:Label ID="lblFormTitle" runat="server" Text="Add Subject"></asp:Label>
                    </h5>
                    <asp:LinkButton ID="btnCloseModal" runat="server" CssClass="btn-close" CausesValidation="False" OnClick="btnCancelSubject_Click"></asp:LinkButton>
                </div>

                <div class="modal-body">
                    <div class="row g-3">

                        <div class="col-md-6">
                            <asp:Label ID="lblSubjectCode" runat="server"
                                Text="Subject Code"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:TextBox ID="txtSubjectCode" runat="server"
                                CssClass="form-control"
                                placeholder="e.g. MCA-101">
                            </asp:TextBox>

                            <asp:RequiredFieldValidator ID="rfvSubjectCode" runat="server"
                                ControlToValidate="txtSubjectCode"
                                ErrorMessage="Subject Code is required."
                                CssClass="text-danger small"
                                Display="Dynamic"
                                ValidationGroup="Subject">
                            </asp:RequiredFieldValidator>
                        </div>

                        <div class="col-md-6">
                            <asp:Label ID="lblSubjectName" runat="server"
                                Text="Subject Name"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:TextBox ID="txtSubjectName" runat="server"
                                CssClass="form-control"
                                placeholder="Enter subject name">
                            </asp:TextBox>

                            <asp:RequiredFieldValidator ID="rfvSubjectName" runat="server"
                                ControlToValidate="txtSubjectName"
                                ErrorMessage="Subject Name is required."
                                CssClass="text-danger small"
                                Display="Dynamic"
                                ValidationGroup="Subject">
                            </asp:RequiredFieldValidator>
                        </div>

                        <div class="col-md-6">
                            <asp:Label ID="lblSubjectDepartment" runat="server"
                                Text="Department"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:DropDownList ID="ddlSubjectDepartment" runat="server"
                                CssClass="form-select">
                            </asp:DropDownList>

                            <asp:RequiredFieldValidator ID="rfvSubjectDepartment" runat="server"
                                ControlToValidate="ddlSubjectDepartment"
                                InitialValue="Select Department"
                                ErrorMessage="Please select a department."
                                CssClass="text-danger small"
                                Display="Dynamic"
                                ValidationGroup="Subject">
                            </asp:RequiredFieldValidator>
                        </div>

                        <div class="col-md-6">
                            <asp:Label ID="lblSubjectSemester" runat="server"
                                Text="Semester"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:DropDownList ID="ddlSubjectSemester" runat="server"
                                CssClass="form-select">
                                <asp:ListItem Text="Select Semester" Value="" />
                                <asp:ListItem Text="Sem 1" Value="Sem 1" />
                                <asp:ListItem Text="Sem 2" Value="Sem 2" />
                                <asp:ListItem Text="Sem 3" Value="Sem 3" />
                                <asp:ListItem Text="Sem 4" Value="Sem 4" />
                                <asp:ListItem Text="Sem 5" Value="Sem 5" />
                                <asp:ListItem Text="Sem 6" Value="Sem 6" />
                            </asp:DropDownList>

                            <asp:RequiredFieldValidator ID="rfvSubjectSemester" runat="server"
                                ControlToValidate="ddlSubjectSemester"
                                InitialValue=""
                                ErrorMessage="Please select a semester."
                                CssClass="text-danger small"
                                Display="Dynamic"
                                ValidationGroup="Subject">
                            </asp:RequiredFieldValidator>
                        </div>

                        <div class="col-md-6">
                            <asp:Label ID="lblSubjectFaculty" runat="server"
                                Text="Faculty"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:DropDownList ID="ddlSubjectFaculty" runat="server"
                                CssClass="form-select">
                            </asp:DropDownList>

                            <asp:RequiredFieldValidator ID="rfvSubjectFaculty" runat="server"
                                ControlToValidate="ddlSubjectFaculty"
                                InitialValue="Select Faculty"
                                ErrorMessage="Please select faculty."
                                CssClass="text-danger small"
                                Display="Dynamic"
                                ValidationGroup="Subject">
                            </asp:RequiredFieldValidator>
                        </div>

                        <div class="col-md-6">
                            <asp:Label ID="lblSubjectStatus" runat="server"
                                Text="Status"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:DropDownList ID="ddlSubjectStatus" runat="server"
                                CssClass="form-select">
                                <asp:ListItem Text="Active" Value="Active" />
                                <asp:ListItem Text="Inactive" Value="Inactive" />
                            </asp:DropDownList>
                        </div>

                    </div>
                </div>

                <div class="modal-footer">
                    <asp:Button ID="btnCancelSubject" runat="server"
                        Text="Cancel"
                        CssClass="btn btn-sp-secondary"
                        CausesValidation="false"
                        OnClick="btnCancelSubject_Click" />

                    <asp:Button ID="btnSaveSubject" runat="server"
                        Text="Save Subject"
                        CssClass="btn btn-sp-primary"
                        ValidationGroup="Subject"
                        OnClick="btnSaveSubject_Click" />
                </div>

            </div>
        </div>
    </div>

</asp:Content>