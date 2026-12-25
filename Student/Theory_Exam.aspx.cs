using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;

namespace Secure_Paper_Evalution_System.Student
{
    public partial class Theory_Exam : System.Web.UI.Page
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

        void AddLog(string msg)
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

        void LoadTheorySchedule()
        {
            startcon();

            string name = Session["FullName"] != null ? Session["FullName"].ToString() : "";
            string notAttempted = " and PaperID not in (select isnull(PaperID,0) from QuizResult_tbl where StudentName='" + name + "')";

            if (Request.QueryString["PaperID"] != null)
            {
                int pid = Convert.ToInt32(Request.QueryString["PaperID"]);
                if (IsAlreadyAttempted(pid))
                {
                    lblLockHeading.Text = "Theory Exam Already Submitted";
                    lblLockMessage.CssClass = "alert alert-info d-block text-start small mb-4";
                    lblLockMessage.Text = "You have already submitted this theory exam.";
                    btnStartExam.Enabled = false;
                    return;
                }
                da = new SqlDataAdapter("select * from QuestionPaper_tbl where PaperID=" + pid + " and ExamType='Theory' and ApprovalStatus='Approved'", con);
            }
            else if (Request.QueryString["Subject"] != null)
            {
                string subj = Request.QueryString["Subject"].ToString();
                da = new SqlDataAdapter("select top 1 * from QuestionPaper_tbl where Subject='" + subj + "' and ExamType='Theory' and ApprovalStatus='Approved'" + notAttempted + " order by PaperID desc", con);
            }
            else
            {
                da = new SqlDataAdapter("select top 1 * from QuestionPaper_tbl where ExamType='Theory' and ApprovalStatus='Approved'" + notAttempted + " order by PaperID desc", con);
            }

            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count == 0)
            {
                lblLockHeading.Text = "No Approved Theory Exam Available";
                lblLockMessage.Text = "Currently there is no approved theory examination scheduled.";
                btnStartExam.Enabled = false;
                return;
            }

            DataRow row = ds.Tables[0].Rows[0];
            int paperId = Convert.ToInt32(row["PaperID"]);
            string paperName = row["PaperName"].ToString();
            string subject = row["Subject"].ToString();
            string examDate = row["ExamDate"].ToString();
            string startTime = row["StartTime"].ToString();
            string endTime = row["EndTime"].ToString();

            ViewState["PaperID"] = paperId;
            ViewState["ExamDate"] = examDate;
            ViewState["StartTime"] = startTime;
            ViewState["EndTime"] = endTime;
            ViewState["FilePath"] = row["FilePath"].ToString();

            lblExamTitle.Text = paperName;
            lblSubject.Text = "Subject: " + subject;
            lblStartSubject.Text = subject;
            lblExamDate.Text = examDate;
            lblDuration.Text = startTime + " - " + endTime;

            if (emp.IsExamTimeActive(examDate, startTime, endTime))
            {
                lblLockHeading.Text = "Theory Paper Unlocked & Ready";
                lblLockMessage.CssClass = "alert alert-success d-block text-start small mb-4";
                lblLockMessage.Text = "Exam schedule is ACTIVE! Click below to auto-decrypt the AES-256 theory question paper and start.";
                btnStartExam.Enabled = true;
            }
            else
            {
                lblLockHeading.Text = "Theory Paper Encrypted & Time-Locked";
                lblLockMessage.CssClass = "alert alert-warning d-block text-start small mb-4";
                lblLockMessage.Text = "This paper is protected with AES-256 encryption. It will automatically unlock on <b>" + examDate + "</b> between <b>" + startTime + "</b> and <b>" + endTime + "</b>.";
                btnStartExam.Enabled = false;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
            if (!IsPostBack)
            {
                LoadTheorySchedule();
            }
        }

        protected void btnStartExam_Click(object sender, EventArgs e)
        {
            if (ViewState["FilePath"] == null) return;

            string examDate = ViewState["ExamDate"].ToString();
            string startTime = ViewState["StartTime"].ToString();
            string endTime = ViewState["EndTime"].ToString();

            if (!emp.IsExamTimeActive(examDate, startTime, endTime))
            {
                Response.Write("<script>alert('Exam time is not active!');</script>");
                return;
            }

            string fullPath = Server.MapPath(ViewState["FilePath"].ToString());
            if (File.Exists(fullPath))
            {
                startcon();
                byte[] pdfBytes = emp.DecryptFileToBytes(fullPath);
                string base64Pdf = Convert.ToBase64String(pdfBytes);

                pdfTheoryFrame.Attributes["src"] = "data:application/pdf;base64," + base64Pdf + "#toolbar=0";

                pnlStartCard.Visible = false;
                pnlExamArea.Visible = true;
                btnTopSubmit.Visible = true;

                hfEndTime.Value = DateTime.Parse(examDate + " " + endTime).ToString("yyyy-MM-ddTHH:mm:ss");
                hfViolationCount.Value = "0";
                ViewState["LoggedViolations"] = 0;

                emp.record_exam_start(lblExamTitle.Text);

                AddLog("AES-256 Theory Paper Decrypted & Exam Started");
            }
            else
            {
                Response.Write("<script>alert('Encrypted theory paper file not found on server!');</script>");
            }
        }

        protected void btnSaveDraft_Click(object sender, EventArgs e)
        {
            lblSaveStatus.Text = "Saved at " + DateTime.Now.ToString("hh:mm:ss tt");
            AddLog("Answer Draft Saved");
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

        protected void btnSubmitExam_Click(object sender, EventArgs e)
        {
            startcon();
            int paperId = Convert.ToInt32(ViewState["PaperID"]);
            string studentName = Session["FullName"] != null ? Session["FullName"].ToString().Replace("'", "''") : "Student";
            string enrollmentNo = Session["EnrollmentNo"] != null ? Session["EnrollmentNo"].ToString().Replace("'", "''") : "";
            string submittedDate = DateTime.Now.ToString("yyyy-MM-dd");
            string ansText = txtTheoryAnswer.Text.Trim().Replace("'", "''");

            // Record any unlogged violation (e.g., 3rd violation auto-submit)
            int count = 0;
            int.TryParse(hfViolationCount.Value, out count);
            int logged = ViewState["LoggedViolations"] != null ? Convert.ToInt32(ViewState["LoggedViolations"]) : 0;
            for (int i = logged; i < count; i++)
            {
                emp.record_tab_violation(lblExamTitle.Text);
            }
            emp.record_exam_complete(lblExamTitle.Text);

            cmd = new SqlCommand("insert into QuizResult_tbl (PaperID, StudentName, EnrollmentNo, TotalQuestions, CorrectAnswers, TotalMarks, ObtainedMarks, SubmittedDate, TheoryAnswer) values (" + paperId + ", '" + studentName + "', '" + enrollmentNo + "', 1, 0, 100, 0, '" + submittedDate + "', '" + ansText + "')", con);
            cmd.ExecuteNonQuery();

            Response.Write("<script>alert('Exam Submitted Successfully!');window.location='Exam_History.aspx';</script>");
        }
    }
}