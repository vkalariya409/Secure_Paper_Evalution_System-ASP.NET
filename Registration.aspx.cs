using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data.SqlClient;
using System.Data;
using System.Configuration;


namespace Secure_Paper_Evalution_System
{
    public partial class Registration : System.Web.UI.Page
    {

        string path, fnm;
        DataSet ds;
        User_bl user;

        void startcon()
        {
            user = new User_bl();
            user.getcon();
        }
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {

        }
    }
}