using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;

namespace Secure_Paper_Evalution_System.Student
{
    public partial class Practical : System.Web.UI.Page
    {
        User_bl emp;
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter da;
        DataSet ds;

        void startcon()
        {
            emp = new User_bl();
            con = emp.getcon();
        }

        bool IsAlreadyAttempted(int paperId)
        {
            string name = Session["FullName"] != null ? Session["FullName"].ToString() : "";
            cmd = new SqlCommand("select count(*) from QuizResult_tbl where PaperID=" + paperId + " and StudentName='" + name + "'", con);
            int count = Convert.ToInt32(cmd.ExecuteScalar());
            return count > 0;
        }

        void loadPracticalDetails()
        {
            startcon();

            string name = Session["FullName"] != null ? Session["FullName"].ToString() : "";
            string notAttempted = " and PaperID not in (select isnull(PaperID,0) from QuizResult_tbl where StudentName='" + name + "')";

            if (Request.QueryString["PaperID"] != null)
            {
                int pid = Convert.ToInt32(Request.QueryString["PaperID"]);
                if (IsAlreadyAttempted(pid))
                {
                    lblScheduleMsg.Text = "You have already submitted this practical exam.";
                    lblScheduleMsg.CssClass = "text-info fw-semibold";
                    btnStartPractical.Enabled = false;
                    return;
                }
                ds = emp.selectbyid_paper(pid);
            }
            else if (Request.QueryString["Subject"] != null)
            {
                string subj = Request.QueryString["Subject"].ToString();
                da = new SqlDataAdapter("select top 1 * from QuestionPaper_tbl where Subject='" + subj + "' and ExamType='Practical' and ApprovalStatus='Approved'" + notAttempted + " order by PaperID desc", con);
                ds = new DataSet();
                da.Fill(ds);
            }
            else
            {
                da = new SqlDataAdapter("select top 1 * from QuestionPaper_tbl where ExamType='Practical' and ApprovalStatus='Approved'" + notAttempted + " order by PaperID desc", con);
                ds = new DataSet();
                da.Fill(ds);
            }

            if (ds.Tables[0].Rows.Count > 0)
            {
                DataRow row = ds.Tables[0].Rows[0];
                int paperId = Convert.ToInt32(row["PaperID"]);
                ViewState["PaperID"] = paperId;

                lblExamName.Text = row["PaperName"].ToString();
                lblSubject.Text = row["Subject"].ToString();

                string examDate = row["ExamDate"].ToString();
                string startTime = row["StartTime"].ToString();
                string endTime = row["EndTime"].ToString();

                lblExamDate.Text = examDate;
                lblDuration.Text = startTime + " to " + endTime;
                ViewState["FilePath"] = row["FilePath"].ToString();

                // Time-Lock Check: ExamDate ane StartTime-EndTime vachche hoy to j unlock karo
                if (emp.IsExamTimeActive(examDate, startTime, endTime))
                {
                    btnStartPractical.Enabled = true;
                    lblScheduleMsg.Text = "Exam schedule is ACTIVE. Click 'Start Practical Examination' to auto-decrypt the AES-256 paper.";
                    lblScheduleMsg.CssClass = "text-success fw-semibold";
                }
                else
                {
                    btnStartPractical.Enabled = false;
                    lblScheduleMsg.Text = "LOCKED: This practical paper is encrypted with AES-256 and will automatically unlock only on " + examDate + " between " + startTime + " and " + endTime + ".";
                    lblScheduleMsg.CssClass = "text-danger fw-semibold";
                }
            }
            else
            {
                lblScheduleMsg.Text = "No pending practical examination available.";
                lblScheduleMsg.CssClass = "text-muted fw-semibold";
                btnStartPractical.Enabled = false;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                loadPracticalDetails();
            }
        }

        protected void btnStartPractical_Click(object sender, EventArgs e)
        {
            if (ViewState["FilePath"] == null) return;

            string relativePath = ViewState["FilePath"].ToString();
            string fullPath = Server.MapPath(relativePath);

            if (File.Exists(fullPath))
            {
                startcon();
                // AES-256 Encrypted .enc file ne RAM ma PDF bytes ma decrypt karo
                byte[] pdfBytes = emp.DecryptFileToBytes(fullPath);
                string base64Pdf = Convert.ToBase64String(pdfBytes);

                // Iframe ma seedhu decrypted PDF render karo (No unencrypted file saved on server!)
                pdfViewerFrame.Attributes["src"] = "data:application/pdf;base64," + base64Pdf + "#toolbar=0";

                pnlStartScreen.Visible = false;
                pnlExamArea.Visible = true;
                hfExamActive.Value = "1";
                hfViolationCount.Value = "0";
                ViewState["LoggedViolations"] = 0;

                emp.record_exam_start(lblExamName.Text);
            }
            else
            {
                Response.Write("<script>alert('Encrypted practical file not found on server!');</script>");
            }
        }

        protected void btnLogViolation_Click(object sender, EventArgs e)
        {
            int count = Convert.ToInt32(hfViolationCount.Value);
            int logged = ViewState["LoggedViolations"] != null ? Convert.ToInt32(ViewState["LoggedViolations"]) : 0;
            if (count > logged)
            {
                startcon();
                for (int i = logged; i < count; i++)
                {
                    emp.record_tab_violation(lblExamName.Text);
                }
                ViewState["LoggedViolations"] = count;
            }
        }

        protected void btnSubmitPractical_Click(object sender, EventArgs e)
        {
            int violationCount = 0;
            int.TryParse(hfViolationCount.Value, out violationCount);

            if (violationCount < 3 && txtPracticalAnswer.Text.Trim() == "" && !fuPracticalAnswer.HasFile)
            {
                Response.Write("<script>alert('Please write your practical code/solution or upload an answer file before submitting!');</script>");
                return;
            }

            startcon();
            int paperId = Convert.ToInt32(ViewState["PaperID"]);
            string studentName = Session["FullName"] != null ? Session["FullName"].ToString().Replace("'", "''") : "Student";
            string enrollmentNo = Session["EnrollmentNo"] != null ? Session["EnrollmentNo"].ToString().Replace("'", "''") : "";
            string submittedDate = DateTime.Now.ToString("yyyy-MM-dd");
            string ansText = txtPracticalAnswer.Text.Trim().Replace("'", "''");

            // Optional Answer File Save
            if (fuPracticalAnswer.HasFile)
            {
                string ansFolder = Server.MapPath("~/EncryptedPapers/StudentSubmissions/");
                if (!Directory.Exists(ansFolder))
                {
                    Directory.CreateDirectory(ansFolder);
                }
                string fileName = "ANS_" + paperId + "_" + enrollmentNo + "_" + Path.GetFileName(fuPracticalAnswer.FileName);
                fuPracticalAnswer.SaveAs(Path.Combine(ansFolder, fileName));
                ansText = (ansText + "\n[Uploaded File: ~/EncryptedPapers/StudentSubmissions/" + fileName + "]").Replace("'", "''");
            }

            // Record any unlogged violation (e.g., 3rd violation auto-submit)
            int logged = ViewState["LoggedViolations"] != null ? Convert.ToInt32(ViewState["LoggedViolations"]) : 0;
            for (int i = logged; i < violationCount; i++)
            {
                emp.record_tab_violation(lblExamName.Text);
            }
            emp.record_exam_complete(lblExamName.Text);

            // QuizResult_tbl ma submission record save karo (actual table schema pramane)
            cmd = new SqlCommand("insert into QuizResult_tbl (PaperID, StudentName, EnrollmentNo, TotalQuestions, CorrectAnswers, TotalMarks, ObtainedMarks, SubmittedDate, TheoryAnswer) values (" + paperId + ", '" + studentName + "', '" + enrollmentNo + "', 1, 0, 100, 0, '" + submittedDate + "', '" + ansText + "')", con);
            cmd.ExecuteNonQuery();

            hfExamActive.Value = "0";
            Response.Write("<script>alert('Practical examination submitted successfully!'); window.location='Exam_History.aspx';</script>");
        }
    }
}