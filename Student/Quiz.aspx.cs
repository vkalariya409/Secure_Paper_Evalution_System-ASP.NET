using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Student
{
    public partial class Quiz : System.Web.UI.Page
    {
        User_bl emp;
        SqlConnection con;
        SqlDataAdapter da;
        SqlCommand cmd;
        DataSet ds;

        void startcon()
        {
            emp = new User_bl();
            con = emp.getcon();
        }

        void AddLog(string msg)//live record batavva mate
        {
            DataSet dsLog = ViewState["ActivityLog"] as DataSet;
            if (dsLog == null)
            {
                dsLog = new DataSet();
                dsLog.Tables.Add();
                dsLog.Tables[0].Columns.Add("ActivityTime");
                dsLog.Tables[0].Columns.Add("ActivityDescription");
            }
            dsLog.Tables[0].Rows.Add(DateTime.Now.ToString("hh:mm:ss tt"), msg);
            ViewState["ActivityLog"] = dsLog;
            gvActivityLog.DataSource = dsLog;
            gvActivityLog.DataBind();
        }

        bool IsAlreadyAttempted(int paperId)
        {
            string name = Session["FullName"] != null ? Session["FullName"].ToString() : "";
            cmd = new SqlCommand("select count(*) from QuizResult_tbl where PaperID=" + paperId + " and StudentName='" + name + "'", con);
            int count = Convert.ToInt32(cmd.ExecuteScalar());
            return count > 0;
        }

        void LoadQuizSchedule()
        {
            startcon();

            string name = Session["FullName"] != null ? Session["FullName"].ToString() : "";
            string notAttempted = " and PaperID not in (select isnull(PaperID,0) from QuizResult_tbl where StudentName='" + name + "')";

            if (Request.QueryString["PaperID"] != null)
            {
                int pid = Convert.ToInt32(Request.QueryString["PaperID"]);
                if (IsAlreadyAttempted(pid))
                {
                    lblLockHeading.Text = "Quiz Already Completed";
                    lblLockMessage.CssClass = "alert alert-info d-block text-start small mb-4";
                    lblLockMessage.Text = "You have already submitted this quiz.";
                    btnStartExam.Enabled = false;
                    return;
                }
                da = new SqlDataAdapter("select * from QuestionPaper_tbl where PaperID=" + pid + " and ExamType='Quiz' and ApprovalStatus='Approved'", con);
            }
            else if (Request.QueryString["Subject"] != null)
            {
                string subj = Request.QueryString["Subject"].ToString();
                da = new SqlDataAdapter("select top 1 * from QuestionPaper_tbl where Subject='" + subj + "' and ExamType='Quiz' and ApprovalStatus='Approved'" + notAttempted + " order by PaperID desc", con);
            }
            else
            {
                da = new SqlDataAdapter("select top 1 * from QuestionPaper_tbl where ExamType='Quiz' and ApprovalStatus='Approved'" + notAttempted + " order by PaperID desc", con);
            }

            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count == 0)
            {
                lblLockHeading.Text = "No Approved Quiz Available";
                lblLockMessage.Text = "Currently there is no approved online quiz scheduled.";
                btnStartExam.Enabled = false;
                return;
            }

            int paperId = Convert.ToInt32(ds.Tables[0].Rows[0]["PaperID"]);
            string paperName = ds.Tables[0].Rows[0]["PaperName"].ToString();
            string subject = ds.Tables[0].Rows[0]["Subject"].ToString();
            string examDate = ds.Tables[0].Rows[0]["ExamDate"].ToString();
            string startTime = ds.Tables[0].Rows[0]["StartTime"].ToString();
            string endTime = ds.Tables[0].Rows[0]["EndTime"].ToString();

            ViewState["PaperID"] = paperId;
            ViewState["ExamDate"] = examDate;
            ViewState["StartTime"] = startTime;
            ViewState["EndTime"] = endTime;

            lblExamTitle.Text = paperName;
            lblSubject.Text = "Subject: " + subject;
            lblStartSubject.Text = subject;
            lblDuration.Text = examDate + " (" + startTime + " - " + endTime + ")";

            DataSet dsQ = emp.select_quiz_questions(paperId);
            lblTotalQuestions.Text = dsQ.Tables[0].Rows.Count.ToString();

            // Check Time-Lock via User_bl.IsExamTimeActive
            if (emp.IsExamTimeActive(examDate, startTime, endTime))
            {
                lblLockHeading.Text = "Quiz Unlocked & Ready";
                lblLockMessage.CssClass = "alert alert-success d-block text-start small mb-4";
                lblLockMessage.Text = "Exam window is ACTIVE! Click below to decrypt the AES-256 encrypted question paper and begin.";
                btnStartExam.Enabled = true;
            }
            else
            {
                lblLockHeading.Text = "Paper Encrypted & Time-Locked";
                lblLockMessage.CssClass = "alert alert-warning d-block text-start small mb-4";
                lblLockMessage.Text = "This paper is encrypted with AES-256. It will automatically unlock on <b>" + examDate + "</b> between <b>" + startTime + "</b> and <b>" + endTime + "</b>.";
                btnStartExam.Enabled = false;
            }
        }

        void SaveCurrentAnswer()
        {
            ds = ViewState["DecryptedQuiz"] as DataSet;
            int idx = Convert.ToInt32(ViewState["CurrentIndex"]);

            if (ds != null && rblOptions.SelectedIndex != -1)
            {
                ds.Tables[0].Rows[idx]["StudentAnswer"] = rblOptions.SelectedValue;
                ViewState["DecryptedQuiz"] = ds;
                lblSaveStatus.Text = "Answer Saved (" + DateTime.Now.ToString("hh:mm:ss") + ")";
            }
        }

        void DisplayQuestion(int index)
        {
            ds = ViewState["DecryptedQuiz"] as DataSet;
            if (ds == null || ds.Tables[0].Rows.Count == 0) return;

            ViewState["CurrentIndex"] = index;
            lblCurrentQuestion.Text = (index + 1) + " of " + ds.Tables[0].Rows.Count;
            lblQuestionText.Text = ds.Tables[0].Rows[index]["QuestionStatement"].ToString();

            rblOptions.Items.Clear();
            rblOptions.Items.Add(new ListItem("A. " + ds.Tables[0].Rows[index]["OptionA"].ToString(), "A"));
            rblOptions.Items.Add(new ListItem("B. " + ds.Tables[0].Rows[index]["OptionB"].ToString(), "B"));
            rblOptions.Items.Add(new ListItem("C. " + ds.Tables[0].Rows[index]["OptionC"].ToString(), "C"));
            rblOptions.Items.Add(new ListItem("D. " + ds.Tables[0].Rows[index]["OptionD"].ToString(), "D"));

            string savedAns = ds.Tables[0].Rows[index]["StudentAnswer"].ToString();
            if (!string.IsNullOrEmpty(savedAns))
            {
                rblOptions.SelectedValue = savedAns;
            }

            btnPreviousQuestion.Enabled = (index > 0);
            btnNextQuestion.Text = (index == ds.Tables[0].Rows.Count - 1) ? "Save Answer" : "Save & Next";
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
            if (!IsPostBack)
            {
                LoadQuizSchedule();
            }
        }

        protected void btnStartExam_Click(object sender, EventArgs e)
        {
            int paperId = Convert.ToInt32(ViewState["PaperID"]);
            string examDate = ViewState["ExamDate"].ToString();
            string startTime = ViewState["StartTime"].ToString();
            string endTime = ViewState["EndTime"].ToString();

            if (!emp.IsExamTimeActive(examDate, startTime, endTime))
            {
                Response.Write("<script>alert('Exam time is not active!');</script>");
                return;
            }

            startcon();
            ds = emp.select_quiz_questions(paperId);
            ds.Tables[0].Columns.Add("StudentAnswer");

            // Decrypt All Questions in DataSet Only During Exam Window
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                ds.Tables[0].Rows[i]["QuestionStatement"] = emp.DecryptText(ds.Tables[0].Rows[i]["QuestionStatement"].ToString());
                ds.Tables[0].Rows[i]["OptionA"] = emp.DecryptText(ds.Tables[0].Rows[i]["OptionA"].ToString());
                ds.Tables[0].Rows[i]["OptionB"] = emp.DecryptText(ds.Tables[0].Rows[i]["OptionB"].ToString());
                ds.Tables[0].Rows[i]["OptionC"] = emp.DecryptText(ds.Tables[0].Rows[i]["OptionC"].ToString());
                ds.Tables[0].Rows[i]["OptionD"] = emp.DecryptText(ds.Tables[0].Rows[i]["OptionD"].ToString());
                ds.Tables[0].Rows[i]["CorrectAnswer"] = emp.DecryptText(ds.Tables[0].Rows[i]["CorrectAnswer"].ToString());
                ds.Tables[0].Rows[i]["StudentAnswer"] = "";
            }

            ViewState["DecryptedQuiz"] = ds;

            dlQuestionNavigation.DataSource = ds;
            dlQuestionNavigation.DataBind();

            pnlStartCard.Visible = false;
            pnlExamArea.Visible = true;
            btnTopSubmit.Visible = true;

            // Set Countdown End Time for JS Timer
            hfEndTime.Value = DateTime.Parse(examDate + " " + endTime).ToString("yyyy-MM-ddTHH:mm:ss");
            hfViolationCount.Value = "0";
            ViewState["LoggedViolations"] = 0;

            emp.record_exam_start(lblExamTitle.Text);

            AddLog("Paper Decrypted & Quiz Started");
            DisplayQuestion(0);
        }

        protected void btnLogViolation_Click(object sender, EventArgs e)
        {
            int count = Convert.ToInt32(hfViolationCount.Value);
            lblViolationCount.Text = count.ToString();

            int logged = ViewState["LoggedViolations"] != null ? Convert.ToInt32(ViewState["LoggedViolations"]) : 0;
            if (count > logged)
            {
                startcon();
                for (int i = logged; i < count; i++)
                {
                    emp.record_tab_violation(lblExamTitle.Text);
                }
                ViewState["LoggedViolations"] = count;
            }

            AddLog("Security Warning #" + count + ": Tab Switch / Alt+Tab Detected");
        }

        protected void btnPreviousQuestion_Click(object sender, EventArgs e)
        {
            SaveCurrentAnswer();
            int idx = Convert.ToInt32(ViewState["CurrentIndex"]);
            if (idx > 0)
            {
                DisplayQuestion(idx - 1);
            }
        }

        protected void btnNextQuestion_Click(object sender, EventArgs e)
        {
            SaveCurrentAnswer();
            ds = ViewState["DecryptedQuiz"] as DataSet;
            int idx = Convert.ToInt32(ViewState["CurrentIndex"]);

            if (idx < ds.Tables[0].Rows.Count - 1)
            {
                DisplayQuestion(idx + 1);
            }
        }

        protected void dlQuestionNavigation_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "JumpQ")
            {
                SaveCurrentAnswer();
                int idx = Convert.ToInt32(e.CommandArgument);
                DisplayQuestion(idx);
            }
        }

        protected void btnSubmitExam_Click(object sender, EventArgs e)
        {
            SaveCurrentAnswer();
            ds = ViewState["DecryptedQuiz"] as DataSet;
            if (ds == null) return;

            int totalQ = ds.Tables[0].Rows.Count;
            int correctCount = 0;
            int totalMarks = 0;
            int obtainedMarks = 0;

            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                int m = Convert.ToInt32(ds.Tables[0].Rows[i]["Marks"]);
                totalMarks += m;

                if (ds.Tables[0].Rows[i]["StudentAnswer"].ToString() == ds.Tables[0].Rows[i]["CorrectAnswer"].ToString())
                {
                    correctCount++;
                    obtainedMarks += m;
                }
            }

            int paperId = Convert.ToInt32(ViewState["PaperID"]);
            string studentName = Session["FullName"] != null ? Session["FullName"].ToString() : "Student";
            string enrollment = Session["EnrollmentNo"] != null ? Session["EnrollmentNo"].ToString() : "N/A";

            startcon();

            // Record any unlogged violation (e.g., 3rd violation auto-submit)
            int count = 0;
            int.TryParse(hfViolationCount.Value, out count);
            int logged = ViewState["LoggedViolations"] != null ? Convert.ToInt32(ViewState["LoggedViolations"]) : 0;
            for (int i = logged; i < count; i++)
            {
                emp.record_tab_violation(lblExamTitle.Text);
            }
            emp.record_exam_complete(lblExamTitle.Text);

            cmd = new SqlCommand("insert into QuizResult_tbl (PaperID, StudentName, EnrollmentNo, TotalQuestions, CorrectAnswers, TotalMarks, ObtainedMarks, SubmittedDate) values (" + paperId + ", '" + studentName + "', '" + enrollment + "', " + totalQ + ", " + correctCount + ", " + totalMarks + ", " + obtainedMarks + ", '" + DateTime.Now.ToString("yyyy-MM-dd HH:mm") + "')", con);
            cmd.ExecuteNonQuery();

            hfEndTime.Value = "";
            pnlExamArea.Visible = false;
            btnTopSubmit.Visible = false;
            pnlResultCard.Visible = true;
            lblFinalScore.Text = "Score: " + obtainedMarks + " / " + totalMarks + " (" + correctCount + " of " + totalQ + " Correct)";
        }
    }
}