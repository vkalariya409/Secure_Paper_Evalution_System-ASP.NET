using System;
using System.Web.UI;
using System.Data;

namespace Secure_Paper_Evalution_System
{
    public partial class Registration : System.Web.UI.Page
    {
        User_bl user;

        void startcon()
        {
            user = new User_bl();
            user.getcon();
        }

        void clear()
        {
            txtFullName.Text = "";
            txtEmail.Text = "";
            txtPassword.Text = "";
            txtConfirmPassword.Text = "";
            ddlRole.SelectedIndex = 0;
        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (btnRegister.Text == "Create Account")
            {
                if (txtPassword.Text != txtConfirmPassword.Text)
                {
                    Response.Write("<script>alert('Passwords do not match!');</script>");
                    return;
                }

                startcon();
                user.insert(ddlRole.SelectedValue, txtFullName.Text, txtEmail.Text, txtPassword.Text);
                clear();
            }
        }
    }
}