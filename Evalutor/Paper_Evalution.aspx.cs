using System;
using System.Web.UI;
using System.Web.UI.WebControls;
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

        void loadEvaluationWorkspace()
        {
            startcon();

            string query = @"select top 1 
                                qr.ResultID,
                                qr.StudentName,
                                qr.TotalMarks,
                                qr.ObtainedMarks,
                                qp.PaperID,
                                qp.PaperName,
                                qp.Subject,
                                qp.ExamType,
                                qp.FilePath
                             from QuizResult_tbl qr
                             inner join QuestionPaper_tbl qp on qr.PaperID = qp.PaperID";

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
                lblNoQuestions.Visible = true;
                lblNoPdf.Visible = true;
                ifrAnswerSheet.Visible = false;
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
            lblSubjectInfo.Text = row["Subject"].ToString();
            lblExamInfo.Text = row["PaperName"].ToString() + " (" + row["ExamType"].ToString() + ")";

            lblMaximumMarks.Text = maxMarks.ToString();
            lblTotalMaximumMarks.Text = maxMarks.ToString();

            DataTable dtQ = new DataTable();
            dtQ.Columns.Add("QuestionTitle");
            dtQ.Columns.Add("ExpectedAnswer");
            dtQ.Columns.Add("MaximumMarks");
            dtQ.Columns.Add("MarksAwarded");

            double perQMax = Math.Round(maxMarks / 5.0, 1);
            double perQAwarded = Math.Round(obtainedMarks / 5.0, 1);

            for (int q = 1; q <= 5; q++)
            {
                dtQ.Rows.Add(
                    "Question " + q + " (" + row["ExamType"].ToString() + " Section)",
                    "Evaluate conceptual clarity, syntax/steps accuracy, and final output as per approved marking scheme.",
                    perQMax.ToString(),
                    perQAwarded.ToString()
                );
            }

            dlQuestionPaper.DataSource = dtQ;
            dlQuestionPaper.DataBind();

            dlQuestionMarks.DataSource = dtQ;
            dlQuestionMarks.DataBind();

            // Right Pane: Decrypt & Load PDF in Iframe
            string rawPath = row["FilePath"] != DBNull.Value ? row["FilePath"].ToString() : "";
            if (rawPath != "")
            {
                string fullPath = Server.MapPath(rawPath);
                lblPdfName.Text = Path.GetFileName(rawPath);
                lblPdfDetails.Text = "AES-256 Protected Document | " + row["PaperName"].ToString();

                if (File.Exists(fullPath))
                {
                    if (fullPath.EndsWith(".enc", StringComparison.OrdinalIgnoreCase))
                    {
                        byte[] pdfBytes = emp.DecryptFileToBytes(fullPath);
                        string base64Pdf = Convert.ToBase64String(pdfBytes);
                        ifrAnswerSheet.Attributes["src"] = "data:application/pdf;base64," + base64Pdf + "#toolbar=0";
                    }
                    else
                    {
                        ifrAnswerSheet.Attributes["src"] = ResolveUrl(rawPath) + "#toolbar=0";
                    }
                    ifrAnswerSheet.Visible = true;
                    lblNoPdf.Visible = false;
                }
                else
                {
                    ifrAnswerSheet.Visible = false;
                    lblNoPdf.Visible = true;
                }
            }
            else
            {
                ifrAnswerSheet.Visible = false;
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

        double calculateAndSaveMarks()
        {
            double totalAwarded = 0;
            double maxMarks = ViewState["MaxMarks"] != null ? Convert.ToDouble(ViewState["MaxMarks"]) : 100;

            foreach (DataListItem item in dlQuestionMarks.Items)
            {
                TextBox txt = item.FindControl("txtMarksAwarded") as TextBox;
                if (txt != null && txt.Text.Trim() != "")
                {
                    double val;
                    if (double.TryParse(txt.Text.Trim(), out val))
                    {
                        totalAwarded += val;
                    }
                }
            }

            if (totalAwarded > maxMarks) totalAwarded = maxMarks;

            updateSummaryLabels(totalAwarded, maxMarks);

            if (ViewState["ResultID"] != null)
            {
                startcon();
                int rid = Convert.ToInt32(ViewState["ResultID"]);
                cmd = new SqlCommand("update QuizResult_tbl set ObtainedMarks=" + totalAwarded + " where ResultID=" + rid, con);
                cmd.ExecuteNonQuery();
            }

            return totalAwarded;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                loadEvaluationWorkspace();
            }
        }

        protected void btnSaveEvaluation_Click(object sender, EventArgs e)
        {
            calculateAndSaveMarks();
            Response.Write("<script>alert('Evaluation marks saved successfully!');</script>");
        }

        protected void btnFinalizeEvaluation_Click(object sender, EventArgs e)
        {
            calculateAndSaveMarks();
            Response.Write("<script>alert('Evaluation finalized and published!');window.location='Answer_Sheets.aspx';</script>");
        }
    }
}