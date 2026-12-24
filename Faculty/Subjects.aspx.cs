using System;
using System.Web.UI;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Faculty
{
    public partial class Subjects : System.Web.UI.Page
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

        void fillsubjects()
        {
            startcon();

            string facultyName = Session["FullName"] != null ? Session["FullName"].ToString() : "";
            string query = "select * from Subject_tbl where Status='Active'";

            if (facultyName != "")
            {
                query += " and FacultyName='" + facultyName + "'";
            }

            da = new SqlDataAdapter(query, con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count > 0)
            {
                dlSubjects.DataSource = ds;
                dlSubjects.DataBind();
                lblNoSubjects.Visible = false;
            }
            else
            {
                dlSubjects.DataSource = null;
                dlSubjects.DataBind();
                lblNoSubjects.Visible = true;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                fillsubjects();
            }
        }
    }
}