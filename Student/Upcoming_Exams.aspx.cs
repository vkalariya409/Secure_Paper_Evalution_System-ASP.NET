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

            da = new SqlDataAdapter("select * from QuestionPaper_tbl where ApprovalStatus='Approved' order by PaperID desc", con);
            ds = new DataSet();
            da.Fill(ds);

            DataTable dt = new DataTable();
            dt.Columns.Add("ExamName");
            dt.Columns.Add("Subject");
            dt.Columns.Add("ExamType");
            dt.Columns.Add("ExamDate");
            dt.Columns.Add("ExamTime");
            dt.Columns.Add("Duration");
            dt.Columns.Add("ExamStatus");
            dt.Columns.Add("ExamPage");

            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                DataRow r = ds.Tables[0].Rows[i];

                string paperId = r["PaperID"].ToString();
                string examName = r["PaperName"].ToString();
                string subject = r["Subject"].ToString();
                string examType = r["ExamType"].ToString();
                string examDate = r["ExamDate"] != DBNull.Value ? r["ExamDate"].ToString() : "";
                string startTime = r["StartTime"] != DBNull.Value ? r["StartTime"].ToString() : "";
                string endTime = r["EndTime"] != DBNull.Value ? r["EndTime"].ToString() : "";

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

                dt.Rows.Add( examName,subject, examType,examDate,startTime + " - " + endTime,durationMins,status, targetPage);

            }

            gvUpcomingExams.DataSource = dt;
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