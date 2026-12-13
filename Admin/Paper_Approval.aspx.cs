using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.IO;

namespace Secure_Paper_Evalution_System.Admin
{
    public partial class Paper_Approval : System.Web.UI.Page
    {
        User_bl emp;

        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
            if (!IsPostBack)
            {
                fillgrid();
            }
        }

        void startcon()
        {
            emp = new User_bl();
            emp.getcon();
        }

        void fillgrid()
        {
            if (ddlApprovalFilter.SelectedValue == "")
            {
                gvPaperApproval.DataSource = emp.select_papers();
            }
            else
            {
                gvPaperApproval.DataSource = emp.select_paper_status(ddlApprovalFilter.SelectedValue);
            }
            gvPaperApproval.DataBind();
        }

        void filltext()
        {
            int id = Convert.ToInt32(ViewState["id"]);
            var ds = emp.selectbyid_paper(id);
            txtPaperName.Text = ds.Tables[0].Rows[0]["PaperName"].ToString();
            txtFacultyName.Text = ds.Tables[0].Rows[0]["FacultyName"].ToString();
            txtPaperSubject.Text = ds.Tables[0].Rows[0]["Subject"].ToString();
            string examType = ds.Tables[0].Rows[0]["ExamType"].ToString();
            txtExamType.Text = examType;
            txtUploadDate.Text = ds.Tables[0].Rows[0]["UploadDate"].ToString();
            txtEncryptionStatus.Text = ds.Tables[0].Rows[0]["EncryptionStatus"].ToString();
            txtApprovalStatus.Text = ds.Tables[0].Rows[0]["ApprovalStatus"].ToString();

            if (examType == "Quiz")
            {
                divPaperFile.Visible = false;
                divQuizPreview.Visible = true;

                DataSet dsQ = emp.select_quiz_questions(id);
                DataTable dtPreview = new DataTable();
                dtPreview.Columns.Add("QuestionNumber");
                dtPreview.Columns.Add("QuestionStatement");
                dtPreview.Columns.Add("CorrectAnswer");
                dtPreview.Columns.Add("Marks");

                for (int i = 0; i < dsQ.Tables[0].Rows.Count; i++)
                {
                    dtPreview.Rows.Add(
                        dsQ.Tables[0].Rows[i]["QuestionNumber"].ToString(),
                        emp.DecryptText(dsQ.Tables[0].Rows[i]["QuestionStatement"].ToString()),
                        emp.DecryptText(dsQ.Tables[0].Rows[i]["CorrectAnswer"].ToString()),
                        dsQ.Tables[0].Rows[i]["Marks"].ToString()
                    );
                }

                gvQuizPreview.DataSource = dtPreview;
                gvQuizPreview.DataBind();
            }
            else
            {
                divPaperFile.Visible = true;
                divQuizPreview.Visible = false;
                ViewState["FilePath"] = ds.Tables[0].Rows[0]["FilePath"].ToString();
            }
        }

        protected void btnDownloadPaper_Click(object sender, EventArgs e)
        {
            if (ViewState["FilePath"] == null) return;

            string relativePath = ViewState["FilePath"].ToString();
            string fullPath = Server.MapPath(relativePath);

            if (File.Exists(fullPath))
            {
                startcon();
                byte[] pdfBytes = emp.DecryptFileToBytes(fullPath);

                Response.Clear();
                Response.ContentType = "application/pdf";
                Response.AddHeader("Content-Disposition", "inline; filename=QuestionPaper.pdf");
                Response.BinaryWrite(pdfBytes);
                Response.End();
            }
            else
            {
                Response.Write("<script>alert('Encrypted file not found on server!');</script>");
            }
        }

        protected void ddlApprovalFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            fillgrid();
        }

        protected void gvPaperApproval_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id;
            if (e.CommandArgument == null || !int.TryParse(e.CommandArgument.ToString(), out id))
            {
                return;
            }

            ViewState["id"] = id;

            if (e.CommandName == "ViewPaper")
            {
                filltext();
                paperModal.Attributes["class"] = "modal custom-modal-backdrop show-modal";
            }
            else if (e.CommandName == "ApprovePaper")
            {
                startcon();
                emp.update_paper_status(id, "Approved");
                fillgrid();
            }
            else if (e.CommandName == "RejectPaper")
            {
                startcon();
                emp.update_paper_status(id, "Rejected");
                fillgrid();
            }
            else if (e.CommandName == "DeletePaper")
            {
                startcon();
                emp.delete_paper(id);
                fillgrid();
            }
        }

        protected void btnApprove_Click(object sender, EventArgs e)
        {
            startcon();
            emp.update_paper_status(Convert.ToInt32(ViewState["id"]), "Approved");
            paperModal.Attributes["class"] = "modal custom-modal-backdrop";
            fillgrid();
        }

        protected void btnReject_Click(object sender, EventArgs e)
        {
            startcon();
            emp.update_paper_status(Convert.ToInt32(ViewState["id"]), "Rejected");
            paperModal.Attributes["class"] = "modal custom-modal-backdrop";
            fillgrid();
        }

        protected void btnDeleteModal_Click(object sender, EventArgs e)
        {
            startcon();
            emp.delete_paper(Convert.ToInt32(ViewState["id"]));
            paperModal.Attributes["class"] = "modal custom-modal-backdrop";
            fillgrid();
        }

        protected void btnCloseModal_Click(object sender, EventArgs e)
        {
            paperModal.Attributes["class"] = "modal custom-modal-backdrop";
        }
    }
}