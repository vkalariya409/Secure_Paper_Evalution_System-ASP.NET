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

            string query = "select qr.ResultID as AnswerSheetID, qr.StudentName, isnull(u.Department, 'General') as Department, qp.Subject, qp.PaperName as ExamName, qp.ExamType, isnull(qp.FilePath, '') as PdfPath, isnull(qr.EvaluationStatus, 'Pending') as Status from QuizResult_tbl qr inner join QuestionPaper_tbl qp on qr.PaperID = qp.PaperID left join User_tbl u on qr.StudentName = u.FullName where (qp.ExamType = 'Theory' or qp.ExamType = 'Practical') and isnull(qr.EvaluationStatus, '') <> 'Evaluated'";

            if (Request.QueryString["Subject"] != null)
            {
                query += " and qp.Subject = '" + Request.QueryString["Subject"].ToString() + "'";
            }

            query += " order by qr.ResultID desc";

            da = new SqlDataAdapter(query, con);
            ds = new DataSet();
            da.Fill(ds);

            ds.Tables[0].Columns.Add("PdfName");

            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                string rawPath = ds.Tables[0].Rows[i]["PdfPath"].ToString();
                if (rawPath != "")
                {
                    ds.Tables[0].Rows[i]["PdfPath"] = ResolveUrl(rawPath);
                    ds.Tables[0].Rows[i]["PdfName"] = Path.GetFileName(rawPath);
                }
                else
                {
                    ds.Tables[0].Rows[i]["PdfPath"] = "#";
                    ds.Tables[0].Rows[i]["PdfName"] = "Answer_Script.pdf";
                }
            }

            gvAnswerSheets.DataSource = ds;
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
            Response.Redirect("~/Evalutor/Paper_Evalution.aspx?id=" + answerSheetId);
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