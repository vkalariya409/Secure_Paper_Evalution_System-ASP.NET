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
           fillgrid();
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
            btnSaveEvaluator.Text = "Save Evaluator";
        }

        void filltext()
        {
            int id = Convert.ToInt16(ViewState["id"]);
            var ds = emp.selectbyid(id);
            txtFullName.Text = ds.Tables[0].Rows[0]["FullName"].ToString();
            txtEmail.Text = ds.Tables[0].Rows[0]["Email"].ToString();
            txtPassword.Text = ds.Tables[0].Rows[0]["Password"].ToString();
        }

        protected void gvEvaluators_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditEvaluator")
            {
                int id = Convert.ToInt16(e.CommandArgument);
                ViewState["id"] = id;
                btnSaveEvaluator.Text = "Update Evaluator";
                filltext();
            }
            else if (e.CommandName == "DeleteEvaluator")
            {
                int id = Convert.ToInt16(e.CommandArgument);
                ViewState["id"] = id;
                startcon();
                emp.delete(Convert.ToInt16(ViewState["id"]));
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
                fillgrid();
            }
            else
            {
                startcon();
                emp.update(Convert.ToInt16(ViewState["id"]), txtFullName.Text, txtEmail.Text, txtPassword.Text);
                clear();
                fillgrid();
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            clear();
        }
    }
}