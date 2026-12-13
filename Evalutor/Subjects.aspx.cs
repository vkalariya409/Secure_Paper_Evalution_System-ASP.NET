using System;
using System.Web.UI;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Evalutor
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

        void loadAssignedSubjects()
        {
            startcon();

            string dept = "";

            // Logged-in Evaluator no Department check karo (User_tbl columns: U_Id, Email, FullName, Department)
            if (Session["U_Id"] != null)
            {
                SqlDataAdapter daUser = new SqlDataAdapter("select Department from User_tbl where U_Id=" + Session["U_Id"].ToString(), con);
                DataSet dsUser = new DataSet();
                daUser.Fill(dsUser);
                if (dsUser.Tables[0].Rows.Count > 0 && dsUser.Tables[0].Rows[0]["Department"] != DBNull.Value)
                    dept = dsUser.Tables[0].Rows[0]["Department"].ToString();
            }
            else if (Session["Email"] != null)
            {
                SqlDataAdapter daUser = new SqlDataAdapter("select Department from User_tbl where Email='" + Session["Email"].ToString() + "'", con);
                DataSet dsUser = new DataSet();
                daUser.Fill(dsUser);
                if (dsUser.Tables[0].Rows.Count > 0 && dsUser.Tables[0].Rows[0]["Department"] != DBNull.Value)
                    dept = dsUser.Tables[0].Rows[0]["Department"].ToString();
            }

            string query = "select * from Subject_tbl where Status='Active'";
            if (dept != "")
            {
                query += " and Department='" + dept + "'";
            }

            da = new SqlDataAdapter(query, con);
            ds = new DataSet();
            da.Fill(ds);

            // Jo department filter thi koi subject na male to badha active subjects batavo
            if (ds.Tables[0].Rows.Count == 0)
            {
                da = new SqlDataAdapter("select * from Subject_tbl where Status='Active'", con);
                ds = new DataSet();
                da.Fill(ds);
            }

            if (ds.Tables[0].Rows.Count > 0)
            {
                dlSubjects.DataSource = ds;
                dlSubjects.DataBind();
                lblNoSubjects.Visible = false;
            }
            else
            {
                lblNoSubjects.Visible = true;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                loadAssignedSubjects();
            }
        }
    }
}