using System;
using System.Web.UI;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Faculty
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

        void loadCounts()
        {
            startcon();

            // 1. Total Assigned / Active Subjects
            da = new SqlDataAdapter("select count(*) from Subject_tbl where Status='Active'", con);
            ds = new DataSet();
            da.Fill(ds);
            lblTotalSubjects.Text = ds.Tables[0].Rows[0][0].ToString();

            // 2. Total Students
            da = new SqlDataAdapter("select count(*) from User_tbl where Role='Student'", con);
            ds = new DataSet();
            da.Fill(ds);
            lblTotalStudents.Text = ds.Tables[0].Rows[0][0].ToString();

            // 3. Total Exams (Approved Papers / Exams)
            da = new SqlDataAdapter("select count(*) from QuestionPaper_tbl where ApprovalStatus='Approved'", con);
            ds = new DataSet();
            da.Fill(ds);
            lblTotalExams.Text = ds.Tables[0].Rows[0][0].ToString();

            // 4. Uploaded Papers (Login thayela Faculty na papers, athva total)
            if (Session["FullName"] != null)
            {
                da = new SqlDataAdapter("select count(*) from QuestionPaper_tbl where FacultyName='" + Session["FullName"].ToString() + "'", con);
            }
            else
            {
                da = new SqlDataAdapter("select count(*) from QuestionPaper_tbl", con);
            }
            ds = new DataSet();
            da.Fill(ds);
            lblUploadedPapers.Text = ds.Tables[0].Rows[0][0].ToString();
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