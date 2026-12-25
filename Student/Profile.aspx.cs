using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Student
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

        void loadStudentProfile()
        {
            startcon();
            string query = "";

            if (Session["U_Id"] != null)
            {
                query = "select * from User_tbl where U_Id=" + Session["U_Id"].ToString();
            }
            else if (Session["Email"] != null)
            {
                query = "select * from User_tbl where Email='" + Session["Email"].ToString() + "'";
            }
            else if (Session["FullName"] != null)
            {
                query = "select * from User_tbl where FullName='" + Session["FullName"].ToString() + "' and Role='Student'";
            }
            else
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            da = new SqlDataAdapter(query, con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count > 0)
            {
                ViewState["U_Id"] = ds.Tables[0].Rows[0]["U_Id"].ToString();

                string fullName = ds.Tables[0].Rows[0]["FullName"].ToString();
                string email = ds.Tables[0].Rows[0]["Email"].ToString();
                string enrollment = ds.Tables[0].Rows[0]["EnrollmentNo"].ToString();
                string department = ds.Tables[0].Rows[0]["Department"].ToString();
                string semester = ds.Tables[0].Rows[0]["Semester"].ToString();

                lblStudentName.Text = fullName;
                lblEnrollmentNumber.Text = enrollment;
                lblStudentSemester.Text = "Semester " + semester;

                txtEnrollmentNumber.Text = enrollment;
                txtDepartment.Text = department;
                txtEmail.Text = email;
                txtSemester.Text = semester;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                loadStudentProfile();
            }
        }

        protected void btnUpdateProfile_Click(object sender, EventArgs e)
        {
            if (txtEmail.Text == "")
            {
                Response.Write("<script>alert('Please enter a valid Email Address!')</script>");
                return;
            }

            startcon();

            if (ViewState["U_Id"] != null)
            {
                cmd = new SqlCommand("update User_tbl set Email='" + txtEmail.Text + "' where U_Id=" + ViewState["U_Id"].ToString(), con);
                cmd.ExecuteNonQuery();
            }

            Session["Email"] = txtEmail.Text;
            loadStudentProfile();
            Response.Write("<script>alert('Student profile updated successfully!')</script>");
        }
    }
}