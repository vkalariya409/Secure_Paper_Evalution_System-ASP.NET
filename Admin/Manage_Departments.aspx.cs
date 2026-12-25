using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace Secure_Paper_Evalution_System.Admin
{
    public partial class Manage_Departments : System.Web.UI.Page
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
            gvDepartments.DataSource = emp.select_department();
            gvDepartments.DataBind();
        }

        void clear()
        {
            txtDepartmentCode.Text = "";
            txtDepartmentName.Text = "";
            txtHeadOfDepartment.Text = "";
            lblFormTitle.Text = "Add Department";
            btnSaveDepartment.Text = "Save Department";
        }

        void openModal()
        {
            deptModal.Attributes["class"] = "modal custom-modal-backdrop show-modal";
        }

        void closeModal()
        {
            deptModal.Attributes["class"] = "modal custom-modal-backdrop";
        }

        void filltext()
        {
            startcon();
            int id = Convert.ToInt32(ViewState["id"]);
            DataSet ds = emp.selectbyid_department(id);
            if (ds.Tables[0].Rows.Count > 0)
            {
                txtDepartmentCode.Text = ds.Tables[0].Rows[0]["DepartmentCode"].ToString();
                txtDepartmentName.Text = ds.Tables[0].Rows[0]["DepartmentName"].ToString();
                txtHeadOfDepartment.Text = ds.Tables[0].Rows[0]["HeadOfDepartment"].ToString();
            }
        }

        protected void btnAddDepartment_Click(object sender, EventArgs e)
        {
            clear();
            openModal();
        }

        protected void gvDepartments_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditDepartment")
            {
                int id = Convert.ToInt16(e.CommandArgument);
                ViewState["id"] = id;
                lblFormTitle.Text = "Edit Department";
                btnSaveDepartment.Text = "Update Department";
                filltext();
                openModal();
            }
            else if (e.CommandName == "DeleteDepartment")
            {
                int id = Convert.ToInt16(e.CommandArgument);
                ViewState["id"] = id;
                startcon();
                emp.delete_department(Convert.ToInt16(ViewState["id"]));
                fillgrid();
            }
        }

        protected void btnSaveDepartment_Click(object sender, EventArgs e)
        {
            if (btnSaveDepartment.Text == "Save Department")
            {
                startcon();
                emp.insert_department(txtDepartmentCode.Text, txtDepartmentName.Text, txtHeadOfDepartment.Text);
                clear();
                closeModal();
                fillgrid();
            }
            else
            {
                startcon();
                emp.update_department(Convert.ToInt16(ViewState["id"]), txtDepartmentCode.Text, txtDepartmentName.Text, txtHeadOfDepartment.Text);
                clear();
                closeModal();
                fillgrid();
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            clear();
            closeModal();
        }
    }
}