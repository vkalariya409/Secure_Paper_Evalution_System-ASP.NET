<%@ Page Title="" Language="C#" MasterPageFile="~/Faculty/Faculty.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Secure_Paper_Evalution_System.Faculty.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Faculty Dashboard
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Faculty Dashboard
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb mb-0">
            <li class="breadcrumb-item">
                <asp:HyperLink ID="lnkFaculty" runat="server"
                    NavigateUrl="~/Faculty/Dashboard.aspx">
                    Faculty
                </asp:HyperLink>
            </li>
            <li class="breadcrumb-item active">Dashboard</li>
        </ol>
    </nav>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">

    <asp:HyperLink ID="lnkUploadQuiz" runat="server"
        NavigateUrl="~/Faculty/Upload_Quiz.aspx"
        CssClass="btn btn-sp-primary">

        <i class="bi bi-plus-lg"></i>
        Upload Quiz

    </asp:HyperLink>

    <asp:HyperLink ID="lnkUploadTheory" runat="server"
        NavigateUrl="~/Faculty/Upload_Theory.aspx"
        CssClass="btn btn-sp-secondary">

        <i class="bi bi-file-earmark-lock"></i>
        Upload Theory

    </asp:HyperLink>

</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Faculty Dashboard Statistics -->
    <div class="row g-3">

        <!-- Total Assigned Subjects -->
        <div class="col-sm-6 col-xl-3">

            <div class="sp-stat-card">

                <div class="sp-stat-icon primary">
                    <i class="bi bi-journal-bookmark-fill"></i>
                </div>

                <div class="sp-stat-details">

                    <h3>
                        <asp:Label ID="lblTotalSubjects" runat="server"></asp:Label>
                    </h3>

                    <p>Total Assigned Subjects</p>

                </div>

            </div>

        </div>

        <!-- Total Students -->
        <div class="col-sm-6 col-xl-3">

            <div class="sp-stat-card">

                <div class="sp-stat-icon secondary">
                    <i class="bi bi-people-fill"></i>
                </div>

                <div class="sp-stat-details">

                    <h3>
                        <asp:Label ID="lblTotalStudents" runat="server"></asp:Label>
                    </h3>

                    <p>Total Students</p>

                </div>

            </div>

        </div>

        <!-- Total Exams -->
        <div class="col-sm-6 col-xl-3">

            <div class="sp-stat-card">

                <div class="sp-stat-icon warning">
                    <i class="bi bi-card-checklist"></i>
                </div>

                <div class="sp-stat-details">

                    <h3>
                        <asp:Label ID="lblTotalExams" runat="server"></asp:Label>
                    </h3>

                    <p>Total Exams</p>

                </div>

            </div>

        </div>

        <!-- Uploaded Papers -->
        <div class="col-sm-6 col-xl-3">

            <div class="sp-stat-card">

                <div class="sp-stat-icon success">
                    <i class="bi bi-file-earmark-lock2-fill"></i>
                </div>

                <div class="sp-stat-details">

                    <h3>
                        <asp:Label ID="lblUploadedPapers" runat="server"></asp:Label>
                    </h3>

                    <p>Uploaded Papers</p>

                </div>

            </div>

        </div>

    </div>

</asp:Content>