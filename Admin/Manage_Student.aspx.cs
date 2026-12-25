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
            if (!IsPostBack)
            {
                fillgrid();
            }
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
            lblStudentFormTitle.Text = "Add Student";
            btnSaveStudent.Text = "Save Student";
        }

        void openModal()
        {
            studentModal.Attributes["class"] = "modal custom-modal-backdrop show-modal";
        }

        void closeModal()
        {
            studentModal.Attributes["class"] = "modal custom-modal-backdrop";
        }

        void filltext()
        {
            startcon();
            int id = Convert.ToInt32(ViewState["id"]);
            DataSet ds = emp.selectbyid(id);
            if (ds.Tables[0].Rows.Count > 0)
            {
                txtStudentName.Text = ds.Tables[0].Rows[0]["FullName"].ToString();
                txtStudentEmail.Text = ds.Tables[0].Rows[0]["Email"].ToString();
                txtStudentPassword.Text = ds.Tables[0].Rows[0]["Password"].ToString();
            }
        }

        protected void btnAddStudent_Click(object sender, EventArgs e)
        {
            clear();
            openModal();
        }

        protected void gvStudents_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditStudent")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                ViewState["id"] = id;
                lblStudentFormTitle.Text = "Edit Student";
                btnSaveStudent.Text = "Update Student";
                filltext();
                openModal();
            }
            else if (e.CommandName == "DeleteStudent")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                startcon();
                emp.delete(id);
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
                closeModal();
                fillgrid();
            }
            else
            {
                startcon();
                emp.update(Convert.ToInt32(ViewState["id"]), txtStudentName.Text, txtStudentEmail.Text, txtStudentPassword.Text);
                clear();
                closeModal();
                fillgrid();
            }
        }

        protected void btnCancelStudent_Click(object sender, EventArgs e)
        {
            clear();
            closeModal();
        }
    }
}