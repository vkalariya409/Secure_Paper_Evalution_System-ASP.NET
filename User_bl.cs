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
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;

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
                "INSERT INTO User_tbl (Role, FullName, Email, Password) VALUES ('" + role + "', '" + name + "', '" + email + "', '" + password + "')", con);
            cmd.ExecuteNonQuery();
        }

        public void update(int id, string name, string email, string password)
        {
            cmd = new SqlCommand("update User_tbl set FullName='" + name + "', Email='" + email + "', Password='" + password + "' where U_Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void delete(int id)
        {
            cmd = new SqlCommand("delete from User_tbl where U_Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet select_student()
        {
            da = new SqlDataAdapter("select * from User_tbl where Role='Student'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }
        public DataSet select_faculty()
        {
            da = new SqlDataAdapter("select * from User_tbl where Role='Faculty'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }
        public DataSet select_evaluator()
        {
            da = new SqlDataAdapter("select * from User_tbl where Role='Evaluator'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectbyid(int id)
        {
            da = new SqlDataAdapter("select * from User_tbl where U_Id='" + id + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }
    }
}