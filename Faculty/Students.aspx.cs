using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Faculty
{
    public partial class Students : System.Web.UI.Page
    {
        User_bl emp;
        SqlConnection con;
        DataSet ds;
        SqlDataAdapter da;

        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
            if (!IsPostBack)
            {
                filldropdown();
                fillgrid();
            }
        }

        void startcon()
        {
            emp = new User_bl();
            con = emp.getcon();
        }

        void filldropdown()
        {
            con = emp.getcon();
            da = new SqlDataAdapter("select * from Department_tbl", con);
            ds = new DataSet();
            da.Fill(ds);

            ddlDepartment.Items.Clear();
            ddlDepartment.Items.Add("All Depts");

            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                ddlDepartment.Items.Add(ds.Tables[0].Rows[i]["DepartmentName"].ToString());
            }
        }

        void fillgrid()
        {
            con = emp.getcon();

            if (ddlDepartment.SelectedValue == "All Depts" || ddlDepartment.SelectedValue == "")
            {
                da = new SqlDataAdapter("select U_Id as StudentID, EnrollmentNo as Enrollment, FullName as Name, Email, Department, Semester, Status from User_tbl where Role='Student'", con);
            }
            else
            {
                da = new SqlDataAdapter("select U_Id as StudentID, EnrollmentNo as Enrollment, FullName as Name, Email, Department, Semester, Status from User_tbl where Role='Student' and Department='" + ddlDepartment.SelectedValue + "'", con);
            }

            ds = new DataSet();
            da.Fill(ds);

            gvStudents.DataSource = ds;
            gvStudents.DataBind();
        }

        protected void ddlDepartment_SelectedIndexChanged(object sender, EventArgs e)
        {
            fillgrid();
        }
    }
}