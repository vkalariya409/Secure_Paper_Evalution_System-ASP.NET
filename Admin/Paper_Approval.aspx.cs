using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;

namespace Secure_Paper_Evalution_System.Admin
{
    public partial class Paper_Approval : System.Web.UI.Page
    {
        User_bl emp;
        DataSet ds;
        int id;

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
            id = Convert.ToInt32(ViewState["id"]);
            ds = emp.selectbyid_paper(id);

            txtPaperName.Text = ds.Tables[0].Rows[0]["PaperName"].ToString();
            txtFacultyName.Text = ds.Tables[0].Rows[0]["FacultyName"].ToString();
            txtPaperSubject.Text = ds.Tables[0].Rows[0]["Subject"].ToString();
            txtExamType.Text = ds.Tables[0].Rows[0]["ExamType"].ToString();
            txtUploadDate.Text = ds.Tables[0].Rows[0]["UploadDate"].ToString();
            txtEncryptionStatus.Text = ds.Tables[0].Rows[0]["EncryptionStatus"].ToString();
            txtApprovalStatus.Text = ds.Tables[0].Rows[0]["ApprovalStatus"].ToString();

            if (txtExamType.Text == "Quiz")
            {
                divPaperFile.Visible = false;
                divQuizPreview.Visible = true;

                ds = emp.select_quiz_questions(id);
                for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                {
                    ds.Tables[0].Rows[i]["QuestionStatement"] = emp.DecryptText(ds.Tables[0].Rows[i]["QuestionStatement"].ToString());
                    ds.Tables[0].Rows[i]["CorrectAnswer"] = emp.DecryptText(ds.Tables[0].Rows[i]["CorrectAnswer"].ToString());
                }

                gvQuizPreview.DataSource = ds;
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
            if (ViewState["FilePath"] == null)
            {
                return;
            }

            string fullPath = Server.MapPath(ViewState["FilePath"].ToString());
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
                Response.Write("<script>alert('Encrypted file not found on server!')</script>");
            }
        }

        protected void ddlApprovalFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            fillgrid();
        }

        protected void gvPaperApproval_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            id = Convert.ToInt32(e.CommandArgument);
            ViewState["id"] = id;
            startcon();

            if (e.CommandName == "ViewPaper")
            {
                filltext();
                paperModal.Attributes["class"] = "modal custom-modal-backdrop show-modal";
            }
            else if (e.CommandName == "ApprovePaper")
            {
                emp.update_paper_status(id, "Approved");
                fillgrid();
            }
            else if (e.CommandName == "RejectPaper")
            {
                emp.update_paper_status(id, "Rejected");
                fillgrid();
            }
            else if (e.CommandName == "DeletePaper")
            {
                emp.delete_paper(id);
                fillgrid();
            }
        }

        protected void btnApprove_Click(object sender, EventArgs e)
        {
            startcon();
            id = Convert.ToInt32(ViewState["id"]);
            emp.update_paper_status(id, "Approved");
            paperModal.Attributes["class"] = "modal custom-modal-backdrop";
            fillgrid();
        }

        protected void btnReject_Click(object sender, EventArgs e)
        {
            startcon();
            id = Convert.ToInt32(ViewState["id"]);
            emp.update_paper_status(id, "Rejected");
            paperModal.Attributes["class"] = "modal custom-modal-backdrop";
            fillgrid();
        }

        protected void btnDeleteModal_Click(object sender, EventArgs e)
        {
            startcon();
            id = Convert.ToInt32(ViewState["id"]);
            emp.delete_paper(id);
            paperModal.Attributes["class"] = "modal custom-modal-backdrop";
            fillgrid();
        }

        protected void btnCloseModal_Click(object sender, EventArgs e)
        {
            paperModal.Attributes["class"] = "modal custom-modal-backdrop";
        }
    }
}