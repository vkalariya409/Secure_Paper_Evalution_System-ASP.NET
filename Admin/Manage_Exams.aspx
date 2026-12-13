<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Manage_Exams.aspx.cs" Inherits="Secure_Paper_Evalution_System.Admin.Manage_Exams" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Manage Exams - SecurePaper Admin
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
    Manage Exams
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <li class="breadcrumb-item">
        <a href="Dashboard.aspx">Dashboard</a>
    </li>
    <li class="breadcrumb-item active">Manage Exams</li>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
    <asp:Button ID="btnAddExam"
        runat="server"
        Text="Add Exam"
        CssClass="btn btn-sp-primary"
        CausesValidation="False"
        OnClick="btnAddExam_Click" />
</asp:Content>
<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Scheduled Examinations -->
    <div class="card">

        <div class="card-header flex-wrap gap-2">
            <span>
                <i class="bi bi-card-checklist text-primary me-2"></i>
                Scheduled Examinations
            </span>
        </div>

        <!-- Examination GridView -->
        <div class="card-body p-0">
            <div class="table-responsive">

                <asp:GridView ID="gvExams"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-hover align-middle mb-0"
                    GridLines="None"
                    DataKeyNames="ExamID"
                    EmptyDataText="No examinations found."
                    ShowHeaderWhenEmpty="True"
                    OnRowCommand="gvExams_RowCommand">

                    <Columns>

                        <asp:BoundField
                            DataField="ExamName"
                            HeaderText="Exam Name" />

                        <asp:BoundField
                            DataField="Subject"
                            HeaderText="Subject" />

                        <asp:TemplateField HeaderText="Type">
                            <ItemTemplate>
                                <span class="badge-sp primary">
                                    <%# Eval("ExamType") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField
                            DataField="StartDate"
                            HeaderText="Start Date"
                            DataFormatString="{0:dd-MM-yyyy}" />

                        <asp:BoundField
                            DataField="StartTime"
                            HeaderText="Start Time" />

                        <asp:BoundField
                            DataField="EndDate"
                            HeaderText="End Date"
                            DataFormatString="{0:dd-MM-yyyy}" />

                        <asp:TemplateField HeaderText="Duration">
                            <ItemTemplate>
                                <%# Eval("Duration") %> mins
                            </ItemTemplate>
                        </asp:TemplateField>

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

                                    <asp:LinkButton ID="btnEditExam"
                                        runat="server"
                                        CssClass="sp-action-btn edit"
                                        CommandName="EditExam"
                                        CommandArgument='<%# Eval("ExamID") %>'
                                        ToolTip="Edit Exam"
                                        CausesValidation="False">
                                        <i class="bi bi-pencil"></i>
                                    </asp:LinkButton>

                                    <asp:LinkButton ID="btnDeleteExam"
                                        runat="server"
                                        CssClass="sp-action-btn delete"
                                        CommandName="DeleteExam"
                                        CommandArgument='<%# Eval("ExamID") %>'
                                        ToolTip="Delete Exam"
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


    <!-- Pop-up Modal for Add / Edit Exam -->
    <div id="examModal" runat="server" class="modal custom-modal-backdrop" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">

                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="bi bi-card-checklist text-primary me-2"></i>
                        <asp:Label ID="lblExamFormTitle" runat="server" Text="Add Exam"></asp:Label>
                    </h5>
                    <asp:LinkButton ID="btnCloseModal"
                        runat="server"
                        CssClass="btn-close"
                        CausesValidation="False"
                        OnClick="btnCancel_Click">
                    </asp:LinkButton>
                </div>

                <div class="modal-body">
                    <div class="row g-3">

                        <!-- Exam Name -->
                        <div class="col-md-6">
                            <asp:Label ID="lblExamName"
                                runat="server"
                                Text="Exam Name"
                                AssociatedControlID="txtExamName"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:TextBox ID="txtExamName"
                                runat="server"
                                CssClass="form-control"
                                placeholder="e.g. Mid Sem Exam 2026"
                                MaxLength="150">
                            </asp:TextBox>

                            <asp:RequiredFieldValidator ID="rfvExamName"
                                runat="server"
                                ControlToValidate="txtExamName"
                                ErrorMessage="Exam name is required."
                                CssClass="text-danger small"
                                Display="Dynamic"
                                ValidationGroup="Exam">
                            </asp:RequiredFieldValidator>
                        </div>

                        <!-- Subject Dropdown -->
                        <div class="col-md-6">
                            <asp:Label ID="lblSubject"
                                runat="server"
                                Text="Subject"
                                AssociatedControlID="ddlSubject"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:DropDownList ID="ddlSubject"
                                runat="server"
                                CssClass="form-select">
                            </asp:DropDownList>

                            <asp:RequiredFieldValidator ID="rfvSubject"
                                runat="server"
                                ControlToValidate="ddlSubject"
                                InitialValue="Select Subject"
                                ErrorMessage="Please select a subject."
                                CssClass="text-danger small"
                                Display="Dynamic"
                                ValidationGroup="Exam">
                            </asp:RequiredFieldValidator>
                        </div>

                        <!-- Exam Type -->
                        <div class="col-md-4">
                            <asp:Label ID="lblExamType"
                                runat="server"
                                Text="Exam Type"
                                AssociatedControlID="ddlExamType"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:DropDownList ID="ddlExamType"
                                runat="server"
                                CssClass="form-select">
                                <asp:ListItem Text="Select Exam Type" Value="" />
                                <asp:ListItem Text="Quiz" Value="Quiz" />
                                <asp:ListItem Text="Theory" Value="Theory" />
                                <asp:ListItem Text="Practical" Value="Practical" />
                            </asp:DropDownList>

                            <asp:RequiredFieldValidator ID="rfvExamType"
                                runat="server"
                                ControlToValidate="ddlExamType"
                                InitialValue=""
                                ErrorMessage="Please select exam type."
                                CssClass="text-danger small"
                                Display="Dynamic"
                                ValidationGroup="Exam">
                            </asp:RequiredFieldValidator>
                        </div>

                        <!-- Duration -->
                        <div class="col-md-4">
                            <asp:Label ID="lblDuration"
                                runat="server"
                                Text="Duration (Minutes)"
                                AssociatedControlID="txtDuration"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:TextBox ID="txtDuration"
                                runat="server"
                                TextMode="Number"
                                CssClass="form-control"
                                placeholder="e.g. 60"
                                min="5"
                                max="240">
                            </asp:TextBox>

                            <asp:RequiredFieldValidator ID="rfvDuration"
                                runat="server"
                                ControlToValidate="txtDuration"
                                ErrorMessage="Duration is required."
                                CssClass="text-danger small"
                                Display="Dynamic"
                                ValidationGroup="Exam">
                            </asp:RequiredFieldValidator>

                            <asp:RangeValidator ID="rvDuration"
                                runat="server"
                                ControlToValidate="txtDuration"
                                MinimumValue="5"
                                MaximumValue="240"
                                Type="Integer"
                                ErrorMessage="Duration must be between 5 and 240 minutes."
                                CssClass="text-danger small"
                                Display="Dynamic"
                                ValidationGroup="Exam">
                            </asp:RangeValidator>
                        </div>

                        <!-- Status -->
                        <div class="col-md-4">
                            <asp:Label ID="lblStatus"
                                runat="server"
                                Text="Status"
                                AssociatedControlID="ddlExamStatus"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:DropDownList ID="ddlExamStatus"
                                runat="server"
                                CssClass="form-select">
                                <asp:ListItem Text="Active" Value="Active" />
                                <asp:ListItem Text="Inactive" Value="Inactive" />
                            </asp:DropDownList>
                        </div>

                        <!-- Start Date -->
                        <div class="col-md-4">
                            <asp:Label ID="lblStartDate"
                                runat="server"
                                Text="Start Date"
                                AssociatedControlID="txtStartDate"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:TextBox ID="txtStartDate"
                                runat="server"
                                TextMode="Date"
                                CssClass="form-control">
                            </asp:TextBox>

                            <asp:RequiredFieldValidator ID="rfvStartDate"
                                runat="server"
                                ControlToValidate="txtStartDate"
                                ErrorMessage="Start date is required."
                                CssClass="text-danger small"
                                Display="Dynamic"
                                ValidationGroup="Exam">
                            </asp:RequiredFieldValidator>
                        </div>

                        <!-- Start Time -->
                        <div class="col-md-4">
                            <asp:Label ID="lblStartTime"
                                runat="server"
                                Text="Start Time"
                                AssociatedControlID="txtStartTime"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:TextBox ID="txtStartTime"
                                runat="server"
                                TextMode="Time"
                                CssClass="form-control">
                            </asp:TextBox>

                            <asp:RequiredFieldValidator ID="rfvStartTime"
                                runat="server"
                                ControlToValidate="txtStartTime"
                                ErrorMessage="Start time is required."
                                CssClass="text-danger small"
                                Display="Dynamic"
                                ValidationGroup="Exam">
                            </asp:RequiredFieldValidator>
                        </div>

                        <!-- End Date -->
                        <div class="col-md-4">
                            <asp:Label ID="lblEndDate"
                                runat="server"
                                Text="End Date"
                                AssociatedControlID="txtEndDate"
                                CssClass="form-label fw-semibold small">
                            </asp:Label>

                            <asp:TextBox ID="txtEndDate"
                                runat="server"
                                TextMode="Date"
                                CssClass="form-control">
                            </asp:TextBox>

                            <asp:RequiredFieldValidator ID="rfvEndDate"
                                runat="server"
                                ControlToValidate="txtEndDate"
                                ErrorMessage="End date is required."
                                CssClass="text-danger small"
                                Display="Dynamic"
                                ValidationGroup="Exam">
                            </asp:RequiredFieldValidator>
                        </div>

                    </div>
                </div>

                <div class="modal-footer">
                    <asp:Button ID="btnCancel"
                        runat="server"
                        Text="Cancel"
                        CssClass="btn btn-sp-secondary"
                        CausesValidation="False"
                        OnClick="btnCancel_Click" />

                    <asp:Button ID="btnSaveExam"
                        runat="server"
                        Text="Save Exam"
                        CssClass="btn btn-sp-primary"
                        ValidationGroup="Exam"
                        OnClick="btnSaveExam_Click" />
                </div>

            </div>
        </div>
    </div>

</asp:Content>
