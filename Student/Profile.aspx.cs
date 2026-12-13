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

            // 1. Session["UserID"] hoy to tenathi search karo
            if (Session["UserID"] != null)
            {
                int uid = Convert.ToInt32(Session["UserID"]);
                query = "select * from User_tbl where UserID=" + uid;
            }
            // 2. Nahi to Session["Email"] thi search karo
            else if (Session["Email"] != null)
            {
                query = "select * from User_tbl where Email='" + Session["Email"].ToString() + "'";
            }
            // 3. Nahi to Session["FullName"] thi search karo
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
                DataRow row = ds.Tables[0].Rows[0];

                // UserID ViewState ma save karo jethi Update vakhte kaam aave
                if (row.Table.Columns.Contains("UserID"))
                    ViewState["UID"] = row["UserID"].ToString();
                else if (row.Table.Columns.Contains("Id"))
                    ViewState["UID"] = row["Id"].ToString();

                string fullName = row["FullName"].ToString();
                string email = row["Email"].ToString();

                // Enrollment column check (EnrollmentNumber or EnrollmentNo)
                string enrollment = "N/A";
                if (row.Table.Columns.Contains("EnrollmentNumber") && row["EnrollmentNumber"] != DBNull.Value)
                    enrollment = row["EnrollmentNumber"].ToString();
                else if (row.Table.Columns.Contains("EnrollmentNo") && row["EnrollmentNo"] != DBNull.Value)
                    enrollment = row["EnrollmentNo"].ToString();

                string department = (row.Table.Columns.Contains("Department") && row["Department"] != DBNull.Value)
                    ? row["Department"].ToString() : "N/A";

                string semester = (row.Table.Columns.Contains("Semester") && row["Semester"] != DBNull.Value)
                    ? row["Semester"].ToString() : "N/A";

                // Left Card Labels
                lblStudentName.Text = fullName;
                lblEnrollmentNumber.Text = enrollment;
                lblStudentSemester.Text = "Semester " + semester;

                // Right Form TextBoxes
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
            if (txtEmail.Text.Trim() == "")
            {
                Response.Write("<script>alert('Please enter a valid Email Address!');</script>");
                return;
            }

            startcon();

            if (ViewState["UID"] != null)
            {
                cmd = new SqlCommand("update User_tbl set Email='" + txtEmail.Text.Trim() + "' where UserID=" + ViewState["UID"].ToString(), con);
                cmd.ExecuteNonQuery();
            }
            else if (Session["FullName"] != null)
            {
                cmd = new SqlCommand("update User_tbl set Email='" + txtEmail.Text.Trim() + "' where FullName='" + Session["FullName"].ToString() + "'", con);
                cmd.ExecuteNonQuery();
            }

            Session["Email"] = txtEmail.Text.Trim();
            loadStudentProfile();
            Response.Write("<script>alert('Student profile updated successfully!');</script>");
        }
    }
}