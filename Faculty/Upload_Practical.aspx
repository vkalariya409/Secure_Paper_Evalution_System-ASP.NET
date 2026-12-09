<%@ Page Title="" Language="C#" MasterPageFile="~/Faculty/Faculty.Master" AutoEventWireup="true" CodeBehind="Upload_Practical.aspx.cs" Inherits="Secure_Paper_Evalution_System.Faculty.Upload_Practical" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Upload Practical
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageTitle" runat="server">
    Upload Practical
    <span class="text-muted small ms-2">/ Lab Problem Set</span>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <li class="breadcrumb-item">
        <asp:HyperLink ID="lnkDashboard" runat="server" NavigateUrl="~/Faculty/Dashboard.aspx">
            Dashboard
        </asp:HyperLink>
    </li>
    <li class="breadcrumb-item active">Upload Practical</li>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="PageActions" runat="server">
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="card">
        <div class="card-header">
            <i class="bi bi-code-square text-primary me-2"></i>
            Practical Exam Submission
        </div>

        <div class="card-body">

            <div class="row g-3">

                <div class="col-md-6">
                    <label class="form-label fw-semibold">Practical Exam Name</label>
                    <asp:TextBox ID="txtPracticalName" runat="server"
                        CssClass="form-control"
                        placeholder="Enter practical exam name">
                    </asp:TextBox>
                </div>

                <div class="col-md-6">
                    <label class="form-label fw-semibold">Subject</label>
                    <asp:DropDownList ID="ddlSubject" runat="server"
                        CssClass="form-select">
                        <asp:ListItem Value="">-- Select Subject --</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="col-12">
                    <label class="form-label fw-semibold">Practical Details</label>
                    <asp:TextBox ID="txtPracticalDetails" runat="server"
                        CssClass="form-control"
                        TextMode="MultiLine"
                        Rows="3"
                        placeholder="Describe lab tasks, constraints, and evaluation criteria...">
                    </asp:TextBox>
                </div>

                <div class="col-12">
                    <label class="form-label fw-semibold">File Upload (PDF)</label>
                    <asp:FileUpload ID="filePractical" runat="server"
                        CssClass="form-control" />
                </div>

            </div>

            <div class="mt-4 p-3 rounded-3 border bg-light">

                <div class="d-flex justify-content-between align-items-center mb-2">
                    <strong class="small">Encryption Status</strong>

                    <asp:Label ID="lblEncryptionStatus" runat="server"
                        CssClass="badge-sp warning"
                        Text="Waiting for File">
                    </asp:Label>
                </div>

                <div class="small text-muted">

                    <div class="mb-2">
                        Selected:
                        <asp:Label ID="lblOriginalFileName" runat="server"
                            Text="-">
                        </asp:Label>
                    </div>

                    <div class="mb-2">
                        Output:
                        <asp:Label ID="lblEncryptedFileName" runat="server"
                            Text="-">
                        </asp:Label>
                    </div>

                    <div>
                        Approval:
                        <span class="badge-sp warning">Pending Admin Approval</span>
                    </div>

                </div>

            </div>

            <div class="mt-4 d-flex justify-content-end">

                <asp:Button ID="btnSubmitPractical" runat="server"
                    Text="Submit for Admin Approval"
                    CssClass="btn btn-sp-primary px-4"
                    Enabled="false" />

            </div>

        </div>
    </div>

</asp:Content>