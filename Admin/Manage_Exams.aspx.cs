using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace Secure_Paper_Evalution_System.Admin
{
    public partial class Manage_Exams : System.Web.UI.Page
    {
        User_bl emp;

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
            gvExams.DataSource = emp.select_exam();
            gvExams.DataBind();
        }

        void filldropdown()
        {
            ddlSubject.DataSource = emp.select_subject();
            ddlSubject.DataTextField = "SubjectName";
            ddlSubject.DataValueField = "SubjectName";
            ddlSubject.DataBind();
            ddlSubject.Items.Insert(0, "Select Subject");
        }

        void clear()
        {
            txtExamName.Text = "";
            ddlSubject.SelectedIndex = 0;
            ddlExamType.SelectedIndex = 0;
            txtStartDate.Text = "";
            txtStartTime.Text = "";
            txtEndDate.Text = "";
            txtDuration.Text = "";
            ddlExamStatus.SelectedIndex = 0;
            lblExamFormTitle.Text = "Add Exam";
            btnSaveExam.Text = "Save Exam";
        }

        void filltext()
        {
            int id = Convert.ToInt16(ViewState["id"]);
            var ds = emp.selectbyid_exam(id);
            txtExamName.Text = ds.Tables[0].Rows[0]["ExamName"].ToString();
            ddlSubject.SelectedValue = ds.Tables[0].Rows[0]["Subject"].ToString();
            ddlExamType.SelectedValue = ds.Tables[0].Rows[0]["ExamType"].ToString();
            txtStartDate.Text = Convert.ToDateTime(ds.Tables[0].Rows[0]["StartDate"]).ToString("yyyy-MM-dd");
            txtStartTime.Text = ds.Tables[0].Rows[0]["StartTime"].ToString();
            txtEndDate.Text = Convert.ToDateTime(ds.Tables[0].Rows[0]["EndDate"]).ToString("yyyy-MM-dd");
            txtDuration.Text = ds.Tables[0].Rows[0]["Duration"].ToString();
            ddlExamStatus.SelectedValue = ds.Tables[0].Rows[0]["Status"].ToString();
        }

        protected void btnAddExam_Click(object sender, EventArgs e)
        {
            clear();
            examModal.Attributes["class"] = "modal custom-modal-backdrop show-modal";
        }

        protected void gvExams_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditExam")
            {
                int id = Convert.ToInt16(e.CommandArgument);
                ViewState["id"] = id;
                lblExamFormTitle.Text = "Edit Exam";
                btnSaveExam.Text = "Update Exam";
                filltext();
                examModal.Attributes["class"] = "modal custom-modal-backdrop show-modal";
            }
            else if (e.CommandName == "DeleteExam")
            {
                int id = Convert.ToInt16(e.CommandArgument);
                ViewState["id"] = id;
                startcon();
                emp.delete_exam(Convert.ToInt16(ViewState["id"]));
                fillgrid();
            }
        }

        protected void btnSaveExam_Click(object sender, EventArgs e)
        {
            if (btnSaveExam.Text == "Save Exam")
            {
                startcon();
                emp.insert_exam(txtExamName.Text, ddlSubject.SelectedValue, ddlExamType.SelectedValue, txtStartDate.Text, txtStartTime.Text, txtEndDate.Text, Convert.ToInt32(txtDuration.Text), ddlExamStatus.SelectedValue);
                clear();
                examModal.Attributes["class"] = "modal custom-modal-backdrop";
                fillgrid();
            }
            else
            {
                startcon();
                emp.update_exam(Convert.ToInt16(ViewState["id"]), txtExamName.Text, ddlSubject.SelectedValue, ddlExamType.SelectedValue, txtStartDate.Text, txtStartTime.Text, txtEndDate.Text, Convert.ToInt32(txtDuration.Text), ddlExamStatus.SelectedValue);
                clear();
                examModal.Attributes["class"] = "modal custom-modal-backdrop";
                fillgrid();
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            clear();
            examModal.Attributes["class"] = "modal custom-modal-backdrop";
        }
    }
}