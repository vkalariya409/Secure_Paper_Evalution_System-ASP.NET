
<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Manage_Exams.aspx.cs" Inherits="Secure_Paper_Evalution_System.Admin.Manage_Exams" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Manage Exams - SecurePaper Admin
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Manage Exams
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    Manage Exams
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">

    <asp:Button ID="btnAddExam"
        runat="server"
        Text="Add Exam"
        CssClass="btn btn-sp-primary"
        CausesValidation="False" />

</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Scheduled Examinations -->

    <div class="card">

        <div class="card-header flex-wrap gap-2">

            <span>
                <i class="bi bi-card-checklist text-primary me-2"></i>
                Scheduled Examinations
            </span>

            <!-- Exam Filters -->

            <div class="d-flex gap-2">

                <asp:DropDownList ID="ddlExamTypeFilter"
                    runat="server"
                    CssClass="form-select form-select-sm"
                    Style="width: 140px;">

                    <asp:ListItem Text="All Types" Value="" />
                    <asp:ListItem Text="Quiz" Value="Quiz" />
                    <asp:ListItem Text="Theory" Value="Theory" />
                    <asp:ListItem Text="Practical" Value="Practical" />

                </asp:DropDownList>


                <asp:DropDownList ID="ddlExamStatusFilter"
                    runat="server"
                    CssClass="form-select form-select-sm"
                    Style="width: 140px;">

                    <asp:ListItem Text="All Status" Value="" />
                    <asp:ListItem Text="Active" Value="Active" />
                    <asp:ListItem Text="Inactive" Value="Inactive" />

                </asp:DropDownList>

            </div>

        </div>


        <!-- Examination GridView -->

        <div class="card-body p-0">

            <div class="table-responsive">

                <asp:GridView ID="gvExams"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-hover align-middle mb-0"
                    GridLines="None"
                    EmptyDataText="No examinations found."
                    ShowHeaderWhenEmpty="True">

                    <Columns>

                        <!-- Exam Name -->

                        <asp:BoundField
                            DataField="ExamName"
                            HeaderText="Exam Name" />


                        <!-- Subject -->

                        <asp:BoundField
                            DataField="Subject"
                            HeaderText="Subject" />


                        <!-- Exam Type -->

                        <asp:TemplateField HeaderText="Type">

                            <ItemTemplate>

                                <asp:Label ID="lblExamType"
                                    runat="server"
                                    Text='<%# Eval("ExamType") %>'
                                    CssClass="badge-sp primary">
                                </asp:Label>

                            </ItemTemplate>

                        </asp:TemplateField>


                        <!-- Start Date -->

                        <asp:BoundField
                            DataField="StartDate"
                            HeaderText="Start Date"
                            DataFormatString="{0:dd-MM-yyyy}" />


                        <!-- Start Time -->

                        <asp:BoundField
                            DataField="StartTime"
                            HeaderText="Start Time" />


                        <!-- End Date -->

                        <asp:BoundField
                            DataField="EndDate"
                            HeaderText="End Date"
                            DataFormatString="{0:dd-MM-yyyy}" />


                        <!-- Duration -->

                        <asp:TemplateField HeaderText="Duration">

                            <ItemTemplate>

                                <%# Eval("Duration") %> mins

                            </ItemTemplate>

                        </asp:TemplateField>


                        <!-- Exam Status -->

                        <asp:TemplateField HeaderText="Status">

                            <ItemTemplate>

                                <asp:Label ID="lblExamStatus"
                                    runat="server"
                                    Text='<%# Eval("Status") %>'
                                    CssClass="badge-sp">
                                </asp:Label>

                            </ItemTemplate>

                        </asp:TemplateField>


                        <!-- Actions -->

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


    <!-- Add / Edit Exam Form -->

    <div class="card mt-4">

        <div class="card-header">

            <span>
                <i class="bi bi-card-checklist text-primary me-2"></i>

                <asp:Label ID="lblExamFormTitle"
                    runat="server"
                    Text="Add Exam">
                </asp:Label>

            </span>

        </div>


        <div class="card-body">

            <asp:HiddenField ID="hfExamID"
                runat="server" />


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
                        placeholder="Enter Exam Name"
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


                <!-- Subject -->

                <div class="col-md-6">

                    <asp:Label ID="lblSubject"
                        runat="server"
                        Text="Subject"
                        AssociatedControlID="txtSubject"
                        CssClass="form-label fw-semibold small">
                    </asp:Label>

                    <asp:TextBox ID="txtSubject"
                        runat="server"
                        CssClass="form-control"
                        placeholder="Enter Subject Name"
                        MaxLength="150">
                    </asp:TextBox>

                    <asp:RequiredFieldValidator ID="rfvSubject"
                        runat="server"
                        ControlToValidate="txtSubject"
                        ErrorMessage="Subject is required."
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


            <!-- Form Buttons -->

            <div class="d-flex gap-2 mt-4">

                <asp:Button ID="btnSaveExam"
                    runat="server"
                    Text="Save Exam"
                    CssClass="btn btn-sp-primary"
                    ValidationGroup="Exam" />


                <asp:Button ID="btnCancel"
                    runat="server"
                    Text="Cancel"
                    CssClass="btn btn-sp-secondary"
                    CausesValidation="False" />

            </div>

        </div>

    </div>

</asp:Content>
