using System;
using System.Web.UI;
using System.Web.UI.WebControls;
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

        void loadDepartments()
        {
            startcon();
            ddlDeptFilter.DataSource = emp.select_department();
            ddlDeptFilter.DataTextField = "DepartmentName";
            ddlDeptFilter.DataValueField = "DepartmentName";
            ddlDeptFilter.DataBind();
            ddlDeptFilter.Items.Insert(0, new ListItem("All Departments", ""));
        }

        void loadCounts()
        {
            startcon();

            // 1. Total Active Subjects
            da = new SqlDataAdapter("select count(*) from Subject_tbl where Status='Active'", con);
            ds = new DataSet();
            da.Fill(ds);
            lblTotalSubjects.Text = ds.Tables[0].Rows[0][0].ToString();

            // 2. Total Students
            da = new SqlDataAdapter("select count(*) from User_tbl where Role='Student'", con);
            ds = new DataSet();
            da.Fill(ds);
            lblTotalStudents.Text = ds.Tables[0].Rows[0][0].ToString();

            string name = Session["FullName"] != null ? Session["FullName"].ToString() : "";

            // 3. Pending Scheduled Exams
            string examQuery = "select count(*) from Exam_tbl where Status <> 'Completed'";
            if (name != "")
            {
                examQuery += " and Subject not in (select Subject from QuestionPaper_tbl where FacultyName='" + name + "' and ApprovalStatus <> 'Rejected')";
            }
            da = new SqlDataAdapter(examQuery, con);
            ds = new DataSet();
            da.Fill(ds);
            lblTotalExams.Text = ds.Tables[0].Rows[0][0].ToString();

            // 4. Uploaded Papers
            if (name != "")
            {
                da = new SqlDataAdapter("select count(*) from QuestionPaper_tbl where FacultyName='" + name + "'", con);
            }
            else
            {
                da = new SqlDataAdapter("select count(*) from QuestionPaper_tbl", con);
            }
            ds = new DataSet();
            da.Fill(ds);
            lblUploadedPapers.Text = ds.Tables[0].Rows[0][0].ToString();
        }

        void loadTimetable()
        {
            startcon();
            string name = Session["FullName"] != null ? Session["FullName"].ToString() : "";
            string query = "select * from Exam_tbl where Status <> 'Completed'";

            if (name != "")
            {
                query += " and Subject not in (select Subject from QuestionPaper_tbl where FacultyName='" + name + "' and ApprovalStatus <> 'Rejected')";
            }

            if (ddlDeptFilter.SelectedValue != "")
            {
                query += " and ExamName like '" + ddlDeptFilter.SelectedValue + "%'";
            }

            query += " order by StartDate asc";

            da = new SqlDataAdapter(query, con);
            ds = new DataSet();
            da.Fill(ds);

            gvExamTimetable.DataSource = ds;
            gvExamTimetable.DataBind();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                loadDepartments();
                loadCounts();
                loadTimetable();
            }
        }

        protected void ddlDeptFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            loadTimetable();
        }
    }
}