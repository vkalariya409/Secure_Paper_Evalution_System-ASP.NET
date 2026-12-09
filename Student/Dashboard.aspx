<%@ Page Title="Student Dashboard" Language="C#" MasterPageFile="~/Student/Student.master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Secure_Paper_Evalution_System.Student.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Student Dashboard - SecurePaper</title>
    <style>
        /* Page Header Styling */
        .sp-page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            background: #ffffff;
            padding: 20px 25px;
            border-radius: 12px;
            box-shadow: 0 2px 12px rgba(0, 0, 0, 0.05);
            margin-bottom: 24px;
            border-left: 4px solid #4f46e5;
        }

        .sp-page-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 4px;
        }

        .breadcrumb-item {
            font-size: 0.875rem;
            color: #64748b;
        }

        .breadcrumb-item.active {
            color: #4f46e5;
            font-weight: 600;
        }

        /* Primary Button Styling */
        .btn-sp-primary {
            background: #4f46e5;
            color: #ffffff;
            padding: 10px 18px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.9rem;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: all 0.25s ease;
            border: none;
        }

        .btn-sp-primary:hover {
            background: #4338ca;
            color: #ffffff;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.3);
        }

        /* Stat Cards Styling */
        .sp-stat-card {
            background: #ffffff;
            border-radius: 14px;
            padding: 22px;
            display: flex;
            align-items: center;
            gap: 18px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.04);
            border: 1px solid #f1f5f9;
            transition: transform 0.25s ease, box-shadow 0.25s ease;
            height: 100%;
        }

        .sp-stat-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
        }

        /* Stat Icons */
        .sp-stat-icon {
            width: 56px;
            height: 56px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            flex-shrink: 0;
        }

        .sp-stat-icon.primary {
            background: #eef2ff;
            color: #4f46e5;
        }

        .sp-stat-icon.warning {
            background: #fef3c7;
            color: #d97706;
        }

        .sp-stat-icon.success {
            background: #dcfce7;
            color: #16a34a;
        }

        .sp-stat-icon.secondary {
            background: #f3e8ff;
            color: #9333ea;
        }

        /* Stat Text & Numbers */
        .sp-stat-details h3 {
            font-size: 1.75rem;
            font-weight: 700;
            color: #0f172a;
            margin: 0 0 2px 0;
            line-height: 1.2;
        }

        .sp-stat-details p {
            margin: 0;
            font-size: 0.9rem;
            color: #64748b;
            font-weight: 500;
        }
    </style>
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