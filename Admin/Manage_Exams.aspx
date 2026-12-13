<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Manage_Exams.aspx.cs" Inherits="Secure_Paper_Evalution_System.Admin.Manage_Exams" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Exam Timetable - SecurePaper Admin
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
    Department &amp; Semester Exam Timetable
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <li class="breadcrumb-item"><a href="Dashboard.aspx">Dashboard</a></li>
    <li class="breadcrumb-item active">Exam Timetable</li>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
    <asp:Button ID="btnAddExam"
        runat="server"
        Text="+ Add Subject to Timetable"
        CssClass="btn btn-sp-primary"
        CausesValidation="False"
        OnClick="btnAddExam_Click" />
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Filter Timetable by Department & Semester -->
    <div class="card mb-3">
        <div class="card-body">
            <div class="row g-3 align-items-end">
                <div class="col-md-4">
                    <label class="form-label fw-semibold small">Filter by Department</label>
                    <asp:DropDownList ID="ddlFilterDept" runat="server" CssClass="form-select" AutoPostBack="true" OnSelectedIndexChanged="ddlFilter_SelectedIndexChanged">
                    </asp:DropDownList>
                </div>
                <div class="col-md-4">
                    <label class="form-label fw-semibold small">Filter by Semester</label>
                    <asp:DropDownList ID="ddlFilterSem" runat="server" CssClass="form-select" AutoPostBack="true" OnSelectedIndexChanged="ddlFilter_SelectedIndexChanged">
                        <asp:ListItem Text="All Semesters" Value="" />
                        <asp:ListItem Text="Semester 1" Value="1" />
                        <asp:ListItem Text="Semester 2" Value="2" />
                        <asp:ListItem Text="Semester 3" Value="3" />
                        <asp:ListItem Text="Semester 4" Value="4" />
                        <asp:ListItem Text="Semester 5" Value="5" />
                        <asp:ListItem Text="Semester 6" Value="6" />
                    </asp:DropDownList>
                </div>
                <div class="col-md-4">
                    <asp:Button ID="btnResetFilter" runat="server" Text="Show Full Timetable" CssClass="btn btn-sp-secondary w-100" CausesValidation="false" OnClick="btnResetFilter_Click" />
                </div>
            </div>
        </div>
    </div>

    <!-- Semester Exam Timetable Grid -->
    <div class="card">
        <div class="card-header flex-wrap gap-2">
            <span>
                <i class="bi bi-calendar3 text-primary me-2"></i>
                Department-Wise Semester Exam Timetable
            </span>
        </div>

        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvExams"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-hover align-middle mb-0"
                    GridLines="None"
                    DataKeyNames="ExamID"
                    EmptyDataText="No exam timetable scheduled for selected department/semester."
                    ShowHeaderWhenEmpty="True"
                    OnRowCommand="gvExams_RowCommand">

                    <Columns>
                        <asp:BoundField DataField="ExamName" HeaderText="Dept &amp; Sem" />
                        <asp:BoundField DataField="Subject" HeaderText="Subject" />

                        <asp:TemplateField HeaderText="Paper Type">
                            <ItemTemplate>
                                <span class="badge-sp primary"><%# Eval("ExamType") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="StartDate" HeaderText="Exam Date" DataFormatString="{0:dd-MM-yyyy}" />
                        <asp:BoundField DataField="StartTime" HeaderText="Time Slot" />

                        <asp:TemplateField HeaderText="Duration">
                            <ItemTemplate><%# Eval("Duration") %> mins</ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class="badge-sp success"><%# Eval("Status") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Actions">
                            <ItemStyle HorizontalAlign="Right" />
                            <ItemTemplate>
                                <div class="d-inline-flex gap-1">
                                    <asp:LinkButton ID="btnEditExam" runat="server" CssClass="sp-action-btn edit" CommandName="EditExam" CommandArgument='<%# Eval("ExamID") %>' ToolTip="Edit Slot" CausesValidation="False">
                                        <i class="bi bi-pencil"></i>
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnDeleteExam" runat="server" CssClass="sp-action-btn delete" CommandName="DeleteExam" CommandArgument='<%# Eval("ExamID") %>' OnClientClick="return confirm('Remove this subject from timetable?');" ToolTip="Delete Slot" CausesValidation="False">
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

    <!-- Pop-up Modal: Add / Edit Subject Slot in Timetable -->
    <div id="examModal" runat="server" class="modal custom-modal-backdrop" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">

                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="bi bi-calendar-plus text-primary me-2"></i>
                        <asp:Label ID="lblExamFormTitle" runat="server" Text="Schedule Subject in Timetable"></asp:Label>
                    </h5>
                    <asp:LinkButton ID="btnCloseModal" runat="server" CssClass="btn-close" CausesValidation="False" OnClick="btnCancel_Click"></asp:LinkButton>
                </div>

                <div class="modal-body">
                    <div class="row g-3">

                        <!-- Step 1: Select Department -->
                        <div class="col-md-4">
                            <label class="form-label fw-semibold small">Department</label>
                            <asp:DropDownList ID="ddlModalDept" runat="server" CssClass="form-select" AutoPostBack="true" OnSelectedIndexChanged="ddlModalDeptSem_SelectedIndexChanged">
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvDept" runat="server" ControlToValidate="ddlModalDept" InitialValue="Select Department" ErrorMessage="Select department." CssClass="text-danger small" Display="Dynamic" ValidationGroup="Exam"></asp:RequiredFieldValidator>
                        </div>

                        <!-- Step 2: Select Semester -->
                        <div class="col-md-4">
                            <label class="form-label fw-semibold small">Semester</label>
                            <asp:DropDownList ID="ddlModalSem" runat="server" CssClass="form-select" AutoPostBack="true" OnSelectedIndexChanged="ddlModalDeptSem_SelectedIndexChanged">
                                <asp:ListItem Text="Select Semester" Value="" />
                                <asp:ListItem Text="Semester 1" Value="1" />
                                <asp:ListItem Text="Semester 2" Value="2" />
                                <asp:ListItem Text="Semester 3" Value="3" />
                                <asp:ListItem Text="Semester 4" Value="4" />
                                <asp:ListItem Text="Semester 5" Value="5" />
                                <asp:ListItem Text="Semester 6" Value="6" />
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvSem" runat="server" ControlToValidate="ddlModalSem" InitialValue="" ErrorMessage="Select semester." CssClass="text-danger small" Display="Dynamic" ValidationGroup="Exam"></asp:RequiredFieldValidator>
                        </div>

                        <!-- Step 3: Filtered Subjects -->
                        <div class="col-md-4">
                            <label class="form-label fw-semibold small">Subject (Dept &amp; Sem Wise)</label>
                            <asp:DropDownList ID="ddlSubject" runat="server" CssClass="form-select">
                                <asp:ListItem Text="Select Subject" Value="Select Subject" />
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvSubject" runat="server" ControlToValidate="ddlSubject" InitialValue="Select Subject" ErrorMessage="Select subject." CssClass="text-danger small" Display="Dynamic" ValidationGroup="Exam"></asp:RequiredFieldValidator>
                        </div>

                        <!-- Exam Date -->
                        <div class="col-md-4">
                            <label class="form-label fw-semibold small">Exam Date</label>
                            <asp:TextBox ID="txtStartDate" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvStartDate" runat="server" ControlToValidate="txtStartDate" ErrorMessage="Exam date required." CssClass="text-danger small" Display="Dynamic" ValidationGroup="Exam"></asp:RequiredFieldValidator>
                        </div>

                        <!-- Time Slot -->
                        <div class="col-md-4">
                            <label class="form-label fw-semibold small">Exam Time Slot</label>
                            <asp:DropDownList ID="ddlTimeSlot" runat="server" CssClass="form-select">
                                <asp:ListItem Text="10:00 AM - 01:00 PM" Value="10:00 AM - 01:00 PM" />
                                <asp:ListItem Text="02:00 PM - 05:00 PM" Value="02:00 PM - 05:00 PM" />
                                <asp:ListItem Text="10:00 AM - 11:00 AM (Quiz)" Value="10:00 AM - 11:00 AM" />
                                <asp:ListItem Text="02:00 PM - 04:00 PM (Lab)" Value="02:00 PM - 04:00 PM" />
                            </asp:DropDownList>
                        </div>

                        <!-- Exam Type -->
                        <div class="col-md-4">
                            <label class="form-label fw-semibold small">Exam Mode</label>
                            <asp:DropDownList ID="ddlExamType" runat="server" CssClass="form-select">
                                <asp:ListItem Text="Theory" Value="Theory" />
                                <asp:ListItem Text="Practical" Value="Practical" />
                                <asp:ListItem Text="Quiz" Value="Quiz" />
                            </asp:DropDownList>
                        </div>

                        <!-- Duration -->
                        <div class="col-md-6">
                            <label class="form-label fw-semibold small">Duration (Minutes)</label>
                            <asp:TextBox ID="txtDuration" runat="server" TextMode="Number" CssClass="form-control" Text="180" min="15" max="240"></asp:TextBox>
                        </div>

                        <!-- Status -->
                        <div class="col-md-6">
                            <label class="form-label fw-semibold small">Timetable Status</label>
                            <asp:DropDownList ID="ddlExamStatus" runat="server" CssClass="form-select">
                                <asp:ListItem Text="Scheduled" Value="Scheduled" />
                                <asp:ListItem Text="Postponed" Value="Postponed" />
                                <asp:ListItem Text="Completed" Value="Completed" />
                            </asp:DropDownList>
                        </div>

                    </div>
                </div>

                <div class="modal-footer">
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-sp-secondary" CausesValidation="False" OnClick="btnCancel_Click" />
                    <asp:Button ID="btnSaveExam" runat="server" Text="Add to Timetable" CssClass="btn btn-sp-primary" ValidationGroup="Exam" OnClick="btnSaveExam_Click" />
                </div>

            </div>
        </div>
    </div>

</asp:Content>