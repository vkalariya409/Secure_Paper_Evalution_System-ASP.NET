using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Student
{
    public partial class Exam_History : System.Web.UI.Page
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

        void fillHistoryGrid()
        {
            startcon();

            string query = "";

            if (Session["UserID"] != null)
            {
                int studentId = Convert.ToInt32(Session["UserID"]);
                query = @"select 
                            qp.PaperName as ExamName, 
                            qp.Subject as Subject, 
                            qr.SubmittedDate as ExamDate, 
                            qp.ExamType as ExamType, 
                            'Submitted' as SubmissionStatus 
                          from QuizResult_tbl qr 
                          inner join QuestionPaper_tbl qp on qr.PaperID = qp.PaperID 
                          where qr.StudentID = " + studentId + " order by qr.ResultID desc";
            }
            else if (Session["FullName"] != null)
            {
                string studentName = Session["FullName"].ToString();
                query = @"select 
                            qp.PaperName as ExamName, 
                            qp.Subject as Subject, 
                            qr.SubmittedDate as ExamDate, 
                            qp.ExamType as ExamType, 
                            'Submitted' as SubmissionStatus 
                          from QuizResult_tbl qr 
                          inner join QuestionPaper_tbl qp on qr.PaperID = qp.PaperID 
                          where qr.StudentName = '" + studentName + "' order by qr.ResultID desc";
            }
            else
            {
                return;
            }

            da = new SqlDataAdapter(query, con);
            ds = new DataSet();
            da.Fill(ds);

            gvExamHistory.DataSource = ds;
            gvExamHistory.DataBind();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                fillHistoryGrid();
            }
        }
    }
}