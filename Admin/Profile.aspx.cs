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
            if (Session["UserID"] == null) return;

            startcon();
            int uid = Convert.ToInt32(Session["UserID"]);
            da = new SqlDataAdapter("select * from User_tbl where UserID=" + uid, con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count > 0)
            {
                string fullName = ds.Tables[0].Rows[0]["FullName"].ToString();
                string email = ds.Tables[0].Rows[0]["Email"].ToString();
                string phone = ds.Tables[0].Rows[0]["Phone"].ToString();
                string role = ds.Tables[0].Rows[0]["Role"].ToString();

                // Left Card Labels
                lblProfileName.Text = fullName;
                lblProfileRole.Text = role;
                lblProfileEmail.Text = email;
                lblProfilePhone.Text = phone;

                // Right Form TextBoxes
                txtFullName.Text = fullName;
                txtEmail.Text = email;
                txtPhone.Text = phone;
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
            if (Session["UserID"] == null) return;

            if (txtFullName.Text == "" || txtEmail.Text == "" || txtPhone.Text == "")
            {
                Response.Write("<script>alert('Please fill Full Name, Email, and Phone Number!');</script>");
                return;
            }

            startcon();
            int uid = Convert.ToInt32(Session["UserID"]);

            cmd = new SqlCommand("update User_tbl set FullName='" + txtFullName.Text + "', Email='" + txtEmail.Text + "', Phone='" + txtPhone.Text + "' where UserID=" + uid, con);
            cmd.ExecuteNonQuery();

            
            Session["FullName"] = txtFullName.Text;

            loadProfile();
            Response.Write("<script>alert('Admin profile updated successfully!');</script>");
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null) return;

            if (txtCurrentPassword.Text == "" || txtNewPassword.Text == "" || txtConfirmPassword.Text == "")
            {
                Response.Write("<script>alert('Please fill all password fields!');</script>");
                return;
            }

            if (txtNewPassword.Text != txtConfirmPassword.Text)
            {
                Response.Write("<script>alert('New Password and Confirm Password do not match!');</script>");
                return;
            }

            startcon();
            int uid = Convert.ToInt32(Session["UserID"]);

            //password
            da = new SqlDataAdapter("select Password from User_tbl where UserID=" + uid, con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count > 0)
            {
                string dbPassword = ds.Tables[0].Rows[0]["Password"].ToString();
                if (dbPassword != txtCurrentPassword.Text)
                {
                    Response.Write("<script>alert('Current Password is incorrect!');</script>");
                    return;
                }

                cmd = new SqlCommand("update User_tbl set Password='" + txtNewPassword.Text + "' where UserID=" + uid, con);
                cmd.ExecuteNonQuery();

                txtCurrentPassword.Text = "";
                txtNewPassword.Text = "";
                txtConfirmPassword.Text = "";

                Response.Write("<script>alert('Password changed successfully!');</script>");
            }
        }
    }
}