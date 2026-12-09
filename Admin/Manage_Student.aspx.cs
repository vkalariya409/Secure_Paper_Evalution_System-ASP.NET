using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace Secure_Paper_Evalution_System.Admin
{
    public partial class Manage_Student : System.Web.UI.Page
    {
        User_bl emp;

        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
           
                fillgrid();
          
        }

        void startcon()
        {
            emp = new User_bl();
            emp.getcon();
        }

        void fillgrid()
        {
            gvStudents.DataSource = emp.select_student();
            gvStudents.DataBind();
        }

        void clear()
        {
            txtStudentName.Text = "";
            txtStudentEmail.Text = "";
            txtStudentPassword.Text = "";
            btnSaveStudent.Text = "Save Student";
        }

        void filltext()
        {
            int id = Convert.ToInt16(ViewState["id"]);
            var ds = emp.selectbyid(id);
            txtStudentName.Text = ds.Tables[0].Rows[0]["FullName"].ToString();
            txtStudentEmail.Text = ds.Tables[0].Rows[0]["Email"].ToString();
            txtStudentPassword.Text = ds.Tables[0].Rows[0]["Password"].ToString();
        }

        protected void gvStudents_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditStudent")
            {
                int id = Convert.ToInt16(e.CommandArgument);
                ViewState["id"] = id;
                btnSaveStudent.Text = "Update Student";
                filltext();
            }
            else if (e.CommandName == "DeleteStudent")
            {
                int id = Convert.ToInt16(e.CommandArgument);
                ViewState["id"] = id;
                startcon();
                emp.delete(Convert.ToInt16(ViewState["id"]));
                fillgrid();
            }
        }

        protected void btnSaveStudent_Click(object sender, EventArgs e)
        {
            if (btnSaveStudent.Text == "Save Student")
            {
                startcon();
                emp.insert("Student", txtStudentName.Text, txtStudentEmail.Text, txtStudentPassword.Text);
                clear();
                fillgrid();
            }
            else
            {
                startcon();
                emp.update(Convert.ToInt16(ViewState["id"]), txtStudentName.Text, txtStudentEmail.Text, txtStudentPassword.Text);
                clear();
                fillgrid();
            }
        }

        protected void btnCancelStudent_Click(object sender, EventArgs e)
        {
            clear();
        }
    }
}