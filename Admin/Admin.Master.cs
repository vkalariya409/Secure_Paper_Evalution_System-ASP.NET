using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Secure_Paper_Evalution_System.Admin
{
    public partial class Admin : System.Web.UI.MasterPage
    {
        User_bl emp;

        void loadViolationNotification()
        {
            emp = new User_bl();
            emp.getcon();
            int totalViolations = emp.get_total_violations();

            if (totalViolations > 0)
            {
                lblViolationBadge.Text = totalViolations.ToString();
                lblViolationBadge.Visible = true;
                lnkViolationAlerts.ToolTip = totalViolations + " Tab-Switch Violation Alert(s)! Click to view Exam Monitoring.";
            }
            else
            {
                lblViolationBadge.Visible = false;
                lnkViolationAlerts.ToolTip = "No Tab-Switch Violations";
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["unm"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            loadViolationNotification();
        }
    }
}