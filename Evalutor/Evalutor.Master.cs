using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Secure_Paper_Evalution_System.Evalutor
{
    public partial class Evalutor : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["unm"] == null)
            {
                Response.Redirect("~/Login.aspx");
            }
        }
    }
}