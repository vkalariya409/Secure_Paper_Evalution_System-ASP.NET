using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace Secure_Paper_Evalution_System.Admin
{
    public partial class Manage_Faculty : System.Web.UI.Page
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
            gvFaculty.DataSource = emp.select_faculty();
            gvFaculty.DataBind();
        }

        void clear()
        {
            txtFacultyName.Text = "";
            txtEmail.Text = "";
            txtPassword.Text = "";
            btnSaveFaculty.Text = "Save Faculty";
        }

        void filltext()
        {
            int id = Convert.ToInt16(ViewState["id"]);
            var ds = emp.selectbyid(id);
            txtFacultyName.Text = ds.Tables[0].Rows[0]["FullName"].ToString();
            txtEmail.Text = ds.Tables[0].Rows[0]["Email"].ToString();
            txtPassword.Text = ds.Tables[0].Rows[0]["Password"].ToString();
        }

        protected void gvFaculty_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditFaculty")
            {
                int id = Convert.ToInt16(e.CommandArgument);
                ViewState["id"] = id;
                btnSaveFaculty.Text = "Update Faculty";
                filltext();
            }
            else if (e.CommandName == "DeleteFaculty")
            {
                int id = Convert.ToInt16(e.CommandArgument);
                ViewState["id"] = id;
                startcon();
                emp.delete(Convert.ToInt16(ViewState["id"]));
                fillgrid();
            }
        }

        protected void btnSaveFaculty_Click(object sender, EventArgs e)
        {
            if (btnSaveFaculty.Text == "Save Faculty")
            {
                startcon();
                emp.insert("Faculty", txtFacultyName.Text, txtEmail.Text, txtPassword.Text);
                clear();
                fillgrid();
            }
            else
            {
                startcon();
                emp.update(Convert.ToInt16(ViewState["id"]), txtFacultyName.Text, txtEmail.Text, txtPassword.Text);
                clear();
                fillgrid();
            }
        }

        protected void btnCancelFaculty_Click(object sender, EventArgs e)
        {
            clear();
        }
    }
}