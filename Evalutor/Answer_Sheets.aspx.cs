using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;

namespace Secure_Paper_Evalution_System.Evalutor
{
    public partial class Answer_Sheets : System.Web.UI.Page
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

        void loadAnswerSheets()
        {
            startcon();

            string query = @"select 
                                qr.ResultID as AnswerSheetID,
                                qr.StudentName,
                                isnull(u.Department, 'General') as Department,
                                qp.Subject,
                                qp.PaperName as ExamName,
                                qp.ExamType,
                                qp.FilePath as PdfPath,
                                case 
                                    when qr.ObtainedMarks > 0 then 'Evaluated'
                                    else 'Pending'
                                end as Status
                             from QuizResult_tbl qr
                             inner join QuestionPaper_tbl qp on qr.PaperID = qp.PaperID
                             left join User_tbl u on qr.StudentName = u.FullName
                             where qp.ExamType = 'Theory' or qp.ExamType = 'Practical'
                             order by qr.ResultID desc";

            da = new SqlDataAdapter(query, con);
            ds = new DataSet();
            da.Fill(ds);

            DataTable dt = new DataTable();
            dt.Columns.Add("AnswerSheetID");
            dt.Columns.Add("StudentName");
            dt.Columns.Add("Department");
            dt.Columns.Add("Subject");
            dt.Columns.Add("ExamName");
            dt.Columns.Add("ExamType");
            dt.Columns.Add("PdfPath");
            dt.Columns.Add("PdfName");
            dt.Columns.Add("Status");

            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                DataRow r = ds.Tables[0].Rows[i];

                string rawPath = r["PdfPath"] != DBNull.Value ? r["PdfPath"].ToString() : "";
                string pdfUrl = rawPath != "" ? ResolveUrl(rawPath) : "#";
                string pdfFileName = rawPath != "" ? Path.GetFileName(rawPath) : "Answer_Script.pdf";

                dt.Rows.Add(
                    r["AnswerSheetID"].ToString(),
                    r["StudentName"].ToString(),
                    r["Department"].ToString(),
                    r["Subject"].ToString(),
                    r["ExamName"].ToString(),
                    r["ExamType"].ToString(),
                    pdfUrl,
                    pdfFileName,
                    r["Status"].ToString()
                );
            }

            gvAnswerSheets.DataSource = dt;
            gvAnswerSheets.DataBind();
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                loadAnswerSheets();
            }
        }

        protected void gvAnswerSheets_RowEditing(object sender, GridViewEditEventArgs e)
        {
            int answerSheetId = Convert.ToInt32(gvAnswerSheets.DataKeys[e.NewEditIndex].Value);
            Response.Redirect("~/Evalutor/Paper_Evaluation.aspx?id=" + answerSheetId);
        }

        protected void gvAnswerSheets_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            startcon();
            int answerSheetId = Convert.ToInt32(gvAnswerSheets.DataKeys[e.RowIndex].Value);

            cmd = new SqlCommand("delete from QuizResult_tbl where ResultID=" + answerSheetId, con);
            cmd.ExecuteNonQuery();

            loadAnswerSheets();
            Response.Write("<script>alert('Answer sheet record deleted successfully!');</script>");
        }
    }
}