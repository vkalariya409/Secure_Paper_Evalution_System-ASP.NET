using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Faculty
{
    public partial class Upload_Quiz : System.Web.UI.Page
    {
        User_bl emp;
        SqlConnection con;
        DataSet ds;
        SqlDataAdapter da;

        void startcon()
        {
            emp = new User_bl();
            con = emp.getcon();
        }

        void filldropdown()
        {
            con = emp.getcon();
            da = new SqlDataAdapter("select * from Subject_tbl where Status='Active'", con);
            ds = new DataSet();
            da.Fill(ds);

            ddlSubject.Items.Clear();
            ddlSubject.Items.Add("-- Select Subject --");

            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                ddlSubject.Items.Add(ds.Tables[0].Rows[i]["SubjectName"].ToString());
            }
        }

        void bindgrid()
        {
            DataTable dt = ViewState["Questions"] as DataTable;
            int total = 0;

            if (dt != null)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    dt.Rows[i]["QuestionNumber"] = i + 1;
                    total += Convert.ToInt32(dt.Rows[i]["Marks"]);
                }
            }

            gvQuestions.DataSource = dt;
            gvQuestions.DataBind();
            lblTotalMarks.Text = "Total Marks: " + total;
        }

        void clearQuestionBox()
        {
            txtQuestionStatement.Text = "";
            txtOptionA.Text = "";
            txtOptionB.Text = "";
            txtOptionC.Text = "";
            txtOptionD.Text = "";
            ddlCorrectAnswer.SelectedIndex = 0;
            txtMarks.Text = "2";
            btnAddQuestion.Text = "+ Add Question";
            ViewState["EditIndex"] = null;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
            if (!IsPostBack)
            {
                filldropdown();

                DataTable dt = new DataTable();
                dt.Columns.Add("QuestionNumber");
                dt.Columns.Add("QuestionStatement");
                dt.Columns.Add("OptionA");
                dt.Columns.Add("OptionB");
                dt.Columns.Add("OptionC");
                dt.Columns.Add("OptionD");
                dt.Columns.Add("CorrectAnswer");
                dt.Columns.Add("Marks");

                ViewState["Questions"] = dt;
                bindgrid();
            }
        }

        protected void btnAddQuestion_Click(object sender, EventArgs e)
        {
            if (txtQuestionStatement.Text == "" || txtOptionA.Text == "" || txtOptionB.Text == "")
            {
                Response.Write("<script>alert('Please enter question statement and options!');</script>");
                return;
            }

            DataTable dt = ViewState["Questions"] as DataTable;

            if (ViewState["EditIndex"] != null)
            {
                int index = Convert.ToInt32(ViewState["EditIndex"]);
                dt.Rows[index]["QuestionStatement"] = txtQuestionStatement.Text;
                dt.Rows[index]["OptionA"] = txtOptionA.Text;
                dt.Rows[index]["OptionB"] = txtOptionB.Text;
                dt.Rows[index]["OptionC"] = txtOptionC.Text;
                dt.Rows[index]["OptionD"] = txtOptionD.Text;
                dt.Rows[index]["CorrectAnswer"] = ddlCorrectAnswer.SelectedValue;
                dt.Rows[index]["Marks"] = txtMarks.Text;
            }
            else
            {
                dt.Rows.Add(dt.Rows.Count + 1, txtQuestionStatement.Text, txtOptionA.Text, txtOptionB.Text, txtOptionC.Text, txtOptionD.Text, ddlCorrectAnswer.SelectedValue, txtMarks.Text);
            }

            ViewState["Questions"] = dt;
            clearQuestionBox();
            bindgrid();
        }

        protected void gvQuestions_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            DataTable dt = ViewState["Questions"] as DataTable;

            if (e.CommandName == "UpdateQ")
            {
                int index = Convert.ToInt32(e.CommandArgument);
                GridViewRow row = ((Button)e.CommandSource).NamingContainer as GridViewRow;
                TextBox txtQ = row.FindControl("txtGridQuestion") as TextBox;
                TextBox txtM = row.FindControl("txtGridMarks") as TextBox;

                int newMarks;
                if (int.TryParse(txtM.Text, out newMarks) && newMarks > 0 && txtQ.Text != "")
                {
                    dt.Rows[index]["QuestionStatement"] = txtQ.Text;
                    dt.Rows[index]["Marks"] = newMarks;
                    ViewState["Questions"] = dt;

                    bindgrid(); // Refresh grid and total marks
                }
                else
                {
                    Response.Write("<script>alert('Please enter valid question and marks!');</script>");
                }
            }
            else if (e.CommandName == "DeleteQ")
            {
                int index = Convert.ToInt32(e.CommandArgument);
                dt.Rows[index].Delete();
                dt.AcceptChanges();
                ViewState["Questions"] = dt;

                bindgrid(); // Refresh grid and total marks
            }
        }
        protected void btnSubmitQuiz_Click(object sender, EventArgs e)
        {
            DataTable dt = ViewState["Questions"] as DataTable;

            if (txtExamName.Text == "" || ddlSubject.SelectedIndex == 0 || txtExamDate.Text == "" || txtStartTime.Text == "" || txtEndTime.Text == "")
            {
                Response.Write("<script>alert('Please fill Exam Name, Subject, Exam Date, Start Time, and End Time!');</script>");
                return;
            }

            if (dt == null || dt.Rows.Count == 0)
            {
                Response.Write("<script>alert('Please add at least 1 question!');</script>");
                return;
            }

            string facultyName = Session["FullName"] != null ? Session["FullName"].ToString() : "Faculty";
            string uploadDate = DateTime.Now.ToString("yyyy-MM-dd");

            startcon();

            // 1. User_bl mathi QuestionPaper_tbl ma insert kari PaperID melvo
            int paperId = emp.insert_quiz_paper(txtExamName.Text, facultyName, ddlSubject.SelectedValue, uploadDate, txtExamDate.Text, txtStartTime.Text, txtEndTime.Text);

            // 2. User_bl mathi badha questions Encrypt kari QuizQuestion_tbl ma save karo
            for (int i = 0; i < dt.Rows.Count; i++)
            {
                emp.insert_quiz_question(
                    paperId,
                    i + 1,
                    dt.Rows[i]["QuestionStatement"].ToString(),
                    dt.Rows[i]["OptionA"].ToString(),
                    dt.Rows[i]["OptionB"].ToString(),
                    dt.Rows[i]["OptionC"].ToString(),
                    dt.Rows[i]["OptionD"].ToString(),
                    dt.Rows[i]["CorrectAnswer"].ToString(),
                    Convert.ToInt32(dt.Rows[i]["Marks"])
                );
            }

            Response.Write("<script>alert('Quiz Encrypted & Submitted! Auto-unlocks on " + txtExamDate.Text + " (" + txtStartTime.Text + " - " + txtEndTime.Text + ").');</script>");

            txtExamName.Text = "";
            ddlSubject.SelectedIndex = 0;
            txtExamDate.Text = "";
            txtStartTime.Text = "";
            txtEndTime.Text = "";
            dt.Rows.Clear();
            ViewState["Questions"] = dt;
            clearQuestionBox();
            bindgrid();
        }
    }
}