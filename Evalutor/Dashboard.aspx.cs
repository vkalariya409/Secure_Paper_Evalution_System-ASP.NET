using System;
using System.Web.UI;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Evalutor
{
    public partial class Dashboard : System.Web.UI.Page
    {
        User_bl emp;
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;

        void startcon()
        {
            emp = new User_bl();
            con = emp.getcon();
        }

        void loadDashboardStats()
        {
            startcon();

            da = new SqlDataAdapter("select count(*) from QuestionPaper_tbl where ApprovalStatus='Approved' and (ExamType='Theory' or ExamType='Practical')", con);
            ds = new DataSet();
            da.Fill(ds);
            lblAssignedExams.Text = ds.Tables[0].Rows[0][0].ToString();

            da = new SqlDataAdapter(@"select count(*) from QuizResult_tbl qr 
                                      inner join QuestionPaper_tbl qp on qr.PaperID = qp.PaperID 
                                      where (qp.ExamType='Theory' or qp.ExamType='Practical') and qr.ObtainedMarks = 0", con);
            ds = new DataSet();
            da.Fill(ds);
            lblPendingEvaluations.Text = ds.Tables[0].Rows[0][0].ToString();

            da = new SqlDataAdapter(@"select count(*) from QuizResult_tbl qr 
                                      inner join QuestionPaper_tbl qp on qr.PaperID = qp.PaperID 
                                      where (qp.ExamType='Theory' or qp.ExamType='Practical') and qr.ObtainedMarks > 0", con);
            ds = new DataSet();
            da.Fill(ds);
            lblCompletedEvaluations.Text = ds.Tables[0].Rows[0][0].ToString();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                loadDashboardStats();
            }
        }
    }
}