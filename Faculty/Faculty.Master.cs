using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Secure_Paper_Evalution_System.Faculty
{
    public partial class Faculty : System.Web.UI.MasterPage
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