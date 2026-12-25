<%@ Page Title="Theory Examination" Language="C#" MasterPageFile="~/Student/Student.master" AutoEventWireup="true" CodeBehind="Theory_Exam.aspx.cs" Inherits="Secure_Paper_Evalution_System.Student.Theory_Exam" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Online Theory Examination - SecurePaper</title>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container py-4">

        <!-- Top Header & Timer -->
        <div class="d-flex flex-wrap align-items-center justify-content-between gap-3 mb-4">

            <div>
                <h4 class="fw-bold text-dark mb-1">
                    <asp:Label ID="lblExamTitle" runat="server" Text="Online Theory Examination"></asp:Label>
                </h4>

                <span class="small text-muted">
                    <asp:Label ID="lblSubject" runat="server"></asp:Label>
                </span>
            </div>

            <div class="d-flex align-items-center gap-2">

                <span class="badge-sp danger">
                    <i class="bi bi-exclamation-triangle-fill"></i>
                    Violations:
                    <asp:Label ID="lblViolationCount" runat="server" Text="0"></asp:Label>
                </span>

                <span class="badge-sp primary fs-6 px-3 py-2">
                    <i class="bi bi-stopwatch-fill"></i>
                    <asp:Label ID="lblExamTimer" runat="server" Text="--:--"></asp:Label>
                </span>

                <asp:Button ID="btnTopSubmit" runat="server"
                    Text="Submit Exam"
                    CssClass="btn btn-sp-primary btn-sm"
                    Visible="false"
                    OnClick="btnSubmitExam_Click" />

            </div>

        </div>

        <!-- 1. Ready / Time-Lock Security Card -->
        <asp:Panel ID="pnlStartCard" runat="server" Visible="true">
            <div class="card p-4 p-md-5 text-center mx-auto"
                style="max-width:640px;">

                <div class="sp-brand-icon mx-auto mb-3">
                    <i class="bi bi-file-earmark-lock2-fill"></i>
                </div>

                <h3 class="fw-bold mb-2">
                    <asp:Label ID="lblLockHeading" runat="server" Text="Ready to Start Theory Examination"></asp:Label>
                </h3>

                <p class="text-muted small mb-3">
                    Subject:
                    <strong><asp:Label ID="lblStartSubject" runat="server"></asp:Label></strong>
                    | Exam Date:
                    <strong><asp:Label ID="lblExamDate" runat="server"></asp:Label></strong>
                    | Schedule:
                    <strong><asp:Label ID="lblDuration" runat="server"></asp:Label></strong>
                </p>

                <asp:Label ID="lblLockMessage" runat="server"
                    CssClass="alert alert-warning d-block text-start small mb-4">
                </asp:Label>

                <asp:Button ID="btnStartExam" runat="server"
                    Text="Decrypt & Start Theory Examination"
                    CssClass="btn btn-sp-primary px-4 py-2 mx-auto"
                    Enabled="false"
                    OnClick="btnStartExam_Click" />

            </div>
        </asp:Panel>

        <!-- 2. Active Theory Examination Area -->
        <asp:Panel ID="pnlExamArea" runat="server" Visible="false">
            <div class="row g-4 mt-1">

                <!-- Left: AES-256 Decrypted Theory Question Paper PDF + Answer Sheet -->
                <div class="col-lg-8">

                    <div class="card mb-4">
                        <div class="card-header d-flex justify-content-between align-items-center">
                            <span class="fw-bold text-primary">
                                <i class="bi bi-file-earmark-pdf me-1"></i>
                                Theory Question Paper (AES-256 Decrypted)
                            </span>
                            <span class="small text-success fw-semibold">
                                <i class="bi bi-unlock-fill"></i> Protected Viewer
                            </span>
                        </div>
                        <div class="card-body p-2">
                            <iframe id="pdfTheoryFrame" runat="server"
                                style="width: 100%; height: 480px; border: 1px solid #e2e8f0; border-radius: 8px;">
                            </iframe>
                        </div>
                    </div>

                    <div class="card">
                        <div class="card-header d-flex justify-content-between">
                            <span class="fw-bold text-primary">
                                <i class="bi bi-pencil-square me-1"></i>
                                Theory Answer Sheet
                            </span>

                            <span class="small text-success fw-semibold">
                                <i class="bi bi-cloud-check"></i>
                                <asp:Label ID="lblSaveStatus" runat="server" Text="Ready to Write"></asp:Label>
                            </span>
                        </div>

                        <div class="card-body">

                            <asp:TextBox ID="txtTheoryAnswer" runat="server"
                                CssClass="form-control"
                                TextMode="MultiLine"
                                Rows="10"
                                placeholder="Write question numbers (e.g. Q.1, Q.2) and your detailed theory answers here...">
                            </asp:TextBox>

                            <div class="d-flex justify-content-end align-items-center mt-4 pt-3 border-top">
                                <asp:Button ID="btnSaveDraft" runat="server"
                                    Text="Save Answer Progress"
                                    CssClass="btn btn-sp-secondary me-2"
                                    OnClick="btnSaveDraft_Click" />

                                <asp:Button ID="btnSubmitMain" runat="server"
                                    Text="Submit Theory Exam"
                                    CssClass="btn btn-sp-primary"
                                    OnClick="btnSubmitExam_Click" />
                            </div>

                        </div>
                    </div>

                </div>

                <!-- Right Sidebar: Submit & Activity Log -->
                <div class="col-lg-4">

                    <div class="card mb-3">
                        <div class="card-header">
                            Exam Controls &amp; Security
                        </div>

                        <div class="card-body">
                            <p class="small text-muted mb-3">
                                <i class="bi bi-shield-exclamation text-danger me-1"></i>
                                Do not switch tabs or press <strong>Alt+Tab</strong>. 3 violations will auto-submit your exam.
                            </p>

                            <div class="d-grid">
                                <asp:Button ID="btnSideSubmit" runat="server"
                                    Text="Submit Exam"
                                    CssClass="btn btn-sp-primary"
                                    OnClick="btnSubmitExam_Click" />
                            </div>
                        </div>
                    </div>

                    <div class="card">

                        <div class="card-header">
                            <i class="bi bi-activity text-primary me-1"></i>
                            Examination Activity Log
                        </div>

                        <div class="card-body small">

                            <asp:GridView ID="gvActivityLog" runat="server"
                                AutoGenerateColumns="False"
                                CssClass="table table-sm table-hover"
                                GridLines="None"
                                EmptyDataText="No examination activity available.">

                                <Columns>
                                    <asp:BoundField DataField="ActivityTime" HeaderText="Time" />
                                    <asp:BoundField DataField="ActivityDescription" HeaderText="Activity" />
                                </Columns>

                            </asp:GridView>

                        </div>

                    </div>

                </div>

            </div>
        </asp:Panel>

        <!-- 3. Submitted Confirmation Card -->
        <asp:Panel ID="pnlResultCard" runat="server" Visible="false">
            <div class="card p-4 p-md-5 text-center mx-auto" style="max-width:560px;">
                <div class="text-success fs-1 mb-2"><i class="bi bi-check-circle-fill"></i></div>
                <h3 class="fw-bold mb-2">Theory Exam Submitted!</h3>
                <p class="text-muted mb-3">Your theory answer sheet has been securely recorded for evaluator grading.</p>
                <a href="Exam_History.aspx" class="btn btn-sp-primary mt-2">View Exam History</a>
            </div>
        </asp:Panel>

    </div>

    <!-- Auto Countdown Timer & Tab-Switch / Alt+Tab Violation Detection -->
    <asp:HiddenField ID="hfEndTime" runat="server" />
    <asp:HiddenField ID="hfViolationCount" runat="server" Value="0" />
    <asp:Button ID="btnLogViolation" runat="server" Style="display:none;" OnClick="btnLogViolation_Click" CausesValidation="false" />

    <script type="text/javascript">
        var endTimeStr = document.getElementById('<%= hfEndTime.ClientID %>').value;
        var isExamActive = (endTimeStr !== "" && endTimeStr !== null);
        var lastViolationTime = 0;

        if (isExamActive) {
            var countDownDate = new Date(endTimeStr).getTime();
            var timerInterval = setInterval(function () {
                var now = new Date().getTime();
                var distance = countDownDate - now;

                if (distance <= 0) {
                    clearInterval(timerInterval);
                    document.getElementById('<%= lblExamTimer.ClientID %>').innerHTML = "00:00";
                    document.getElementById('<%= btnSideSubmit.ClientID %>').click();
                } else {
                    var minutes = Math.floor((distance % (1000 * 60 * 60)) / (1000 * 60));
                    var seconds = Math.floor((distance % (1000 * 60)) / 1000);
                    document.getElementById('<%= lblExamTimer.ClientID %>').innerHTML =
                        (minutes < 10 ? "0" : "") + minutes + ":" + (seconds < 10 ? "0" : "") + seconds;
                }
            }, 1000);
        }

        function triggerViolation(reason) {
            if (!isExamActive) return;

            var now = new Date().getTime();
            if (now - lastViolationTime < 1500) return;
            lastViolationTime = now;

            var hfCount = document.getElementById('<%= hfViolationCount.ClientID %>');
            var count = parseInt(hfCount.value || "0") + 1;
            hfCount.value = count;
            document.getElementById('<%= lblViolationCount.ClientID %>').innerText = count;

            if (count >= 3) {
                alert("SECURITY VIOLATION (" + count + "/3): " + reason + "\nMaximum limit reached! Your theory exam is being auto-submitted.");
                document.getElementById('<%= btnSideSubmit.ClientID %>').click();
            } else {
                alert("WARNING! Violation (" + count + "/3): " + reason + "\nDo NOT switch tabs or press Alt+Tab during the exam.");
                document.getElementById('<%= btnLogViolation.ClientID %>').click();
            }
        }

        document.addEventListener("visibilitychange", function () {
            if (document.hidden && isExamActive) {
                triggerViolation("Browser Tab Switched or Minimized");
            }
        });

        window.addEventListener("blur", function () {
            if (isExamActive) {
                setTimeout(function () {
                    if (document.activeElement && document.activeElement.tagName === "IFRAME") {
                        return;
                    }
                    if (!document.hasFocus()) {
                        triggerViolation("Window Focus Lost (Alt+Tab or External App Opened)");
                    }
                }, 150);
            }
        });
    </script>

</asp:Content>