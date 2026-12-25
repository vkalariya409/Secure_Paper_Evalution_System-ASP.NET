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
            string name = Session["FullName"] != null ? Session["FullName"].ToString() : "";
            string query = "select * from Subject_tbl where Status='Active'";
            if (name != "")
            {
                query += " and SubjectName not in (select Subject from QuestionPaper_tbl where ExamType='Quiz' and ApprovalStatus <> 'Rejected' and FacultyName='" + name + "')";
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

        void bindgrid()
        {
            ds = ViewState["Questions"] as DataSet;
            int total = 0;

            if (ds != null && ds.Tables.Count > 0)
            {
                for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                {
                    ds.Tables[0].Rows[i]["QuestionNumber"] = i + 1;
                    total += Convert.ToInt32(ds.Tables[0].Rows[i]["Marks"]);
                }
                gvQuestions.DataSource = ds.Tables[0];
            }
            else
            {
                gvQuestions.DataSource = null;
            }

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

                // Empty structure mate SqlDataAdapter thi DataSet fill kari ne clear karyu che
                da = new SqlDataAdapter("select QuestionNumber, QuestionStatement, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, Marks from QuizQuestion_tbl where 1=0", con);
                ds = new DataSet();
                da.Fill(ds);

                ViewState["Questions"] = ds;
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

            ds = ViewState["Questions"] as DataSet;

            if (ViewState["EditIndex"] != null)
            {
                int index = Convert.ToInt32(ViewState["EditIndex"]);
                ds.Tables[0].Rows[index]["QuestionStatement"] = txtQuestionStatement.Text;
                ds.Tables[0].Rows[index]["OptionA"] = txtOptionA.Text;
                ds.Tables[0].Rows[index]["OptionB"] = txtOptionB.Text;
                ds.Tables[0].Rows[index]["OptionC"] = txtOptionC.Text;
                ds.Tables[0].Rows[index]["OptionD"] = txtOptionD.Text;
                ds.Tables[0].Rows[index]["CorrectAnswer"] = ddlCorrectAnswer.SelectedValue;
                ds.Tables[0].Rows[index]["Marks"] = txtMarks.Text;
            }
            else
            {
                ds.Tables[0].Rows.Add(
                    ds.Tables[0].Rows.Count + 1,
                    txtQuestionStatement.Text,
                    txtOptionA.Text,
                    txtOptionB.Text,
                    txtOptionC.Text,
                    txtOptionD.Text,
                    ddlCorrectAnswer.SelectedValue,
                    txtMarks.Text
                );
            }

            ViewState["Questions"] = ds;
            clearQuestionBox();
            bindgrid();
        }

        protected void gvQuestions_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            ds = ViewState["Questions"] as DataSet;

            if (e.CommandName == "UpdateQ")
            {
                int index = Convert.ToInt32(e.CommandArgument);
                GridViewRow row = ((Button)e.CommandSource).NamingContainer as GridViewRow;
                TextBox txtQ = row.FindControl("txtGridQuestion") as TextBox;
                TextBox txtM = row.FindControl("txtGridMarks") as TextBox;

                int newMarks;
                if (int.TryParse(txtM.Text, out newMarks) && newMarks > 0 && txtQ.Text != "")
                {
                    ds.Tables[0].Rows[index]["QuestionStatement"] = txtQ.Text;
                    ds.Tables[0].Rows[index]["Marks"] = newMarks;
                    ViewState["Questions"] = ds;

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
                ds.Tables[0].Rows[index].Delete();
                ds.AcceptChanges();
                ViewState["Questions"] = ds;

                bindgrid(); // Refresh grid and total marks
            }
        }

        protected void btnSubmitQuiz_Click(object sender, EventArgs e)
        {
            ds = ViewState["Questions"] as DataSet;

            if (txtExamName.Text == "" || ddlSubject.SelectedIndex == 0 || txtExamDate.Text == "" || txtStartTime.Text == "" || txtEndTime.Text == "")
            {
                Response.Write("<script>alert('Please fill Exam Name, Subject, Exam Date, Start Time, and End Time!');</script>");
                return;
            }

            if (ds == null || ds.Tables[0].Rows.Count == 0)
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
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                emp.insert_quiz_question(
                    paperId,
                    i + 1,
                    ds.Tables[0].Rows[i]["QuestionStatement"].ToString(),
                    ds.Tables[0].Rows[i]["OptionA"].ToString(),
                    ds.Tables[0].Rows[i]["OptionB"].ToString(),
                    ds.Tables[0].Rows[i]["OptionC"].ToString(),
                    ds.Tables[0].Rows[i]["OptionD"].ToString(),
                    ds.Tables[0].Rows[i]["CorrectAnswer"].ToString(),
                    Convert.ToInt32(ds.Tables[0].Rows[i]["Marks"])
                );
            }

            Response.Write("<script>alert('Quiz Encrypted & Submitted! Auto-unlocks on " + txtExamDate.Text + " (" + txtStartTime.Text + " - " + txtEndTime.Text + ").');</script>");

            txtExamName.Text = "";
            ddlSubject.SelectedIndex = 0;
            txtExamDate.Text = "";
            txtStartTime.Text = "";
            txtEndTime.Text = "";
            ds.Tables[0].Rows.Clear();
            ViewState["Questions"] = ds;
            clearQuestionBox();
            bindgrid();
            filldropdown();
        }
    }
}