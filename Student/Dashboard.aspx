<%@ Page Title="Student Dashboard" Language="C#" MasterPageFile="~/Student/Student.master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Secure_Paper_Evalution_System.Student.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Student Dashboard - SecurePaper</title>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="sp-page-header">
        <div>
            <h1 class="sp-page-title">Student Dashboard</h1>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">Student</li>
                    <li class="breadcrumb-item active">Dashboard</li>
                </ol>
            </nav>
        </div>
        <a href="Upcoming_Exams.aspx" class="btn btn-sp-primary">
            <i class="bi bi-play-circle-fill"></i> View Upcoming Exams
        </a>
    </div>

    <div class="sp-content">
        <div class="row g-3">

            <div class="col-sm-6 col-xl-3">
                <div class="sp-stat-card">
                    <div class="sp-stat-icon primary">
                        <i class="bi bi-journal-bookmark-fill"></i>
                    </div>
                    <div class="sp-stat-details">
                        <h3>
                            <asp:Label ID="lblTotalSubjects" runat="server" Text="0"></asp:Label>
                        </h3>
                        <p>Total Subjects</p>
                    </div>
                </div>
            </div>

            <div class="col-sm-6 col-xl-3">
                <div class="sp-stat-card">
                    <div class="sp-stat-icon warning">
                        <i class="bi bi-calendar-event-fill"></i>
                    </div>
                    <div class="sp-stat-details">
                        <h3>
                            <asp:Label ID="lblUpcomingExams" runat="server" Text="0"></asp:Label>
                        </h3>
                        <p>Upcoming Exams</p>
                    </div>
                </div>
            </div>

            <div class="col-sm-6 col-xl-3">
                <div class="sp-stat-card">
                    <div class="sp-stat-icon success">
                        <i class="bi bi-check-circle-fill"></i>
                    </div>
                    <div class="sp-stat-details">
                        <h3>
                            <asp:Label ID="lblCompletedExams" runat="server" Text="0"></asp:Label>
                        </h3>
                        <p>Completed Exams</p>
                    </div>
                </div>
            </div>

            <div class="col-sm-6 col-xl-3">
                <div class="sp-stat-card">
                    <div class="sp-stat-icon secondary">
                        <i class="bi bi-trophy-fill"></i>
                    </div>
                    <div class="sp-stat-details">
                        <h3>
                            <asp:Label ID="lblAvailableResults" runat="server" Text="0"></asp:Label>
                        </h3>
                        <p>Available Results</p>
                    </div>
                </div>
            </div>

        </div>
    </div>

</asp:Content>