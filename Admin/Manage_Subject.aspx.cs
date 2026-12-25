using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Admin
{
    public partial class Manage_Subject : System.Web.UI.Page
    {
        User_bl emp;
        SqlConnection con;
        DataSet ds;
        SqlDataAdapter da;

        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
            if (!IsPostBack)
            {
                fillgrid();
                filldropdown();
            }
        }

        void startcon()
        {
            emp = new User_bl();
            emp.getcon();
        }

        void fillgrid()
        {
            gvSubjects.DataSource = emp.select_subject();
            gvSubjects.DataBind();
        }

        void filldropdown()
        {
            con = emp.getcon();

            // Department Dropdown
            da = new SqlDataAdapter("select * from Department_tbl", con);
            ds = new DataSet();
            da.Fill(ds);
            ddlSubjectDepartment.Items.Clear();
            ddlSubjectDepartment.Items.Add("Select Department");
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                ddlSubjectDepartment.Items.Add(ds.Tables[0].Rows[i]["DepartmentName"].ToString());
            }

            // Faculty Dropdown
            da = new SqlDataAdapter("select * from User_tbl where Role='Faculty'", con);
            ds = new DataSet();
            da.Fill(ds);
            ddlSubjectFaculty.Items.Clear();
            ddlSubjectFaculty.Items.Add("Select Faculty");
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                ddlSubjectFaculty.Items.Add(ds.Tables[0].Rows[i]["FullName"].ToString());
            }
        }


        void clear()
        {
            txtSubjectCode.Text = "";
            txtSubjectName.Text = "";
            ddlSubjectDepartment.SelectedIndex = 0;
            ddlSubjectSemester.SelectedIndex = 0;
            ddlSubjectFaculty.SelectedIndex = 0;
            ddlSubjectStatus.SelectedIndex = 0;
            lblFormTitle.Text = "Add Subject";
            btnSaveSubject.Text = "Save Subject";
        }

        void filltext()
        {
            startcon();
            filldropdown();
            int id = Convert.ToInt32(ViewState["id"]);
            DataSet dsSub = emp.selectbyid_subject(id);
            if (dsSub.Tables[0].Rows.Count > 0)
            {
                txtSubjectCode.Text = dsSub.Tables[0].Rows[0]["SubjectCode"].ToString();
                txtSubjectName.Text = dsSub.Tables[0].Rows[0]["SubjectName"].ToString();

                string dept = dsSub.Tables[0].Rows[0]["Department"].ToString();
                string sem = dsSub.Tables[0].Rows[0]["Semester"].ToString();
                string fac = dsSub.Tables[0].Rows[0]["FacultyName"].ToString();
                string status = dsSub.Tables[0].Rows[0]["Status"].ToString();

                if (ddlSubjectDepartment.Items.FindByValue(dept) != null) ddlSubjectDepartment.SelectedValue = dept;
                if (ddlSubjectSemester.Items.FindByValue(sem) != null) ddlSubjectSemester.SelectedValue = sem;
                if (ddlSubjectFaculty.Items.FindByValue(fac) != null) ddlSubjectFaculty.SelectedValue = fac;
                if (ddlSubjectStatus.Items.FindByValue(status) != null) ddlSubjectStatus.SelectedValue = status;
            }
        }

        protected void btnAddSubject_Click(object sender, EventArgs e)
        {
            clear();
            subjectModal.Attributes["class"] = "modal custom-modal-backdrop show-modal";
        }

        protected void gvSubjects_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditSubject")
            {
                int id = Convert.ToInt16(e.CommandArgument);
                ViewState["id"] = id;
                lblFormTitle.Text = "Edit Subject";
                btnSaveSubject.Text = "Update Subject";
                filltext();
                subjectModal.Attributes["class"] = "modal custom-modal-backdrop show-modal";
            }
            else if (e.CommandName == "DeleteSubject")
            {
                int id = Convert.ToInt16(e.CommandArgument);
                ViewState["id"] = id;
                startcon();
                emp.delete_subject(Convert.ToInt16(ViewState["id"]));
                fillgrid();
            }
        }

        protected void btnSaveSubject_Click(object sender, EventArgs e)
        {
            if (btnSaveSubject.Text == "Save Subject")
            {
                startcon();
                emp.insert_subject(txtSubjectCode.Text, txtSubjectName.Text, ddlSubjectDepartment.SelectedValue, ddlSubjectSemester.SelectedValue, ddlSubjectFaculty.SelectedValue, ddlSubjectStatus.SelectedValue);
                clear();
                subjectModal.Attributes["class"] = "modal custom-modal-backdrop";
                fillgrid();
            }
            else
            {
                startcon();
                emp.update_subject(Convert.ToInt16(ViewState["id"]), txtSubjectCode.Text, txtSubjectName.Text, ddlSubjectDepartment.SelectedValue, ddlSubjectSemester.SelectedValue, ddlSubjectFaculty.SelectedValue, ddlSubjectStatus.SelectedValue);
                clear();
                subjectModal.Attributes["class"] = "modal custom-modal-backdrop";
                fillgrid();
            }
        }

        protected void btnCancelSubject_Click(object sender, EventArgs e)
        {
            clear();
            subjectModal.Attributes["class"] = "modal custom-modal-backdrop";
        }
    }
}