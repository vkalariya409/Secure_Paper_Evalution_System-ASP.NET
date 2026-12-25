using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace Secure_Paper_Evalution_System
{
    public partial class Index : System.Web.UI.Page
    {
        User_bl emp;

        void startcon()
        {
            emp = new User_bl();
            emp.getcon();
        }

        void loadDepartments()
        {
            startcon();
            DataSet dsDept = emp.select_departments_with_count();
            dlDepartments.DataSource = dsDept;
            dlDepartments.DataBind();
        }

        void loadFaculty()
        {
            startcon();
            DataSet dsFaculty = emp.select_faculty_directory();
            dlFaculty.DataSource = dsFaculty;
            dlFaculty.DataBind();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                loadDepartments();
                loadFaculty();
            }
        }
    }
}