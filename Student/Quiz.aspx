<%@ Page Title="Online Quiz Examination" Language="C#" MasterPageFile="~/Student/Student.master" AutoEventWireup="true" CodeBehind="Quiz.aspx.cs" Inherits="Secure_Paper_Evalution_System.Student.Quiz" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Online Quiz Examination - SecurePaper</title>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container py-4">

        <!-- Top Header & Timer -->
        <div class="d-flex flex-wrap align-items-center justify-content-between gap-3 mb-4">
            <div>
                <h4 class="fw-bold text-dark mb-1">
                    <asp:Label ID="lblExamTitle" runat="server" Text="Online Quiz Examination"></asp:Label>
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
            <div class="card p-4 p-md-5 text-center mx-auto" style="max-width:640px;">

                <div class="sp-brand-icon mx-auto mb-3">
                    <i class="bi bi-shield-lock-fill"></i>
                </div>

                <h3 class="fw-bold mb-2">
                    <asp:Label ID="lblLockHeading" runat="server" Text="Ready to Start Online Quiz"></asp:Label>
                </h3>

                <p class="text-muted small mb-3">
                    Subject:
                    <strong><asp:Label ID="lblStartSubject" runat="server"></asp:Label></strong>
                    | Questions:
                    <strong><asp:Label ID="lblTotalQuestions" runat="server"></asp:Label></strong>
                    | Schedule:
                    <strong><asp:Label ID="lblDuration" runat="server"></asp:Label></strong>
                </p>

                <!-- Encryption / Time-Lock Status Message -->
                <asp:Label ID="lblLockMessage" runat="server"
                    CssClass="alert alert-warning d-block text-start small mb-4">
                </asp:Label>

                <asp:Button ID="btnStartExam" runat="server"
                    Text="Decrypt & Start Online Quiz"
                    CssClass="btn btn-sp-primary px-4 py-2 mx-auto"
                    Enabled="false"
                    OnClick="btnStartExam_Click" />

            </div>
        </asp:Panel>

        <!-- 2. Active Decrypted Quiz Area -->
        <asp:Panel ID="pnlExamArea" runat="server" Visible="false">
            <div class="row g-4 mt-1">

                <div class="col-lg-8">
                    <div class="card">

                        <div class="card-header d-flex justify-content-between">
                            <span class="fw-bold text-primary">
                                Question
                                <asp:Label ID="lblCurrentQuestion" runat="server"></asp:Label>
                            </span>

                            <span class="small text-success fw-semibold">
                                <i class="bi bi-unlock-fill"></i>
                                <asp:Label ID="lblSaveStatus" runat="server" Text="AES-256 Decrypted"></asp:Label>
                            </span>
                        </div>

                        <div class="card-body">

                            <asp:Label ID="lblQuestionText" runat="server"
                                CssClass="fw-bold fs-5 d-block mb-4">
                            </asp:Label>

                            <asp:RadioButtonList ID="rblOptions" runat="server"
                                CssClass="sp-exam-option"
                                RepeatDirection="Vertical">
                            </asp:RadioButtonList>

                            <div class="d-flex justify-content-between align-items-center mt-4 pt-3 border-top">

                                <asp:Button ID="btnPreviousQuestion" runat="server"
                                    Text="Previous"
                                    CssClass="btn btn-sp-secondary"
                                    OnClick="btnPreviousQuestion_Click" />

                                <asp:Button ID="btnNextQuestion" runat="server"
                                    Text="Save & Next"
                                    CssClass="btn btn-sp-primary"
                                    OnClick="btnNextQuestion_Click" />

                            </div>

                        </div>
                    </div>
                </div>

                <!-- Right Sidebar: Navigation & Activity Log -->
                <div class="col-lg-4">

                    <div class="card mb-3">
                        <div class="card-header">
                            Question Navigation
                        </div>

                        <div class="card-body">

                            <asp:DataList ID="dlQuestionNavigation" runat="server"
                                RepeatColumns="5"
                                RepeatDirection="Horizontal"
                                CssClass="w-100"
                                OnItemCommand="dlQuestionNavigation_ItemCommand">

                                <ItemTemplate>
                                    <div class="p-1">
                                        <asp:LinkButton ID="lnkQuestionNumber" runat="server"
                                            Text='<%# Eval("QuestionNumber") %>'
                                            CommandName="JumpQ"
                                            CommandArgument='<%# Container.ItemIndex %>'
                                            CssClass="btn btn-sm btn-outline-primary">
                                        </asp:LinkButton>
                                    </div>
                                </ItemTemplate>

                            </asp:DataList>

                            <div class="mt-3 pt-3 border-top d-grid">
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

        <!-- 3. Submitted Result Summary Card -->
        <asp:Panel ID="pnlResultCard" runat="server" Visible="false">
            <div class="card p-4 p-md-5 text-center mx-auto" style="max-width:560px;">
                <div class="text-success fs-1 mb-2"><i class="bi bi-check-circle-fill"></i></div>
                <h3 class="fw-bold mb-2">Quiz Submitted Successfully!</h3>
                <p class="text-muted mb-3">Your answers have been evaluated and recorded securely.</p>
                <div class="alert alert-success fw-bold fs-5">
                    <asp:Label ID="lblFinalScore" runat="server"></asp:Label>
                </div>
                <a href="Dashboard.aspx" class="btn btn-sp-primary mt-2">Back to Dashboard</a>
            </div>
        </asp:Panel>

    </div>

    <!-- Auto Countdown Timer & Tab-Switch Violation Detection -->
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
                alert("SECURITY VIOLATION (" + count + "/3): " + reason + "\nMaximum limit reached! Your quiz is being auto-submitted.");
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
                triggerViolation("Window Focus Lost (Alt+Tab or External App Opened)");
            }
        });
    </script>

</asp:Content>