using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace Secure_Paper_Evalution_System.Admin
{
    public partial class Manage_Evalutor : System.Web.UI.Page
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
            gvEvaluators.DataSource = emp.select_evaluator();
            gvEvaluators.DataBind();
        }

        void clear()
        {
            txtFullName.Text = "";
            txtEmail.Text = "";
            txtPassword.Text = "";
            lblEvaluatorFormTitle.Text = "Add Evaluator";
            btnSaveEvaluator.Text = "Save Evaluator";
        }

        void openModal()
        {
            evaluatorModal.Attributes["class"] = "modal custom-modal-backdrop show-modal";
        }

        void closeModal()
        {
            evaluatorModal.Attributes["class"] = "modal custom-modal-backdrop";
        }

        void filltext()
        {
            startcon();
            int id = Convert.ToInt32(ViewState["id"]);
            DataSet ds = emp.selectbyid(id);
            if (ds.Tables[0].Rows.Count > 0)
            {
                txtFullName.Text = ds.Tables[0].Rows[0]["FullName"].ToString();
                txtEmail.Text = ds.Tables[0].Rows[0]["Email"].ToString();
                txtPassword.Text = ds.Tables[0].Rows[0]["Password"].ToString();
            }
        }

        protected void btnAddEvaluator_Click(object sender, EventArgs e)
        {
            clear();
            openModal();
        }

        protected void gvEvaluators_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditEvaluator")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                ViewState["id"] = id;
                lblEvaluatorFormTitle.Text = "Edit Evaluator";
                btnSaveEvaluator.Text = "Update Evaluator";
                filltext();
                openModal();
            }
            else if (e.CommandName == "DeleteEvaluator")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                startcon();
                emp.delete(id);
                fillgrid();
            }
        }

        protected void btnSaveEvaluator_Click(object sender, EventArgs e)
        {
            if (btnSaveEvaluator.Text == "Save Evaluator")
            {
                startcon();
                emp.insert("Evaluator", txtFullName.Text, txtEmail.Text, txtPassword.Text);
                clear();
                closeModal();
                fillgrid();
            }
            else
            {
                startcon();
                emp.update(Convert.ToInt32(ViewState["id"]), txtFullName.Text, txtEmail.Text, txtPassword.Text);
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