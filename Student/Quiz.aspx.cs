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
            DataTable dtLog = ViewState["ActivityLog"] as DataTable;
            if (dtLog == null)
            {
                dtLog = new DataTable();
                dtLog.Columns.Add("ActivityTime");
                dtLog.Columns.Add("ActivityDescription");
            }
            dtLog.Rows.Add(DateTime.Now.ToString("hh:mm:ss tt"), msg);
            ViewState["ActivityLog"] = dtLog;
            gvActivityLog.DataSource = dtLog;
            gvActivityLog.DataBind();
        }

        void LoadQuizSchedule()
        {
            startcon();

            // QueryString ma PaperID hoy to te, nahi to latest Approved Quiz lese
            if (Request.QueryString["PaperID"] != null)
            {
                int pid = Convert.ToInt32(Request.QueryString["PaperID"]);
                da = new SqlDataAdapter("select * from QuestionPaper_tbl where PaperID=" + pid + " and ExamType='Quiz' and ApprovalStatus='Approved'", con);
            }
            else
            {
                da = new SqlDataAdapter("select top 1 * from QuestionPaper_tbl where ExamType='Quiz' and ApprovalStatus='Approved' order by PaperID desc", con);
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
            DataTable dtDecrypted = ViewState["DecryptedQuiz"] as DataTable;
            int idx = Convert.ToInt32(ViewState["CurrentIndex"]);

            if (dtDecrypted != null && rblOptions.SelectedIndex != -1)
            {
                dtDecrypted.Rows[idx]["StudentAnswer"] = rblOptions.SelectedValue;
                ViewState["DecryptedQuiz"] = dtDecrypted;
                lblSaveStatus.Text = "Answer Saved (" + DateTime.Now.ToString("hh:mm:ss") + ")";
            }
        }

        void DisplayQuestion(int index)
        {
            DataTable dtDecrypted = ViewState["DecryptedQuiz"] as DataTable;
            if (dtDecrypted == null || dtDecrypted.Rows.Count == 0) return;

            ViewState["CurrentIndex"] = index;
            lblCurrentQuestion.Text = (index + 1) + " of " + dtDecrypted.Rows.Count;
            lblQuestionText.Text = dtDecrypted.Rows[index]["QuestionStatement"].ToString();

            rblOptions.Items.Clear();
            rblOptions.Items.Add(new ListItem("A. " + dtDecrypted.Rows[index]["OptionA"].ToString(), "A"));
            rblOptions.Items.Add(new ListItem("B. " + dtDecrypted.Rows[index]["OptionB"].ToString(), "B"));
            rblOptions.Items.Add(new ListItem("C. " + dtDecrypted.Rows[index]["OptionC"].ToString(), "C"));
            rblOptions.Items.Add(new ListItem("D. " + dtDecrypted.Rows[index]["OptionD"].ToString(), "D"));

            string savedAns = dtDecrypted.Rows[index]["StudentAnswer"].ToString();
            if (!string.IsNullOrEmpty(savedAns))
            {
                rblOptions.SelectedValue = savedAns;
            }

            btnPreviousQuestion.Enabled = (index > 0);
            btnNextQuestion.Text = (index == dtDecrypted.Rows.Count - 1) ? "Save Answer" : "Save & Next";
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
            DataSet dsEnc = emp.select_quiz_questions(paperId);

            // Decrypt All Questions in Memory Only During Exam Window
            DataTable dtDecrypted = new DataTable();
            dtDecrypted.Columns.Add("QID");
            dtDecrypted.Columns.Add("QuestionNumber");
            dtDecrypted.Columns.Add("QuestionStatement");
            dtDecrypted.Columns.Add("OptionA");
            dtDecrypted.Columns.Add("OptionB");
            dtDecrypted.Columns.Add("OptionC");
            dtDecrypted.Columns.Add("OptionD");
            dtDecrypted.Columns.Add("CorrectAnswer");
            dtDecrypted.Columns.Add("Marks");
            dtDecrypted.Columns.Add("StudentAnswer");

            for (int i = 0; i < dsEnc.Tables[0].Rows.Count; i++)
            {
                dtDecrypted.Rows.Add(
                    dsEnc.Tables[0].Rows[i]["QID"].ToString(),
                    dsEnc.Tables[0].Rows[i]["QuestionNumber"].ToString(),
                    emp.DecryptText(dsEnc.Tables[0].Rows[i]["QuestionStatement"].ToString()),
                    emp.DecryptText(dsEnc.Tables[0].Rows[i]["OptionA"].ToString()),
                    emp.DecryptText(dsEnc.Tables[0].Rows[i]["OptionB"].ToString()),
                    emp.DecryptText(dsEnc.Tables[0].Rows[i]["OptionC"].ToString()),
                    emp.DecryptText(dsEnc.Tables[0].Rows[i]["OptionD"].ToString()),
                    emp.DecryptText(dsEnc.Tables[0].Rows[i]["CorrectAnswer"].ToString()),
                    dsEnc.Tables[0].Rows[i]["Marks"].ToString(),
                    ""
                );
            }

            ViewState["DecryptedQuiz"] = dtDecrypted;

            dlQuestionNavigation.DataSource = dtDecrypted;
            dlQuestionNavigation.DataBind();

            pnlStartCard.Visible = false;
            pnlExamArea.Visible = true;
            btnTopSubmit.Visible = true;

            // Set Countdown End Time for JS Timer
            hfEndTime.Value = DateTime.Parse(examDate + " " + endTime).ToString("yyyy-MM-ddTHH:mm:ss");

            AddLog("Paper Decrypted & Quiz Started");
            DisplayQuestion(0);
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
            DataTable dtDecrypted = ViewState["DecryptedQuiz"] as DataTable;
            int idx = Convert.ToInt32(ViewState["CurrentIndex"]);

            if (idx < dtDecrypted.Rows.Count - 1)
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
            DataTable dtDecrypted = ViewState["DecryptedQuiz"] as DataTable;
            if (dtDecrypted == null) return;

            int totalQ = dtDecrypted.Rows.Count;
            int correctCount = 0;
            int totalMarks = 0;
            int obtainedMarks = 0;

            for (int i = 0; i < dtDecrypted.Rows.Count; i++)
            {
                int m = Convert.ToInt32(dtDecrypted.Rows[i]["Marks"]);
                totalMarks += m;

                if (dtDecrypted.Rows[i]["StudentAnswer"].ToString() == dtDecrypted.Rows[i]["CorrectAnswer"].ToString())
                {
                    correctCount++;
                    obtainedMarks += m;
                }
            }

            int paperId = Convert.ToInt32(ViewState["PaperID"]);
            string studentName = Session["FullName"] != null ? Session["FullName"].ToString() : "Student";
            string enrollment = Session["EnrollmentNo"] != null ? Session["EnrollmentNo"].ToString() : "N/A";

            startcon();
            cmd = new SqlCommand("insert into QuizResult_tbl (PaperID, StudentName, EnrollmentNo, TotalQuestions, CorrectAnswers, TotalMarks, ObtainedMarks, SubmittedDate) values (" + paperId + ", '" + studentName + "', '" + enrollment + "', " + totalQ + ", " + correctCount + ", " + totalMarks + ", " + obtainedMarks + ", '" + DateTime.Now.ToString("yyyy-MM-dd HH:mm") + "')", con);
            cmd.ExecuteNonQuery();

            pnlExamArea.Visible = false;
            btnTopSubmit.Visible = false;
            pnlResultCard.Visible = true;
            lblFinalScore.Text = "Score: " + obtainedMarks + " / " + totalMarks + " (" + correctCount + " of " + totalQ + " Correct)";
        }
    }
}