using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Secure_Paper_Evalution_System.Student
{
    public partial class Upcoming_Exmas : System.Web.UI.Page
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

        void loadUpcomingExams()
        {
            startcon();

            string name = Session["FullName"] != null ? Session["FullName"].ToString() : "";
            string query = "select PaperID, PaperName as ExamName, Subject, ExamType, isnull(ExamDate, '') as ExamDate, isnull(StartTime, '') as StartTime, isnull(EndTime, '') as EndTime from QuestionPaper_tbl where ApprovalStatus='Approved'";
            if (name != "")
            {
                query += " and PaperID not in (select isnull(PaperID, 0) from QuizResult_tbl where StudentName='" + name + "')";
            }
            query += " order by PaperID desc";

            da = new SqlDataAdapter(query, con);
            ds = new DataSet();
            da.Fill(ds);

            ds.Tables[0].Columns.Add("ExamTime");
            ds.Tables[0].Columns.Add("Duration");
            ds.Tables[0].Columns.Add("ExamStatus");
            ds.Tables[0].Columns.Add("ExamPage");

            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                string paperId = ds.Tables[0].Rows[i]["PaperID"].ToString();
                string examType = ds.Tables[0].Rows[i]["ExamType"].ToString();
                string examDate = ds.Tables[0].Rows[i]["ExamDate"].ToString();
                string startTime = ds.Tables[0].Rows[i]["StartTime"].ToString();
                string endTime = ds.Tables[0].Rows[i]["EndTime"].ToString();

                // Duration minutes calculate 
                string durationMins = "60";
                TimeSpan tsStart, tsEnd;
                if (TimeSpan.TryParse(startTime, out tsStart) && TimeSpan.TryParse(endTime, out tsEnd))
                {
                    double diff = (tsEnd - tsStart).TotalMinutes;
                    if (diff > 0) durationMins = diff.ToString();
                }

                // Live Exam Status check (Active Now vs Scheduled)
                string status = "Scheduled";
                if (examDate != "" && startTime != "" && endTime != "")
                {
                    if (emp.IsExamTimeActive(examDate, startTime, endTime))
                    {
                        status = "Active Now";
                    }
                }

                // ExamType mujab Start Exam button nu page URL
                string targetPage = "Quiz.aspx?PaperID=" + paperId;
                if (examType == "Theory")
                {
                    targetPage = "Theory_Exam.aspx?PaperID=" + paperId;
                }
                else if (examType == "Practical")
                {
                    targetPage = "Practical.aspx?PaperID=" + paperId;
                }

                ds.Tables[0].Rows[i]["ExamTime"] = startTime + " - " + endTime;
                ds.Tables[0].Rows[i]["Duration"] = durationMins;
                ds.Tables[0].Rows[i]["ExamStatus"] = status;
                ds.Tables[0].Rows[i]["ExamPage"] = targetPage;
            }

            gvUpcomingExams.DataSource = ds;
            gvUpcomingExams.DataBind();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                loadUpcomingExams();
            }
        }
    }
}