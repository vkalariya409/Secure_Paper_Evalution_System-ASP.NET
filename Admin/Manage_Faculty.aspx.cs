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
            gvFaculty.DataSource = emp.select_faculty();
            gvFaculty.DataBind();
        }

        void clear()
        {
            txtFacultyName.Text = "";
            txtEmail.Text = "";
            txtPassword.Text = "";
            lblFacultyFormTitle.Text = "Add Faculty";
            btnSaveFaculty.Text = "Save Faculty";
        }

        void openModal()
        {
            facultyModal.Attributes["class"] = "modal custom-modal-backdrop show-modal";
        }

        void closeModal()
        {
            facultyModal.Attributes["class"] = "modal custom-modal-backdrop";
        }

        void filltext()
        {
            startcon();
            int id = Convert.ToInt32(ViewState["id"]);
            DataSet ds = emp.selectbyid(id);
            if (ds.Tables[0].Rows.Count > 0)
            {
                txtFacultyName.Text = ds.Tables[0].Rows[0]["FullName"].ToString();
                txtEmail.Text = ds.Tables[0].Rows[0]["Email"].ToString();
                txtPassword.Text = ds.Tables[0].Rows[0]["Password"].ToString();
            }
        }

        protected void btnAddFaculty_Click(object sender, EventArgs e)
        {
            clear();
            openModal();
        }

        protected void gvFaculty_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditFaculty")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                ViewState["id"] = id;
                lblFacultyFormTitle.Text = "Edit Faculty";
                btnSaveFaculty.Text = "Update Faculty";
                filltext();
                openModal();
            }
            else if (e.CommandName == "DeleteFaculty")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                startcon();
                emp.delete(id);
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
                closeModal();
                fillgrid();
            }
            else
            {
                startcon();
                emp.update(Convert.ToInt32(ViewState["id"]), txtFacultyName.Text, txtEmail.Text, txtPassword.Text);
                clear();
                closeModal();
                fillgrid();
            }
        }

        protected void btnCancelFaculty_Click(object sender, EventArgs e)
        {
            clear();
            closeModal();
        }
    }
}