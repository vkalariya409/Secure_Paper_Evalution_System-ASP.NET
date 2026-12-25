using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Admin
{
    public partial class Profile : System.Web.UI.Page
    {
        User_bl emp;
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;

        void startcon()
        {
            emp = new User_bl();
            con = emp.getcon();
        }

        void loadProfile()
        {
            if (Session["U_Id"] == null)
            {
                lblProfileName.Text = Session["FullName"] != null ? Session["FullName"].ToString() : "Administrator";
                lblProfileRole.Text = Session["Role"] != null ? Session["Role"].ToString() : "Admin";
                lblProfileEmail.Text = Session["Email"] != null ? Session["Email"].ToString() : "admin@gmail.com";
                txtFullName.Text = lblProfileName.Text;
                txtEmail.Text = lblProfileEmail.Text;
                txtRole.Text = lblProfileRole.Text;
                return;
            }

            startcon();
            int uid = Convert.ToInt32(Session["U_Id"]);
            da = new SqlDataAdapter("select * from User_tbl where U_Id=" + uid, con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count > 0)
            {
                string fullName = ds.Tables[0].Rows[0]["FullName"].ToString();
                string email = ds.Tables[0].Rows[0]["Email"].ToString();
                string role = ds.Tables[0].Rows[0]["Role"].ToString();

                lblProfileName.Text = fullName;
                lblProfileRole.Text = role;
                lblProfileEmail.Text = email;

                txtFullName.Text = fullName;
                txtEmail.Text = email;
                txtRole.Text = role;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                loadProfile();
            }
        }

        protected void btnCancelProfile_Click(object sender, EventArgs e)
        {
            loadProfile();
        }

        protected void btnUpdateProfile_Click(object sender, EventArgs e)
        {
            if (Session["U_Id"] == null)
            {
                Session["FullName"] = txtFullName.Text;
                Session["Email"] = txtEmail.Text;
                loadProfile();
                Response.Write("<script>alert('Admin profile updated successfully!')</script>");
                return;
            }

            if (txtFullName.Text == "" || txtEmail.Text == "")
            {
                Response.Write("<script>alert('Please fill Full Name and Email!')</script>");
                return;
            }

            startcon();
            int uid = Convert.ToInt32(Session["U_Id"]);

            cmd = new SqlCommand("update User_tbl set FullName='" + txtFullName.Text + "', Email='" + txtEmail.Text + "' where U_Id=" + uid, con);
            cmd.ExecuteNonQuery();

            Session["FullName"] = txtFullName.Text;
            Session["Email"] = txtEmail.Text;

            loadProfile();
            Response.Write("<script>alert('Admin profile updated successfully!')</script>");
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            if (Session["U_Id"] == null) return;

            if (txtCurrentPassword.Text == "" || txtNewPassword.Text == "" || txtConfirmPassword.Text == "")
            {
                Response.Write("<script>alert('Please fill all password fields!')</script>");
                return;
            }

            if (txtNewPassword.Text != txtConfirmPassword.Text)
            {
                Response.Write("<script>alert('New Password and Confirm Password do not match!')</script>");
                return;
            }

            startcon();
            int uid = Convert.ToInt32(Session["U_Id"]);

            da = new SqlDataAdapter("select Password from User_tbl where U_Id=" + uid, con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count > 0)
            {
                string dbPassword = ds.Tables[0].Rows[0]["Password"].ToString();
                if (dbPassword != txtCurrentPassword.Text)
                {
                    Response.Write("<script>alert('Current Password is incorrect!')</script>");
                    return;
                }

                cmd = new SqlCommand("update User_tbl set Password='" + txtNewPassword.Text + "' where U_Id=" + uid, con);
                cmd.ExecuteNonQuery();

                txtCurrentPassword.Text = "";
                txtNewPassword.Text = "";
                txtConfirmPassword.Text = "";

                Response.Write("<script>alert('Password changed successfully!')</script>");
            }
        }
    }
}