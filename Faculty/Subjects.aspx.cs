using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace Secure_Paper_Evalution_System.Faculty
{
    public partial class Subjects : System.Web.UI.Page
    {
        User_bl emp;

        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
            if (!IsPostBack)
            {
                fillsubjects();
            }
        }

        void startcon()
        {
            emp = new User_bl();
            emp.getcon();
        }

        void fillsubjects()
        {
            string facultyName = "";
            if (Session["FullName"] != null)
            {
                facultyName = Session["FullName"].ToString();
            }

            DataSet ds = emp.select_faculty_subjects(facultyName);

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
    }
}