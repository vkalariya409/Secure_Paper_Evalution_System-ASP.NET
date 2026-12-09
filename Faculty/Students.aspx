<%@ Page Title="" Language="C#" MasterPageFile="~/Faculty/Faculty.Master" AutoEventWireup="true" CodeBehind="Students.aspx.cs" Inherits="Secure_Paper_Evalution_System.Faculty.Students" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Manage Students
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Manage Students
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb mb-0">
            <li class="breadcrumb-item">
                <asp:HyperLink ID="lnkDashboard" runat="server"
                    NavigateUrl="~/Faculty/Dashboard.aspx">
                    Dashboard
                </asp:HyperLink>
            </li>
            <li class="breadcrumb-item active">Manage Students</li>
        </ol>
    </nav>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Enrolled Students -->
    <div class="card">

        <div class="card-header flex-wrap gap-2">

            <span>
                <i class="bi bi-people text-primary me-2"></i>
                Enrolled Students
            </span>

            <!-- Department Filter -->
            <div class="d-flex gap-2">

                <asp:DropDownList ID="ddlDepartment" runat="server"
                    CssClass="form-select form-select-sm"
                    Width="140px">

                    <asp:ListItem Value="">All Depts</asp:ListItem>
                    <asp:ListItem Value="BCA">BCA</asp:ListItem>
                    <asp:ListItem Value="MCA">MCA</asp:ListItem>
                    <asp:ListItem Value="BBA">BBA</asp:ListItem>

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
                    EmptyDataText="No students found.">

                    <Columns>

                        <asp:BoundField DataField="Enrollment"
                            HeaderText="Enrollment No." />

                        <asp:BoundField DataField="Name"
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

                    </Columns>

                    <EmptyDataRowStyle CssClass="text-center text-muted py-4" />

                </asp:GridView>

            </div>

        </div>

    </div>

</asp:Content>