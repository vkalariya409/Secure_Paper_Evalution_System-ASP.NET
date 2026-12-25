using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Admin
{
    public partial class Manage_Exams : System.Web.UI.Page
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

        // 1. Department dropdowns load karva mate
        void loadDepartments()
        {
            startcon();
            DataSet dsDept = emp.select_department();

            ddlFilterDept.DataSource = dsDept;
            ddlFilterDept.DataTextField = "DepartmentName";
            ddlFilterDept.DataValueField = "DepartmentName";
            ddlFilterDept.DataBind();
            ddlFilterDept.Items.Insert(0, new ListItem("All Departments", ""));

            ddlModalDept.DataSource = dsDept;
            ddlModalDept.DataTextField = "DepartmentName";
            ddlModalDept.DataValueField = "DepartmentName";
            ddlModalDept.DataBind();
            ddlModalDept.Items.Insert(0, "Select Department");
        }

        void loadSubjects()
        {
            startcon();
            string dept = ddlModalDept.SelectedValue.Trim();
            string sem = ddlModalSem.SelectedValue.Trim();

            string q = "select SubjectName from Subject_tbl where LTRIM(RTRIM(Department))='" + dept + "' and (Semester='" + sem + "' or Semester='Sem " + sem + "' or Semester='Semester " + sem + "')";
            da = new SqlDataAdapter(q, con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count == 0)
            {
                da = new SqlDataAdapter("select SubjectName from Subject_tbl where LTRIM(RTRIM(Department))='" + dept + "'", con);
                ds = new DataSet();
                da.Fill(ds);
            }

            ddlSubject.DataSource = ds;
            ddlSubject.DataTextField = "SubjectName";
            ddlSubject.DataValueField = "SubjectName";
            ddlSubject.DataBind();
            ddlSubject.Items.Insert(0, "Select Subject");
        }

        void fillgrid()
        {
            startcon();
            string query = "select * from Exam_tbl where Status <> 'Completed'";

            if (ddlFilterDept.SelectedValue != "")
            {
                query += " and ExamName like '" + ddlFilterDept.SelectedValue + "%'";
            }
            if (ddlFilterSem.SelectedValue != "")
            {
                query += " and ExamName like '%Sem " + ddlFilterSem.SelectedValue + "'";
            }

            query += " order by StartDate asc";

            da = new SqlDataAdapter(query, con);
            ds = new DataSet();
            da.Fill(ds);

            gvExams.DataSource = ds;
            gvExams.DataBind();
        }

        void clear()
        {
            ddlModalDept.SelectedIndex = 0;
            ddlModalSem.SelectedIndex = 0;
            ddlSubject.Items.Clear();
            ddlSubject.Items.Add("Select Subject");
            txtStartDate.Text = "";
            ddlTimeSlot.SelectedIndex = 0;
            ddlExamType.SelectedIndex = 0;
            txtDuration.Text = "180";
            ddlExamStatus.SelectedIndex = 0;
            lblExamFormTitle.Text = "Schedule Subject in Timetable";
            btnSaveExam.Text = "Add to Timetable";
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                loadDepartments();
                fillgrid();
            }
        }

        protected void ddlFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            fillgrid();
        }

        protected void btnResetFilter_Click(object sender, EventArgs e)
        {
            ddlFilterDept.SelectedIndex = 0;
            ddlFilterSem.SelectedIndex = 0;
            fillgrid();
        }

        protected void ddlModalDeptSem_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlModalDept.SelectedIndex > 0 && ddlModalSem.SelectedIndex > 0)
            {
                loadSubjects();
            }
            examModal.Attributes["class"] = "modal custom-modal-backdrop show-modal";
        }

        protected void btnAddExam_Click(object sender, EventArgs e)
        {
            clear();
            examModal.Attributes["class"] = "modal custom-modal-backdrop show-modal";
        }

        protected void gvExams_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt16(e.CommandArgument);

            if (e.CommandName == "EditExam")
            {
                startcon();
                loadDepartments();
                ViewState["id"] = id;
                DataSet dsEdit = emp.selectbyid_exam(id);

                if (dsEdit.Tables[0].Rows.Count > 0)
                {
                    // ExamName format: "MCA - Sem 3"
                    string deptSem = dsEdit.Tables[0].Rows[0]["ExamName"].ToString();
                    int pos = deptSem.IndexOf(" - Sem ");
                    if (pos > 0)
                    {
                        string dept = deptSem.Substring(0, pos);
                        string sem = deptSem.Substring(pos + 7);
                        if (ddlModalDept.Items.FindByValue(dept) != null) ddlModalDept.SelectedValue = dept;
                        if (ddlModalSem.Items.FindByValue(sem) != null) ddlModalSem.SelectedValue = sem;
                        loadSubjects();
                    }

                    string subj = dsEdit.Tables[0].Rows[0]["Subject"].ToString();
                    string type = dsEdit.Tables[0].Rows[0]["ExamType"].ToString();
                    string slot = dsEdit.Tables[0].Rows[0]["StartTime"].ToString();
                    string status = dsEdit.Tables[0].Rows[0]["Status"].ToString();

                    if (ddlSubject.Items.FindByValue(subj) != null) ddlSubject.SelectedValue = subj;
                    if (ddlExamType.Items.FindByValue(type) != null) ddlExamType.SelectedValue = type;
                    txtStartDate.Text = Convert.ToDateTime(dsEdit.Tables[0].Rows[0]["StartDate"]).ToString("yyyy-MM-dd");
                    if (ddlTimeSlot.Items.FindByValue(slot) != null) ddlTimeSlot.SelectedValue = slot;
                    txtDuration.Text = dsEdit.Tables[0].Rows[0]["Duration"].ToString();
                    if (ddlExamStatus.Items.FindByValue(status) != null) ddlExamStatus.SelectedValue = status;

                    lblExamFormTitle.Text = "Edit Timetable Slot";
                    btnSaveExam.Text = "Update Slot";
                    examModal.Attributes["class"] = "modal custom-modal-backdrop show-modal";
                }
            }
            else if (e.CommandName == "DeleteExam")
            {
                startcon();
                emp.delete_exam(id);
                fillgrid();
            }
        }

        protected void btnSaveExam_Click(object sender, EventArgs e)
        {
            startcon();
            string deptSem = ddlModalDept.SelectedValue + " - Sem " + ddlModalSem.SelectedValue;

            if (btnSaveExam.Text == "Add to Timetable")
            {
                emp.insert_exam(deptSem, ddlSubject.SelectedValue, ddlExamType.SelectedValue, txtStartDate.Text, ddlTimeSlot.SelectedValue, txtStartDate.Text, Convert.ToInt32(txtDuration.Text), ddlExamStatus.SelectedValue);
            }
            else
            {
                emp.update_exam(Convert.ToInt16(ViewState["id"]), deptSem, ddlSubject.SelectedValue, ddlExamType.SelectedValue, txtStartDate.Text, ddlTimeSlot.SelectedValue, txtStartDate.Text, Convert.ToInt32(txtDuration.Text), ddlExamStatus.SelectedValue);
            }

            clear();
            examModal.Attributes["class"] = "modal custom-modal-backdrop";
            fillgrid();
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            clear();
            examModal.Attributes["class"] = "modal custom-modal-backdrop";
        }
    }
}