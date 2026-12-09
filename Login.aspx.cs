using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace Secure_Paper_Evalution_System
{
    public partial class Login : System.Web.UI.Page
    {
        User_bl cs = new User_bl();
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter da;
        DataSet ds;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        void startcon()
        {
            cs = new User_bl();
        }
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (ddlRole.SelectedValue.ToLower() == "admin")
            {
                if (txtIdentifier.Text.Trim() == "admin@gmail.com" && txtPassword.Text.Trim() == "admin123")
                {
                    Session["unm"] = txtIdentifier.Text.Trim();
                    Response.Redirect("Admin/Dashboard.aspx");
                }
                else
                {
                    Response.Write("<script>alert('Invalid Admin Email or password')</script>");
                }


            }
            else
            {
                con = new SqlConnection();
                con = cs.getcon();
                cmd = new SqlCommand("select count(*) from User_tbl where Email='" + txtIdentifier.Text + "' and Password='" + txtPassword.Text + "' and Role='" + ddlRole.SelectedItem.Text + "'", con);
                int count = Convert.ToInt32(cmd.ExecuteScalar());
                if (count > 0)
                {
                    Session["unm"] = txtIdentifier.Text;
                    if (ddlRole.SelectedValue == "faculty")
                    {
                        Response.Redirect("Faculty/Dashboard.aspx");
                    }
                    else if (ddlRole.SelectedValue == "student")
                    {
                        Response.Redirect("Student/Dashboard.aspx");
                    }
                    else if (ddlRole.SelectedValue == "evaluator")
                    {
                        Response.Redirect("Evalutor/Dashboard.aspx");
                    }
                }
                else
                {
                    Response.Write("<script>alert('Invalid Email or password')</script>");
                }
            }
        }
    }
}
