using System;
using System.Web.UI;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Faculty
{
    public partial class Profile : System.Web.UI.Page
    {
        User_bl emp;
        SqlConnection con;
        SqlDataAdapter da;
        SqlCommand cmd;
        DataSet ds;

        void startcon()
        {
            emp = new User_bl();
            con = emp.getcon();
        }

        void fillprofile()
        {
            startcon();

            // Login Session mathi Faculty data load karo (User_tbl exact columns: U_Id, Role, FullName, Email, Department)
            if (Session["U_Id"] != null)
            {
                da = new SqlDataAdapter("select * from User_tbl where U_Id=" + Session["U_Id"].ToString(), con);
            }
            else if (Session["FullName"] != null)
            {
                da = new SqlDataAdapter("select * from User_tbl where FullName='" + Session["FullName"].ToString() + "' and Role='Faculty'", con);
            }
            else
            {
                da = new SqlDataAdapter("select top 1 * from User_tbl where Role='Faculty'", con);
            }

            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count > 0)
            {
                ViewState["U_Id"] = ds.Tables[0].Rows[0]["U_Id"].ToString();

                lblFacultyName.Text = ds.Tables[0].Rows[0]["FullName"].ToString();
                lblDesignation.Text = "Faculty Member";
                lblProfileDepartment.Text = ds.Tables[0].Rows[0]["Department"].ToString();

                txtEmployeeID.Text = "FAC-" + ds.Tables[0].Rows[0]["U_Id"].ToString();
                txtDepartment.Text = ds.Tables[0].Rows[0]["Department"].ToString();
                txtEmail.Text = ds.Tables[0].Rows[0]["Email"].ToString();
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                fillprofile();
            }
        }

        protected void btnUpdateProfile_Click(object sender, EventArgs e)
        {
            if (txtEmail.Text.Trim() == "")
            {
                Response.Write("<script>alert('Please enter Email Address!');</script>");
                return;
            }

            startcon();
            int uid = Convert.ToInt32(ViewState["U_Id"]);

            cmd = new SqlCommand("update User_tbl set Email='" + txtEmail.Text.Trim() + "' where U_Id=" + uid, con);
            cmd.ExecuteNonQuery();

            Response.Write("<script>alert('Profile Updated Successfully!');</script>");
            fillprofile();
        }
    }
}