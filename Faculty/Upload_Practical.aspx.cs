using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;

namespace Secure_Paper_Evalution_System.Faculty
{
    public partial class Upload_Practical : System.Web.UI.Page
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

        void filldropdown()
        {
            startcon();
            string name = Session["FullName"] != null ? Session["FullName"].ToString() : "";
            string query = "select * from Subject_tbl where Status='Active'";
            if (name != "")
            {
                query += " and SubjectName not in (select Subject from QuestionPaper_tbl where ExamType='Practical' and ApprovalStatus <> 'Rejected' and FacultyName='" + name + "')";
            }
            da = new SqlDataAdapter(query, con);
            ds = new DataSet();
            da.Fill(ds);

            ddlSubject.Items.Clear();
            ddlSubject.Items.Add("-- Select Subject --");

            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                ddlSubject.Items.Add(ds.Tables[0].Rows[i]["SubjectName"].ToString());
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                filldropdown();
            }
        }

        protected void btnSubmitPractical_Click(object sender, EventArgs e)
        {
            if (txtPracticalName.Text == "" || ddlSubject.SelectedIndex == 0 || txtExamDate.Text == "" || txtStartTime.Text == "" || txtEndTime.Text == "")
            {
                Response.Write("<script>alert('Please fill Practical Name, Subject, Exam Date, Start Time, and End Time!');</script>");
                return;
            }

            if (!filePractical.HasFile)
            {
                Response.Write("<script>alert('Please select a PDF file to encrypt and upload!');</script>");
                return;
            }

            string ext = Path.GetExtension(filePractical.FileName).ToLower();
            if (ext != ".pdf")
            {
                Response.Write("<script>alert('Only PDF files are allowed!');</script>");
                return;
            }

            string originalFileName = Path.GetFileName(filePractical.FileName);
            string folderPath = Server.MapPath("~/EncryptedPapers/");
            if (!Directory.Exists(folderPath))
            {
                Directory.CreateDirectory(folderPath);
            }

            // 1. Temporary original file save karo
            string tempFilePath = Path.Combine(folderPath, "TEMP_" + Guid.NewGuid().ToString() + ".pdf");
            filePractical.SaveAs(tempFilePath);

            // 2. AES-256 thi encrypt kari .enc file banavo & temp original file delete karo
            string encryptedFileName = "ENC_" + DateTime.Now.ToString("yyyyMMddHHmmss") + "_" + Path.GetFileNameWithoutExtension(originalFileName) + ".enc";
            string encryptedFullPath = Path.Combine(folderPath, encryptedFileName);

            startcon();
            emp.EncryptFile(tempFilePath, encryptedFullPath);

            // Original unencrypted PDF delete karo (Security mate)
            if (File.Exists(tempFilePath))
            {
                File.Delete(tempFilePath);
            }

            // 3. Database ma save karo
            string facultyName = Session["FullName"] != null ? Session["FullName"].ToString() : "Faculty";
            string uploadDate = DateTime.Now.ToString("yyyy-MM-dd");
            string dbFilePath = "~/EncryptedPapers/" + encryptedFileName;

            emp.insert_encrypted_paper(
                txtPracticalName.Text,
                facultyName,
                ddlSubject.SelectedValue,
                "Practical",
                uploadDate,
                dbFilePath,
                txtExamDate.Text,
                txtStartTime.Text,
                txtEndTime.Text
            );

            // Status Box Update
            lblEncryptionStatus.CssClass = "badge-sp success";
            lblEncryptionStatus.Text = "AES-256 Encrypted";
            lblOriginalFileName.Text = originalFileName;
            lblEncryptedFileName.Text = encryptedFileName;

            Response.Write("<script>alert('Practical PDF Encrypted (AES-256) & Submitted! Unlocks on " + txtExamDate.Text + " (" + txtStartTime.Text + " - " + txtEndTime.Text + ").');</script>");

            txtPracticalName.Text = "";
            ddlSubject.SelectedIndex = 0;
            txtExamDate.Text = "";
            txtStartTime.Text = "";
            txtEndTime.Text = "";
            txtPracticalDetails.Text = "";
            filldropdown();
        }
    }
}