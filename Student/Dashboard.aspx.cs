using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Student
{
    public partial class Dashboard : System.Web.UI.Page
    {
        User_bl emp;
        SqlConnection con;
        SqlCommand cmd;

        void startcon()
        {
            emp = new User_bl();
            con = emp.getcon();
        }

        void loadStudentCounts()
        {
            startcon();

            // 1. Total Active Subjects
            cmd = new SqlCommand("select count(*) from Subject_tbl where Status='Active'", con);
            lblTotalSubjects.Text = cmd.ExecuteScalar().ToString();

            string name = Session["FullName"] != null ? Session["FullName"].ToString() : "";

            // 2. Upcoming Exams (not yet submitted by this student)
            if (name != "")
            {
                cmd = new SqlCommand("select count(*) from QuestionPaper_tbl where ApprovalStatus='Approved' and PaperID not in (select isnull(PaperID, 0) from QuizResult_tbl where StudentName='" + name + "')", con);
                lblUpcomingExams.Text = cmd.ExecuteScalar().ToString();

                cmd = new SqlCommand("select count(*) from QuizResult_tbl where StudentName='" + name + "'", con);
                string done = cmd.ExecuteScalar().ToString();
                lblCompletedExams.Text = done;
                lblAvailableResults.Text = done;
            }
            else
            {
                cmd = new SqlCommand("select count(*) from QuestionPaper_tbl where ApprovalStatus='Approved'", con);
                lblUpcomingExams.Text = cmd.ExecuteScalar().ToString();
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                loadStudentCounts();
            }
        }
    }
}