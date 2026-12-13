using System;
using System.Web.UI;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace Secure_Paper_Evalution_System
{
    public partial class Login : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;

        string s = ConfigurationManager.ConnectionStrings["db"].ConnectionString;

        void startcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (ddlRole.SelectedValue == "" || txtIdentifier.Text == "" || txtPassword.Text == "")
            {
                lblLoginMessage.Text = "Please select role and enter credentials.";
                lblLoginMessage.CssClass = "alert alert-danger d-block py-2 small";
                return;
            }

            string role = ddlRole.SelectedValue;
            string id = txtIdentifier.Text;
            string pass = txtPassword.Text;

            // 1. Admin Login Check with Session
            if (role == "admin" && id == "admin@gmail.com" && pass == "admin123")
            {
                Session["Role"] = "Admin";
                Session["FullName"] = "Administrator";
                Session["Email"] = "admin@gmail.com";
                Response.Redirect("~/Admin/Dashboard.aspx");
                return;
            }

            // 2. Database Login Check (Faculty, Student, Evaluator)
            startcon();
            da = new SqlDataAdapter("select * from User_tbl where Role='" + role + "' and Password='" + pass + "' and (Email='" + id + "' or EnrollmentNo='" + id + "' or CAST(U_Id as varchar)='" + id + "')", con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count > 0)
            {
                // Save Session for Security
                Session["U_Id"] = ds.Tables[0].Rows[0]["U_Id"].ToString();
                Session["FullName"] = ds.Tables[0].Rows[0]["FullName"].ToString();
                Session["Email"] = ds.Tables[0].Rows[0]["Email"].ToString();
                Session["Role"] = ds.Tables[0].Rows[0]["Role"].ToString();

                if (role == "admin")
                {
                    Response.Redirect("~/Admin/Dashboard.aspx");
                }
                else if (role == "faculty")
                {
                    Response.Redirect("~/Faculty/Dashboard.aspx");
                }
                else if (role == "student")
                {
                    Session["EnrollmentNo"] = ds.Tables[0].Rows[0]["EnrollmentNo"].ToString();
                    Session["Department"] = ds.Tables[0].Rows[0]["Department"].ToString();
                    Session["Semester"] = ds.Tables[0].Rows[0]["Semester"].ToString();
                    Response.Redirect("~/Student/Dashboard.aspx");
                }
                else if (role == "evaluator")
                {
                    Response.Redirect("~/Evalutor/Dashboard.aspx");
                }
            }
            else
            {
                lblLoginMessage.Text = "Invalid Role, Email/Enrollment, or Password!";
                lblLoginMessage.CssClass = "alert alert-danger d-block py-2 small";
            }
        }
    }
}