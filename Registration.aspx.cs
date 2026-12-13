using System;
using System.Web.UI;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System
{
    public partial class Registration : System.Web.UI.Page
    {
        User_bl user;
        SqlConnection con;
        DataSet ds;
        SqlDataAdapter da;

        void startcon()
        {
            user = new User_bl();
            con = user.getcon();
        }

        void filldropdown()
        {
            con = user.getcon();
            da = new SqlDataAdapter("select * from Department_tbl", con);
            ds = new DataSet();
            da.Fill(ds);

            ddlDepartment.Items.Clear();
            ddlDepartment.Items.Add("Select Department");

            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                ddlDepartment.Items.Add(ds.Tables[0].Rows[i]["DepartmentName"].ToString());
            }
        }

        void clear()
        {
            txtFullName.Text = "";
            txtEmail.Text = "";
            txtPassword.Text = "";
            txtConfirmPassword.Text = "";
            txtEnrollment.Text = "";
            ddlRole.SelectedIndex = 0;
            if (ddlDepartment.Items.Count > 0) ddlDepartment.SelectedIndex = 0;
            ddlSemester.SelectedIndex = 0;
            pnlStudentFields.Visible = false;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
            if (!IsPostBack)
            {
                filldropdown();
            }
        }

        protected void ddlRole_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlRole.SelectedValue == "Student")
            {
                pnlStudentFields.Visible = true;
            }
            else
            {
                pnlStudentFields.Visible = false;
            }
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

                if (ddlRole.SelectedValue == "Student")
                {
                    user.insert_student(ddlRole.SelectedValue, txtFullName.Text, txtEmail.Text, txtPassword.Text, txtEnrollment.Text, ddlDepartment.SelectedValue, ddlSemester.SelectedValue);
                }
                else
                {
                    user.insert(ddlRole.SelectedValue, txtFullName.Text, txtEmail.Text, txtPassword.Text);
                }

                Response.Write("<script>alert('Account created successfully!');</script>");
                clear();
            }
        }
    }
}