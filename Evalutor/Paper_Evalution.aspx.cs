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

        void startcon()
        {
            emp = new User_bl();
            con = emp.getcon();
        }

        void generateAndSendOtp()
        {
            startcon();

            Random rnd = new Random();
            string otp = rnd.Next(100000, 999999).ToString();

            Session["EvalOtp"] = otp;
            Session["EvalOtpExpiry"] = DateTime.Now.AddMinutes(5);

            string evaluatorEmail = "vkalariya409@rku.ac.in";
            if (Session["unm"] != null)
            {
                da = new SqlDataAdapter("select Email from User_tbl where FullName='" + Session["unm"].ToString() + "' or Email='" + Session["unm"].ToString() + "'", con);
                ds = new DataSet();
                da.Fill(ds);
                if (ds.Tables[0].Rows.Count > 0 && ds.Tables[0].Rows[0]["Email"].ToString() != "")
                {
                    evaluatorEmail = ds.Tables[0].Rows[0]["Email"].ToString();
                }
            }

            bool isSent = emp.SendOtpEmail(evaluatorEmail, otp);

            if (isSent)
            {
                lblOtpMessage.Text = "OTP has been sent to your email: <b>" + evaluatorEmail + "</b>";
            }
            else
            {
                lblOtpMessage.Text = "Demo OTP for <b>" + evaluatorEmail + "</b>: <b class='text-primary fs-5'>" + otp + "</b>";
            }

            lblOtpError.Visible = false;
        }

        void loadEvaluationWorkspace()
        {
            startcon();

            string query = "select top 1 qr.ResultID, qr.StudentName, qr.EnrollmentNo, qr.SubmittedDate, qr.TotalMarks, qr.ObtainedMarks, qr.TheoryAnswer, qp.PaperID, qp.PaperName, qp.Subject, qp.ExamType, qp.FilePath from QuizResult_tbl qr inner join QuestionPaper_tbl qp on qr.PaperID = qp.PaperID";

            if (Request.QueryString["id"] != null)
            {
                int rid = Convert.ToInt32(Request.QueryString["id"]);
                query += " where qr.ResultID=" + rid;
            }
            else
            {
                query += " where (qp.ExamType='Theory' or qp.ExamType='Practical') order by qr.ResultID desc";
            }

            da = new SqlDataAdapter(query, con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count == 0)
            {
                lblNoPdf.Visible = true;
                ifrQuestionPaper.Visible = false;
                lblStudentSubmittedAnswer.Text = "No theory submission found.";
                return;
            }

            DataRow row = ds.Tables[0].Rows[0];
            int resultId = Convert.ToInt32(row["ResultID"]);
            ViewState["ResultID"] = resultId;

            double maxMarks = row["TotalMarks"] != DBNull.Value && Convert.ToDouble(row["TotalMarks"]) > 0
                ? Convert.ToDouble(row["TotalMarks"]) : 100;
            double obtainedMarks = row["ObtainedMarks"] != DBNull.Value
                ? Convert.ToDouble(row["ObtainedMarks"]) : 0;

            ViewState["MaxMarks"] = maxMarks;

            lblScriptID.Text = "SCR-" + resultId;
            lblStudentInfo.Text = row["StudentName"].ToString();
            lblEnrollmentNo.Text = row["EnrollmentNo"] != DBNull.Value ? row["EnrollmentNo"].ToString() : "-";
            lblSubmittedDate.Text = row["SubmittedDate"] != DBNull.Value ? row["SubmittedDate"].ToString() : "-";
            lblSubjectInfo.Text = row["Subject"].ToString();
            lblExamInfo.Text = row["PaperName"].ToString() + " (" + row["ExamType"].ToString() + ")";

            txtMaxMarks.Text = maxMarks.ToString();
            txtObtainedMarks.Text = obtainedMarks.ToString();
            lblTotalMaximumMarks.Text = maxMarks.ToString();

            // Right Side: Student Submitted Theory Answer
            string ans = row["TheoryAnswer"] != DBNull.Value ? row["TheoryAnswer"].ToString().Trim() : "";
            if (ans != "")
            {
                lblStudentSubmittedAnswer.Text = Server.HtmlEncode(ans);
            }
            else
            {
                lblStudentSubmittedAnswer.Text = "<span class='text-muted fst-italic'>Student submitted blank answer sheet (or submitted before TheoryAnswer column was added).</span>";
            }

            // Left Side: Decrypt & Load Question Paper PDF
            string rawPath = row["FilePath"] != DBNull.Value ? row["FilePath"].ToString() : "";
            if (rawPath != "")
            {
                string fullPath = Server.MapPath(rawPath);
                lblPdfName.Text = Path.GetFileName(rawPath);

                if (File.Exists(fullPath))
                {
                    if (fullPath.EndsWith(".enc", StringComparison.OrdinalIgnoreCase))
                    {
                        byte[] pdfBytes = emp.DecryptFileToBytes(fullPath);
                        string base64Pdf = Convert.ToBase64String(pdfBytes);
                        ifrQuestionPaper.Attributes["src"] = "data:application/pdf;base64," + base64Pdf + "#toolbar=0";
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
            }
            else
            {
                ifrQuestionPaper.Visible = false;
                lblNoPdf.Visible = true;
            }

            updateSummaryLabels(obtainedMarks, maxMarks);
        }

        void updateSummaryLabels(double obtained, double maxMarks)
        {
            double pct = maxMarks > 0 ? Math.Round((obtained * 100.0) / maxMarks, 2) : 0;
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

        double calculateAndSaveMarks(bool saveToDb)
        {
            double maxMarks = ViewState["MaxMarks"] != null ? Convert.ToDouble(ViewState["MaxMarks"]) : 100;
            double obtained = 0;

            if (txtObtainedMarks.Text.Trim() != "")
            {
                double.TryParse(txtObtainedMarks.Text.Trim(), out obtained);
            }

            if (obtained < 0) obtained = 0;
            if (obtained > maxMarks) obtained = maxMarks;

            txtObtainedMarks.Text = obtained.ToString();
            updateSummaryLabels(obtained, maxMarks);

            if (saveToDb && ViewState["ResultID"] != null)
            {
                startcon();
                int rid = Convert.ToInt32(ViewState["ResultID"]);
                cmd = new SqlCommand("update QuizResult_tbl set ObtainedMarks=" + obtained + " where ResultID=" + rid, con);
                cmd.ExecuteNonQuery();
            }

            return obtained;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlOtpVerification.Visible = true;
                pnlEvaluationWorkspace.Visible = false;
                generateAndSendOtp();
            }
        }

        protected void btnVerifyOtp_Click(object sender, EventArgs e)
        {
            try
            {
                string enteredOtp = txtOtpInput.Text.Trim();
                if (enteredOtp == "")
                {
                    lblOtpError.Text = "Please enter the 6-digit OTP.";
                    lblOtpError.Visible = true;
                    return;
                }

                if (Session["EvalOtp"] != null && enteredOtp == Session["EvalOtp"].ToString())
                {
                    pnlOtpVerification.Visible = false;//check otp expired or not
                    pnlEvaluationWorkspace.Visible = true;//check same otp 
                    loadEvaluationWorkspace();//load ans ppeper
                }
                else
                {
                    lblOtpError.Text = "Invalid OTP! Please check and try again.";
                    lblOtpError.Visible = true;
                }
            }
            catch (Exception ex)
            {
                lblOtpError.Text = "Error: " + ex.Message;
                lblOtpError.Visible = true;
            }
        }

        protected void btnResendOtp_Click(object sender, EventArgs e)
        {
            txtOtpInput.Text = "";
            generateAndSendOtp();
        }

        protected void btnCalculate_Click(object sender, EventArgs e)
        {
            calculateAndSaveMarks(false);
        }

        protected void btnSaveEvaluation_Click(object sender, EventArgs e)
        {
            calculateAndSaveMarks(true);
            Response.Write("<script>alert('Evaluation marks saved successfully!');</script>");
        }

        protected void btnFinalizeEvaluation_Click(object sender, EventArgs e)
        {
            calculateAndSaveMarks(true);
            Response.Write("<script>alert('Evaluation finalized and published!');window.location='Answer_Sheets.aspx';</script>");
        }
    }
}