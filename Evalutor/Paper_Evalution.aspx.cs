using System;
using System.Web.UI;
using System.Data;
using System.Data.SqlClient;
using System.IO;

namespace Secure_Paper_Evalution_System.Evalutor
{
    public partial class Paper_Evalution : System.Web.UI.Page
    {
        User_bl emp;
        SqlConnection con;
        SqlDataAdapter da;
        SqlCommand cmd;
        DataSet ds;
        int i;

        void startcon()
        {
            emp = new User_bl();
            con = emp.getcon();
        }

        void sendOtp()
        {
            startcon();

            Random rnd = new Random();
            string otp = rnd.Next(100000, 999999).ToString();

            Session["EvalOtp"] = otp;

            string email = "vkalariya409@rku.ac.in";
            if (Session["unm"] != null)
            {
                da = new SqlDataAdapter("select Email from User_tbl where FullName='" + Session["unm"].ToString() + "' or Email='" + Session["unm"].ToString() + "'", con);
                ds = new DataSet();
                da.Fill(ds);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    email = ds.Tables[0].Rows[0]["Email"].ToString();
                }
            }

            if (emp.SendOtpEmail(email, otp))
            {
                lblOtpMessage.Text = "OTP sent to your email: <b>" + email + "</b>";
            }
            else
            {
                lblOtpMessage.Text = "Demo OTP for <b>" + email + "</b>: <b class='text-primary fs-5'>" + otp + "</b>";
            }

            lblOtpError.Visible = false;
        }

        bool checkPendingPaper()
        {
            startcon();

            if (Request.QueryString["id"] != null)
            {
                int rid = Convert.ToInt32(Request.QueryString["id"]);
                cmd = new SqlCommand("select count(*) from QuizResult_tbl where ResultID=" + rid + " and isnull(EvaluationStatus, '') <> 'Evaluated'", con);
            }
            else
            {
                cmd = new SqlCommand("select count(*) from QuizResult_tbl qr inner join QuestionPaper_tbl qp on qr.PaperID = qp.PaperID where (qp.ExamType='Theory' or qp.ExamType='Practical') and isnull(qr.EvaluationStatus, '') <> 'Evaluated'", con);
            }

            i = Convert.ToInt32(cmd.ExecuteScalar());
            return i > 0;
        }

        void loadPaper()
        {
            startcon();

            string query = "select top 1 qr.ResultID, qr.StudentName, qr.EnrollmentNo, qr.SubmittedDate, qr.TotalMarks, qr.ObtainedMarks, qr.TheoryAnswer, qp.PaperName, qp.Subject, qp.ExamType, qp.FilePath from QuizResult_tbl qr inner join QuestionPaper_tbl qp on qr.PaperID = qp.PaperID";

            if (Request.QueryString["id"] != null)
            {
                query += " where qr.ResultID=" + Request.QueryString["id"].ToString() + " and isnull(qr.EvaluationStatus, '') <> 'Evaluated'";
            }
            else
            {
                query += " where (qp.ExamType='Theory' or qp.ExamType='Practical') and isnull(qr.EvaluationStatus, '') <> 'Evaluated' order by qr.ResultID desc";
            }

            da = new SqlDataAdapter(query, con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count == 0)
            {
                pnlOtpVerification.Visible = false;
                pnlEvaluationWorkspace.Visible = false;
                pnlNoPending.Visible = true;
                return;
            }

            int resultId = Convert.ToInt32(ds.Tables[0].Rows[0]["ResultID"]);
            double maxMarks = Convert.ToDouble(ds.Tables[0].Rows[0]["TotalMarks"]);
            double obtained = Convert.ToDouble(ds.Tables[0].Rows[0]["ObtainedMarks"]);
            if (maxMarks <= 0)
            {
                maxMarks = 100;
            }

            ViewState["ResultID"] = resultId;
            ViewState["MaxMarks"] = maxMarks;

            lblScriptID.Text = "SCR-" + resultId;
            lblStudentInfo.Text = ds.Tables[0].Rows[0]["StudentName"].ToString();
            lblEnrollmentNo.Text = ds.Tables[0].Rows[0]["EnrollmentNo"].ToString();
            lblSubmittedDate.Text = ds.Tables[0].Rows[0]["SubmittedDate"].ToString();
            lblSubjectInfo.Text = ds.Tables[0].Rows[0]["Subject"].ToString();
            lblExamInfo.Text = ds.Tables[0].Rows[0]["PaperName"].ToString() + " (" + ds.Tables[0].Rows[0]["ExamType"].ToString() + ")";

            txtMaxMarks.Text = maxMarks.ToString();
            txtObtainedMarks.Text = obtained.ToString();
            lblTotalMaximumMarks.Text = maxMarks.ToString();

            string ans = ds.Tables[0].Rows[0]["TheoryAnswer"].ToString();
            if (ans != "")
            {
                lblStudentSubmittedAnswer.Text = Server.HtmlEncode(ans);
            }
            else
            {
                lblStudentSubmittedAnswer.Text = "<span class='text-muted'>Student submitted blank answer sheet.</span>";
            }

            string rawPath = ds.Tables[0].Rows[0]["FilePath"].ToString();
            string fullPath = rawPath != "" ? Server.MapPath(rawPath) : "";
            lblPdfName.Text = rawPath != "" ? Path.GetFileName(rawPath) : "";

            if (fullPath != "" && File.Exists(fullPath))
            {
                if (fullPath.EndsWith(".enc"))
                {
                    byte[] pdfBytes = emp.DecryptFileToBytes(fullPath);
                    ifrQuestionPaper.Attributes["src"] = "data:application/pdf;base64," + Convert.ToBase64String(pdfBytes) + "#toolbar=0";
                }
                else
                {
                    ifrQuestionPaper.Attributes["src"] = ResolveUrl(rawPath) + "#toolbar=0";
                }
                ifrQuestionPaper.Visible = true;
                lblNoPdf.Visible = false;
            }
            else
            {
                ifrQuestionPaper.Visible = false;
                lblNoPdf.Visible = true;
            }

            showMarksSummary(obtained, maxMarks);
        }

        double getObtainedMarks()
        {
            double maxMarks = Convert.ToDouble(ViewState["MaxMarks"]);
            double obtained = 0;
            double.TryParse(txtObtainedMarks.Text, out obtained);

            if (obtained < 0) obtained = 0;
            if (obtained > maxMarks) obtained = maxMarks;

            txtObtainedMarks.Text = obtained.ToString();
            showMarksSummary(obtained, maxMarks);
            return obtained;
        }

        void showMarksSummary(double obtained, double maxMarks)
        {
            double pct = (obtained * 100.0) / maxMarks;
            string grade = "F";
            if (pct >= 85) grade = "A+";
            else if (pct >= 70) grade = "A";
            else if (pct >= 55) grade = "B";
            else if (pct >= 40) grade = "C";

            lblTotalMarks.Text = obtained.ToString();
            lblTotalMaximumMarks.Text = maxMarks.ToString();
            lblPercentage.Text = pct.ToString("0.##") + "%";
            lblGrade.Text = grade;
            lblResultStatus.Text = pct >= 40 ? "Pass" : "Fail";
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (!checkPendingPaper())
                {
                    pnlOtpVerification.Visible = false;
                    pnlEvaluationWorkspace.Visible = false;
                    pnlNoPending.Visible = true;
                    lblNoPendingTitle.Text = "No Pending Paper";
                    lblNoPendingMsg.Text = "Result already declared or no pending paper found.";
                    return;
                }

                pnlNoPending.Visible = false;
                pnlOtpVerification.Visible = true;
                pnlEvaluationWorkspace.Visible = false;
                sendOtp();
            }
        }

        protected void btnVerifyOtp_Click(object sender, EventArgs e)
        {
            if (txtOtpInput.Text == "")
            {
                lblOtpError.Text = "Please enter the 6-digit OTP.";
                lblOtpError.Visible = true;
                return;
            }

            if (Session["EvalOtp"] != null && txtOtpInput.Text == Session["EvalOtp"].ToString())
            {
                pnlOtpVerification.Visible = false;
                pnlEvaluationWorkspace.Visible = true;
                loadPaper();
            }
            else
            {
                lblOtpError.Text = "Invalid OTP! Please try again.";
                lblOtpError.Visible = true;
            }
        }

        protected void btnResendOtp_Click(object sender, EventArgs e)
        {
            txtOtpInput.Text = "";
            sendOtp();
        }

        protected void btnCalculate_Click(object sender, EventArgs e)
        {
            getObtainedMarks();
        }

        protected void btnSaveEvaluation_Click(object sender, EventArgs e)
        {
            startcon();
            double obtained = getObtainedMarks();
            int rid = Convert.ToInt32(ViewState["ResultID"]);

            cmd = new SqlCommand("update QuizResult_tbl set ObtainedMarks=" + obtained + ", EvaluationStatus='Draft' where ResultID=" + rid, con);
            cmd.ExecuteNonQuery();

            Response.Write("<script>alert('Marks saved as draft!')</script>");
        }

        protected void btnFinalizeEvaluation_Click(object sender, EventArgs e)
        {
            startcon();
            double obtained = getObtainedMarks();
            int rid = Convert.ToInt32(ViewState["ResultID"]);

            cmd = new SqlCommand("update QuizResult_tbl set ObtainedMarks=" + obtained + ", EvaluationStatus='Evaluated' where ResultID=" + rid, con);
            cmd.ExecuteNonQuery();

            Response.Write("<script>alert('Result declared successfully!');window.location='Answer_Sheets.aspx';</script>");
        }
    }
}