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

        void startcon()
        {
            emp = new User_bl();
            con = emp.getcon();
        }

        void loadPracticalDetails()
        {
            if (Request.QueryString["PaperID"] == null)
            {
                Response.Redirect("Upcoming_Exams.aspx");
                return;
            }

            int paperId = Convert.ToInt32(Request.QueryString["PaperID"]);
            ViewState["PaperID"] = paperId;

            startcon();
            DataSet ds = emp.selectbyid_paper(paperId);

            if (ds.Tables[0].Rows.Count > 0)
            {
                DataRow row = ds.Tables[0].Rows[0];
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
            }
            else
            {
                Response.Write("<script>alert('Encrypted practical file not found on server!');</script>");
            }
        }

        protected void btnSubmitPractical_Click(object sender, EventArgs e)
        {
            if (txtPracticalAnswer.Text.Trim() == "" && !fuPracticalAnswer.HasFile)
            {
                Response.Write("<script>alert('Please write your practical code/solution or upload an answer file before submitting!');</script>");
                return;
            }

            startcon();
            int paperId = Convert.ToInt32(ViewState["PaperID"]);
            int studentId = Session["UserID"] != null ? Convert.ToInt32(Session["UserID"]) : 0;
            string studentName = Session["FullName"] != null ? Session["FullName"].ToString() : "Student";
            string submittedDate = DateTime.Now.ToString("yyyy-MM-dd");

            // Optional Answer File Save
            string answerFilePath = "";
            if (fuPracticalAnswer.HasFile)
            {
                string ansFolder = Server.MapPath("~/EncryptedPapers/StudentSubmissions/");
                if (!Directory.Exists(ansFolder))
                {
                    Directory.CreateDirectory(ansFolder);
                }
                string fileName = "ANS_" + paperId + "_" + studentId + "_" + Path.GetFileName(fuPracticalAnswer.FileName);
                fuPracticalAnswer.SaveAs(Path.Combine(ansFolder, fileName));
                answerFilePath = "~/EncryptedPapers/StudentSubmissions/" + fileName;
            }

            // QuizResult_tbl ma submission record save karo (jethi Exam_History & Dashboard ma count update thay)
            cmd = new SqlCommand("insert into QuizResult_tbl (PaperID, StudentID, StudentName, TotalQuestions, CorrectAnswers, Score, TotalMarks, SubmittedDate) values (" + paperId + ", " + studentId + ", '" + studentName + "', 1, 0, 0, 100, '" + submittedDate + "')", con);
            cmd.ExecuteNonQuery();

            Response.Write("<script>alert('Practical examination submitted successfully!'); window.location='Exam_History.aspx';</script>");
        }
    }
}