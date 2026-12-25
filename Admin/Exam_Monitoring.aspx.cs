using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace Secure_Paper_Evalution_System.Admin
{
    public partial class Exam_Monitoring : System.Web.UI.Page
    {
        User_bl emp;
        DataSet ds;
        int total;

        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
            if (!IsPostBack)
            {
                fillgrid();
                loadAlert();
            }
        }

        void startcon()
        {
            emp = new User_bl();
            emp.getcon();
        }

        void fillgrid()
        {
            gvExamMonitoring.DataSource = emp.select_monitoring();
            gvExamMonitoring.DataBind();
        }

        void loadAlert()
        {
            total = emp.get_total_violations();
            if (total > 0)
            {
                ds = emp.select_violation_exams();
                string examList = "";
                for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                {
                    if (i > 0)
                    {
                        examList = examList + ", ";
                    }
                    examList = examList + ds.Tables[0].Rows[i]["ExamName"].ToString() + " (" + ds.Tables[0].Rows[i]["Violations"].ToString() + ")";
                }

                pnlViolationAlert.Visible = true;
                lblViolationMessage.Text = "Total " + total + " tab-switch violation(s) detected in: " + examList;
            }
            else
            {
                pnlViolationAlert.Visible = false;
            }
        }

        protected void btnRefresh_Click(object sender, EventArgs e)
        {
            startcon();
            fillgrid();
            loadAlert();
        }
    }
}