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

            // 2. Upcoming Exams (Admin dwara Approved thayela papers)
            cmd = new SqlCommand("select count(*) from QuestionPaper_tbl where ApprovalStatus='Approved'", con);
            lblUpcomingExams.Text = cmd.ExecuteScalar().ToString();

            // 3. Completed Exams & Available Results (Logged-in Student na QuizResult_tbl mathi)
            if (Session["UserID"] != null)
            {
                int studentId = Convert.ToInt32(Session["UserID"]);

                cmd = new SqlCommand("select count(*) from QuizResult_tbl where StudentID=" + studentId, con);
                string completedCount = cmd.ExecuteScalar().ToString();

                lblCompletedExams.Text = completedCount;
                lblAvailableResults.Text = completedCount;
            }
            else if (Session["FullName"] != null)
            {
                string studentName = Session["FullName"].ToString();

                cmd = new SqlCommand("select count(*) from QuizResult_tbl where StudentName='" + studentName + "'", con);
                string completedCount = cmd.ExecuteScalar().ToString();

                lblCompletedExams.Text = completedCount;
                lblAvailableResults.Text = completedCount;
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