<%@ Page Title="" Language="C#" MasterPageFile="~/Evalutor/Evalutor.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Secure_Paper_Evalution_System.Evalutor.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Evaluator Dashboard
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Evaluator Dashboard
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb mb-0">
            <li class="breadcrumb-item">
                <asp:HyperLink ID="lnkEvaluator" runat="server"
                    NavigateUrl="~/Evalutor/Dashboard.aspx">
                    Evaluator
                </asp:HyperLink>
            </li>
            <li class="breadcrumb-item active">Dashboard</li>
        </ol>
    </nav>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
    <asp:HyperLink ID="lnkStartEvaluation" runat="server"
        NavigateUrl="~/Evalutor/Paper_Evaluation.aspx"
        CssClass="btn btn-sp-primary">

        <i class="bi bi-play-circle-fill me-1"></i>
        Start Paper Evaluation

    </asp:HyperLink>
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Dashboard Statistics -->
    <div class="row g-3">

        <!-- Assigned Exams -->
        <div class="col-sm-6 col-xl-4">
            <div class="sp-stat-card">

                <div class="sp-stat-icon primary">
                    <i class="bi bi-journal-check"></i>
                </div>

                <div class="sp-stat-details">
                    <h3>
                        <asp:Label ID="lblAssignedExams" runat="server"></asp:Label>
                    </h3>
                    <p>Assigned Exams</p>
                </div>

            </div>
        </div>

        <!-- Pending Evaluations -->
        <div class="col-sm-6 col-xl-4">
            <div class="sp-stat-card">

                <div class="sp-stat-icon warning">
                    <i class="bi bi-hourglass-split"></i>
                </div>

                <div class="sp-stat-details">
                    <h3>
                        <asp:Label ID="lblPendingEvaluations" runat="server"></asp:Label>
                    </h3>
                    <p>Pending Evaluations</p>
                </div>

            </div>
        </div>

        <!-- Completed Evaluations -->
        <div class="col-sm-6 col-xl-4">
            <div class="sp-stat-card">

                <div class="sp-stat-icon success">
                    <i class="bi bi-check-circle-fill"></i>
                </div>

                <div class="sp-stat-details">
                    <h3>
                        <asp:Label ID="lblCompletedEvaluations" runat="server"></asp:Label>
                    </h3>
                    <p>Completed Evaluations</p>
                </div>

            </div>
        </div>

    </div>

</asp:Content>