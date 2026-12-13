<%@ Page Title="Subjects" Language="C#" MasterPageFile="~/Student/Student.master" AutoEventWireup="true" CodeBehind="Subjects.aspx.cs" Inherits="Secure_Paper_Evalution_System.Student.Subjects" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Subjects - SecurePaper Student</title>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="sp-page-header">
        <div>
            <h1 class="sp-page-title">My Subjects</h1>

            <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="Dashboard.aspx">Dashboard</a>
                    </li>
                    <li class="breadcrumb-item active">Subjects</li>
                </ol>
            </nav>
        </div>
    </div>

    <div class="sp-content">

        <div class="row g-4">

            <asp:DataList ID="dlSubjects" runat="server"
                RepeatColumns="3"
                RepeatDirection="Horizontal"
                CssClass="w-100">

                <ItemTemplate>

                    <div class="col-12 p-2">

                        <div class="card h-100">

                            <div class="card-body">

                                <div class="sp-brand-icon mb-3">
                                    <i class="bi bi-journal-bookmark-fill"></i>
                                </div>

                                <h5 class="fw-bold mb-2">
                                    <%# Eval("SubjectName") %>
                                </h5>

                                <p class="text-muted small mb-2">
                                    Subject Code:
                                    <%# Eval("SubjectCode") %>
                                </p>

                                <p class="text-muted small mb-2">
                                    Department:
                                    <%# Eval("Department") %>
                                </p>

                                <p class="text-muted small mb-3">
                                    Semester:
                                    <%# Eval("Semester") %>
                                </p>

                                <div class="d-flex flex-wrap gap-2">

                                    <asp:HyperLink ID="lnkQuiz" runat="server"
                                        NavigateUrl='<%# "Quiz.aspx?Subject=" + Server.UrlEncode(Eval("SubjectName").ToString()) %>'
                                        CssClass="btn btn-sm btn-sp-primary">
                                        <i class="bi bi-laptop"></i> Quiz
                                    </asp:HyperLink>

                                    <asp:HyperLink ID="lnkTheory" runat="server"
                                        NavigateUrl='<%# "Theory_Exam.aspx?Subject=" + Server.UrlEncode(Eval("SubjectName").ToString()) %>'
                                        CssClass="btn btn-sm btn-sp-secondary">
                                        <i class="bi bi-file-earmark-text"></i> Theory
                                    </asp:HyperLink>

                                    <asp:HyperLink ID="lnkPractical" runat="server"
                                        NavigateUrl='<%# "Practical.aspx?Subject=" + Server.UrlEncode(Eval("SubjectName").ToString()) %>'
                                        CssClass="btn btn-sm btn-sp-secondary">
                                        <i class="bi bi-code-square"></i> Practical
                                    </asp:HyperLink>

                                </div>

                            </div>

                        </div>

                    </div>

                </ItemTemplate>

            </asp:DataList>

        </div>

        <div class="card mt-4">

            <div class="card-header">
                <i class="bi bi-folder2-open text-primary me-2"></i>
                Study Materials &amp; Practical Files
            </div>

            <div class="card-body">

                <asp:GridView ID="gvStudyMaterials" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-hover align-middle"
                    GridLines="None"
                    EmptyDataText="No study materials or practical files available.">

                    <Columns>

                        <asp:BoundField DataField="FileName"
                            HeaderText="File Name" />

                        <asp:BoundField DataField="SubjectName"
                            HeaderText="Subject" />

                        <asp:BoundField DataField="FileType"
                            HeaderText="File Type" />

                        <asp:TemplateField HeaderText="Download">
                            <ItemTemplate>
                                <asp:HyperLink ID="lnkMaterial" runat="server"
                                    NavigateUrl='<%# Eval("FilePath") %>'
                                    CssClass="btn btn-sm btn-sp-secondary"
                                    Target="_blank">
                                    <i class="bi bi-download"></i> View File
                                </asp:HyperLink>
                            </ItemTemplate>
                        </asp:TemplateField>

                    </Columns>

                </asp:GridView>

            </div>

        </div>

    </div>

</asp:Content>