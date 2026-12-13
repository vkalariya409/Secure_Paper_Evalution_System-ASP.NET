using System;
using System.Web.UI;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Evalutor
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

            // Login Session mathi Evaluator data load karo (User_tbl exact columns: U_Id, Role, FullName, Email, Department)
            if (Session["U_Id"] != null)
            {
                da = new SqlDataAdapter("select * from User_tbl where U_Id=" + Session["U_Id"].ToString(), con);
            }
            else if (Session["Email"] != null)
            {
                da = new SqlDataAdapter("select * from User_tbl where Email='" + Session["Email"].ToString() + "'", con);
            }
            else if (Session["FullName"] != null)
            {
                da = new SqlDataAdapter("select * from User_tbl where FullName='" + Session["FullName"].ToString() + "' and (Role='Evaluator' or Role='Evalutor')", con);
            }
            else
            {
                da = new SqlDataAdapter("select top 1 * from User_tbl where Role='Evaluator' or Role='Evalutor'", con);
            }

            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count > 0)
            {
                DataRow row = ds.Tables[0].Rows[0];
                ViewState["U_Id"] = row["U_Id"].ToString();

                string dept = row["Department"] != DBNull.Value ? row["Department"].ToString() : "General";

                lblEvaluatorName.Text = row["FullName"].ToString();
                lblEvaluatorID.Text = "EVL-" + row["U_Id"].ToString();

                txtEvaluatorID.Text = "EVL-" + row["U_Id"].ToString();
                txtDepartment.Text = dept;
                txtEmail.Text = row["Email"].ToString();
                txtSpecialization.Text = dept + " Evaluation";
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
            if (ViewState["U_Id"] != null)
            {
                int uid = Convert.ToInt32(ViewState["U_Id"]);
                cmd = new SqlCommand("update User_tbl set Email='" + txtEmail.Text.Trim() + "' where U_Id=" + uid, con);
                cmd.ExecuteNonQuery();

                Session["Email"] = txtEmail.Text.Trim();
                Response.Write("<script>alert('Evaluator Profile Updated Successfully!');</script>");
                fillprofile();
            }
        }
    }
}