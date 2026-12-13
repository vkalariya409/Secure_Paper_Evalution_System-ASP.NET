using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Student
{
    public partial class Results : System.Web.UI.Page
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

        void loadStudentResults()
        {
            startcon();

            string studentName = Session["FullName"] != null ? Session["FullName"].ToString() : "";
            if (studentName == "") return;

            string query = @"select 
                                qp.PaperName as ExamName, 
                                qp.Subject as Subject, 
                                qr.TotalMarks as TotalMarks, 
                                qr.ObtainedMarks as ObtainedMarks,
                                case 
                                    when qr.TotalMarks > 0 and (qr.ObtainedMarks * 100.0 / qr.TotalMarks) >= 40 then 'Pass'
                                    else 'Fail'
                                end as ResultStatus
                             from QuizResult_tbl qr
                             inner join QuestionPaper_tbl qp on qr.PaperID = qp.PaperID
                             where qr.StudentName = '" + studentName + @"'
                             order by qr.ResultID desc";

            da = new SqlDataAdapter(query, con);
            ds = new DataSet();
            da.Fill(ds);

            gvResults.DataSource = ds;
            gvResults.DataBind();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                loadStudentResults();
            }
        }
    }
}