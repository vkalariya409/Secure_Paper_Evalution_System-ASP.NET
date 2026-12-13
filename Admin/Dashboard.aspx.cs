using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Admin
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

        void loadCounts()
        {
            startcon();

            // 1. Total Students
            cmd = new SqlCommand("select count(*) from User_tbl where Role='Student'", con);
            lblTotalStudents.Text = cmd.ExecuteScalar().ToString();

            // 2. Total Faculty
            cmd = new SqlCommand("select count(*) from User_tbl where Role='Faculty'", con);
            lblTotalFaculty.Text = cmd.ExecuteScalar().ToString();

            // 3. Total Evaluators
            cmd = new SqlCommand("select count(*) from User_tbl where Role='Evaluator'", con);
            lblTotalEvaluators.Text = cmd.ExecuteScalar().ToString();

            // 4. Total Departments
            cmd = new SqlCommand("select count(*) from Department_tbl", con);
            lblTotalDepartments.Text = cmd.ExecuteScalar().ToString();

            // 5. Total Subjects
            cmd = new SqlCommand("select count(*) from Subject_tbl", con);
            lblTotalSubjects.Text = cmd.ExecuteScalar().ToString();

            // 6. Total Exams (All Submitted Question Papers)
            cmd = new SqlCommand("select count(*) from QuestionPaper_tbl", con);
            lblTotalExams.Text = cmd.ExecuteScalar().ToString();

            // 7. Active Exams (Approved Question Papers)
            cmd = new SqlCommand("select count(*) from QuestionPaper_tbl where ApprovalStatus='Approved'", con);
            lblActiveExams.Text = cmd.ExecuteScalar().ToString();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                loadCounts();
            }
        }
    }
}