<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Secure_Paper_Evalution_System.Admin.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Admin Dashboard - SecurePaper
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Admin Dashboard
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    Dashboard
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">

    <asp:HyperLink ID="lnkPaperApproval"
        runat="server"
        NavigateUrl="~/Admin/Paper_Approval.aspx"
        CssClass="btn btn-sp-primary">

        <i class="bi bi-file-earmark-lock"></i>
        Paper Approval

    </asp:HyperLink>

</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Dashboard Statistics -->
    <div class="row g-3">

        <!-- Total Students -->
        <div class="col-sm-6 col-lg-4 col-xl-3">

            <div class="sp-stat-card">

                <div class="sp-stat-icon primary">
                    <i class="bi bi-mortarboard-fill"></i>
                </div>

                <div class="sp-stat-details">

                    <h3>
                        <asp:Label ID="lblTotalStudents" runat="server" Text="0"></asp:Label>
                    </h3>

                    <p>Total Students</p>

                </div>

            </div>

        </div>


        <!-- Total Faculty -->
        <div class="col-sm-6 col-lg-4 col-xl-3">

            <div class="sp-stat-card">

                <div class="sp-stat-icon secondary">
                    <i class="bi bi-person-badge-fill"></i>
                </div>

                <div class="sp-stat-details">

                    <h3>
                        <asp:Label ID="lblTotalFaculty" runat="server" Text="0"></asp:Label>
                    </h3>

                    <p>Total Faculty</p>

                </div>

            </div>

        </div>


        <!-- Total Evaluators -->
        <div class="col-sm-6 col-lg-4 col-xl-3">

            <div class="sp-stat-card">

                <div class="sp-stat-icon purple">
                    <i class="bi bi-pencil-square"></i>
                </div>

                <div class="sp-stat-details">

                    <h3>
                        <asp:Label ID="lblTotalEvaluators" runat="server" Text="0"></asp:Label>
                    </h3>

                    <p>Total Evaluators</p>

                </div>

            </div>

        </div>


        <!-- Total Departments -->
        <div class="col-sm-6 col-lg-4 col-xl-3">

            <div class="sp-stat-card">

                <div class="sp-stat-icon info">
                    <i class="bi bi-building-fill"></i>
                </div>

                <div class="sp-stat-details">

                    <h3>
                        <asp:Label ID="lblTotalDepartments" runat="server" Text="0"></asp:Label>
                    </h3>

                    <p>Total Departments</p>

                </div>

            </div>

        </div>


        <!-- Total Subjects -->
        <div class="col-sm-6 col-lg-4 col-xl-3">

            <div class="sp-stat-card">

                <div class="sp-stat-icon warning">
                    <i class="bi bi-journal-text"></i>
                </div>

                <div class="sp-stat-details">

                    <h3>
                        <asp:Label ID="lblTotalSubjects" runat="server" Text="0"></asp:Label>
                    </h3>

                    <p>Total Subjects</p>

                </div>

            </div>

        </div>


        <!-- Total Exams -->
        <div class="col-sm-6 col-lg-4 col-xl-3">

            <div class="sp-stat-card">

                <div class="sp-stat-icon primary">
                    <i class="bi bi-card-checklist"></i>
                </div>

                <div class="sp-stat-details">

                    <h3>
                        <asp:Label ID="lblTotalExams" runat="server" Text="0"></asp:Label>
                    </h3>

                    <p>Total Exams</p>

                </div>

            </div>

        </div>


        <!-- Active Exams -->
        <div class="col-sm-6 col-lg-4 col-xl-3">

            <div class="sp-stat-card">

                <div class="sp-stat-icon success">
                    <i class="bi bi-broadcast"></i>
                </div>

                <div class="sp-stat-details">

                    <h3>
                        <asp:Label ID="lblActiveExams" runat="server" Text="0"></asp:Label>
                    </h3>

                    <p>Active Exams</p>

                </div>

            </div>

        </div>

    </div>

</asp:Content>