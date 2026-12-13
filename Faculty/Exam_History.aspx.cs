using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Faculty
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

        void fillgrid()
        {
            startcon();

            // Login thayela Faculty na j papers batavva mate (Session hoy to filter thashe, nahi to badha)
            if (Session["FullName"] != null)
            {
                da = new SqlDataAdapter("select * from QuestionPaper_tbl where FacultyName='" + Session["FullName"].ToString() + "' order by PaperID desc", con);
            }
            else
            {
                da = new SqlDataAdapter("select * from QuestionPaper_tbl order by PaperID desc", con);
            }

            ds = new DataSet();
            da.Fill(ds);

            gvExamHistory.DataSource = ds;
            gvExamHistory.DataBind();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                fillgrid();
            }
        }
    }
}