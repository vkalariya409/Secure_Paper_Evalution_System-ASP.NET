using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

using System.Data.SqlClient;
using System.Data;
using System.Configuration;

namespace Secure_Paper_Evalution_System
{
    public class User_bl
    {

        SqlConnection con; //For connection with database
        SqlDataAdapter da; // Run time container
        DataSet ds; // Run time container to store data
        SqlCommand cmd; //insert, update, delete, select command

        string s = ConfigurationManager.ConnectionStrings["db"].ConnectionString;

        public SqlConnection getcon()
        {
            con = new SqlConnection(s);
            con.Open();
            return con;
        }

        public void insert(string role, string name, string email, string password)
        {
            cmd = new SqlCommand(
                "INSERT INTO User_tbl (Role, FullName, Email, Password) VALUES ('"+role+"', '"+name+"', '"+email+"', '"+password+"')",con);
           
            cmd.ExecuteNonQuery();
            




        }


    }
}