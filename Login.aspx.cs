using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace Secure_Paper_Evalution_System
{
    public partial class Login : System.Web.UI.Page
    {
        User_bl emp = new User_bl();
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter da;
        DataSet ds;
        int i;

        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
        }

        void startcon()
        {
            emp = new User_bl();
            con = emp.getcon();
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (ddlRole.SelectedValue != "" && txtIdentifier.Text != "" && txtPassword.Text != "")
            {
                string role = ddlRole.SelectedValue;
                string id = txtIdentifier.Text;
                string pass = txtPassword.Text;

                // 1. Admin Direct Check
                if (role == "admin" && id == "admin@gmail.com" && pass == "admin123")
                {
                    Session["unm"] = id;
                    Session["Role"] = "Admin";
                    Session["FullName"] = "Administrator";
                    Session["Email"] = "admin@gmail.com";
                    Response.Redirect("~/Admin/Dashboard.aspx");
                    return;
                }

                // 2. Database Login Check (Exact ExecuteScalar Structure)
                startcon();
                cmd = new SqlCommand("select count(*) from User_tbl where Role='" + role + "' and Password='" + pass + "' and (Email='" + id + "' or EnrollmentNo='" + id + "' or CAST(U_Id as varchar)='" + id + "')", con);
                i = Convert.ToInt16(cmd.ExecuteScalar());

                if (i > 0)
                {
                    Session["unm"] = id;

                    // User details Session ma save karva mate
                    da = new SqlDataAdapter("select * from User_tbl where Role='" + role + "' and Password='" + pass + "' and (Email='" + id + "' or EnrollmentNo='" + id + "' or CAST(U_Id as varchar)='" + id + "')", con);
                    ds = new DataSet();
                    da.Fill(ds);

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
                    Response.Write("<script>alert('Invalid Username and Password')</script>");
                }
            }
            else
            {
                Response.Write("<script>alert('Please Enter Role, Username and Password')</script>");
            }
        }
    }
}