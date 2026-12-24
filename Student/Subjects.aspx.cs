using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Student
{
    public partial class Subjects : System.Web.UI.Page
    {
        User_bl emp;
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;

        void startcon()
        {
            emp = new User_bl();
            con = emp.getcon();
        }

        void loadSubjects()
        {
            startcon();

            string dept = "";
            string sem = "";
            string userQuery = "";

            if (Session["U_Id"] != null)
            {
                userQuery = "select Department, Semester from User_tbl where U_Id=" + Session["U_Id"].ToString();
            }
            else if (Session["UserID"] != null)
            {
                userQuery = "select Department, Semester from User_tbl where U_Id=" + Session["UserID"].ToString();
            }
            else if (Session["Email"] != null)
            {
                userQuery = "select Department, Semester from User_tbl where Email='" + Session["Email"].ToString() + "'";
            }
            else if (Session["FullName"] != null)
            {
                userQuery = "select Department, Semester from User_tbl where FullName='" + Session["FullName"].ToString() + "' and Role='Student'";
            }

            if (userQuery != "")
            {
                SqlDataAdapter daUser = new SqlDataAdapter(userQuery, con);
                DataSet dsUser = new DataSet();
                daUser.Fill(dsUser);

                if (dsUser.Tables[0].Rows.Count > 0)
                {
                    dept = dsUser.Tables[0].Rows[0]["Department"] != DBNull.Value ? dsUser.Tables[0].Rows[0]["Department"].ToString().Trim() : "";
                    sem = dsUser.Tables[0].Rows[0]["Semester"] != DBNull.Value ? dsUser.Tables[0].Rows[0]["Semester"].ToString().Trim() : "";
                }
            }

            if (dept != "")
            {
                string query = "select * from Subject_tbl where Status='Active' and Department='" + dept + "'";

                if (sem != "")
                {
                    query += " and Semester='" + sem + "'";
                }

                da = new SqlDataAdapter(query, con);
                ds = new DataSet();
                da.Fill(ds);

                if (ds.Tables[0].Rows.Count == 0)
                {
                    da = new SqlDataAdapter("select * from Subject_tbl where Status='Active' and Department='" + dept + "'", con);
                    ds = new DataSet();
                    da.Fill(ds);
                }

                dlSubjects.DataSource = ds;
                dlSubjects.DataBind();
            }
        }


        void loadStudyMaterials()
        {
            DataTable dtMat = new DataTable(); // Create an empty table to hold study material structure
            dtMat.Columns.Add("FileName"); // Add column for file name
            dtMat.Columns.Add("SubjectName"); // Add column for subject name
            dtMat.Columns.Add("FileType"); // Add column for file type (e.g., PDF)
            dtMat.Columns.Add("FilePath"); // Add column for file location path

            gvStudyMaterials.DataSource = dtMat; // Assign table to the GridView
            gvStudyMaterials.DataBind(); // Bind and display data on screen
        }


        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                loadSubjects();
                loadStudyMaterials();
            }
        }
    }
}