using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.Mail;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Net;
using System.Net.Mail;

namespace Secure_Paper_Evalution_System
{
    public class User_bl
    {
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;

        string s = ConfigurationManager.ConnectionStrings["db"].ConnectionString;

        public SqlConnection getcon()
        {
            con = new SqlConnection(s);
            con.Open();
            return con;
        }

        public void insert(string role, string name, string email, string password)
        {
            cmd = new SqlCommand(
                "INSERT INTO User_tbl (Role, FullName, Email, Password) VALUES ('" + role + "', '" + name + "', '" + email + "', '" + password + "')", con);
            cmd.ExecuteNonQuery();
        }

        public void insert_department(string code, string name, string hod)
        {
            cmd = new SqlCommand("insert into Department_tbl(DepartmentCode,DepartmentName,HeadOfDepartment) values('" + code + "','" + name + "','" + hod + "')", con);
            cmd.ExecuteNonQuery();
        }
        public void update(int id, string name, string email, string password)
        {
            cmd = new SqlCommand("update User_tbl set FullName='" + name + "', Email='" + email + "', Password='" + password + "' where U_Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }
        public void update_department(int id, string code, string name, string hod)
        {
            cmd = new SqlCommand("update Department_tbl set DepartmentCode='" + code + "', DepartmentName='" + name + "', HeadOfDepartment='" + hod + "' where DepartmentID='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }
        public void delete_department(int id)
        {
            cmd = new SqlCommand("delete from Department_tbl where DepartmentID='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }
        public DataSet select_department()
        {
            da = new SqlDataAdapter("select * from Department_tbl", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }
        public DataSet selectbyid_department(int id)
        {
            da = new SqlDataAdapter("select * from Department_tbl where DepartmentID='" + id + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }
        public void delete(int id)
        {
            cmd = new SqlCommand("delete from User_tbl where U_Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet select_student()
        {
            da = new SqlDataAdapter("select * from User_tbl where Role='Student'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }
        public DataSet select_faculty()
        {
            da = new SqlDataAdapter("select * from User_tbl where Role='Faculty'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }
        public DataSet select_evaluator()
        {
            da = new SqlDataAdapter("select * from User_tbl where Role='Evaluator'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectbyid(int id)
        {
            da = new SqlDataAdapter("select * from User_tbl where U_Id='" + id + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        // Dropdown Fill Karva Mate Methods
       
      
        // Subject CRUD Methods
        public void insert_subject(string code, string name, string dept, string sem, string faculty, string status)
        {
            cmd = new SqlCommand("insert into Subject_tbl(SubjectCode,SubjectName,Department,Semester,FacultyName,Status) values('" + code + "','" + name + "','" + dept + "','" + sem + "','" + faculty + "','" + status + "')", con);
            cmd.ExecuteNonQuery();
        }

        public void update_subject(int id, string code, string name, string dept, string sem, string faculty, string status)
        {
            cmd = new SqlCommand("update Subject_tbl set SubjectCode='" + code + "', SubjectName='" + name + "', Department='" + dept + "', Semester='" + sem + "', FacultyName='" + faculty + "', Status='" + status + "' where SubjectID='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void delete_subject(int id)
        {
            cmd = new SqlCommand("delete from Subject_tbl where SubjectID='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet select_subject()
        {
            da = new SqlDataAdapter("select * from Subject_tbl", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectbyid_subject(int id)
        {
            da = new SqlDataAdapter("select * from Subject_tbl where SubjectID='" + id + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }
        // Exam CRUD Methods
        public void insert_exam(string name, string subject, string type, string sdate, string stime, string edate, int duration, string status)
        {
            cmd = new SqlCommand("insert into Exam_tbl(ExamName,Subject,ExamType,StartDate,StartTime,EndDate,Duration,Status) values('" + name + "','" + subject + "','" + type + "','" + sdate + "','" + stime + "','" + edate + "','" + duration + "','" + status + "')", con);
            cmd.ExecuteNonQuery();
        }

        public void update_exam(int id, string name, string subject, string type, string sdate, string stime, string edate, int duration, string status)
        {
            cmd = new SqlCommand("update Exam_tbl set ExamName='" + name + "', Subject='" + subject + "', ExamType='" + type + "', StartDate='" + sdate + "', StartTime='" + stime + "', EndDate='" + edate + "', Duration='" + duration + "', Status='" + status + "' where ExamID='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void delete_exam(int id)
        {
            cmd = new SqlCommand("delete from Exam_tbl where ExamID='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet select_exam()
        {
            da = new SqlDataAdapter("select * from Exam_tbl", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectbyid_exam(int id)
        {
            da = new SqlDataAdapter("select * from Exam_tbl where ExamID='" + id + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        // Paper Approval Methods
        public DataSet select_papers()
        {
            da = new SqlDataAdapter("select * from QuestionPaper_tbl", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectbyid_paper(int id)
        {
            da = new SqlDataAdapter("select * from QuestionPaper_tbl where PaperID='" + id + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet select_paper_status(string status)
        {
            da = new SqlDataAdapter("select * from QuestionPaper_tbl where ApprovalStatus='" + status + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void update_paper_status(int id, string status)
        {
            cmd = new SqlCommand("update QuestionPaper_tbl set ApprovalStatus='" + status + "' where PaperID='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        // Exam Monitoring Method
        public DataSet select_monitoring()
        {
            da = new SqlDataAdapter("select * from ExamMonitoring_tbl", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        // Faculty Assigned Subjects
        // Faculty Assigned Subjects (Updated column name to FacultyName)
        public DataSet select_faculty_subjects(string facultyName)
        {
            if (string.IsNullOrEmpty(facultyName))
            {
                da = new SqlDataAdapter("select * from Subject_tbl", con);
            }
            else
            {
                da = new SqlDataAdapter("select * from Subject_tbl where FacultyName='" + facultyName + "'", con);
            }
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        // Admin Manage_Student Update Method (Enrollment, Dept, Sem, Status sathe)
        public void update_student(int id, string name, string email, string password, string enrollment, string dept, string sem, string status)
        {
            cmd = new SqlCommand("update User_tbl set FullName='" + name + "', Email='" + email + "', Password='" + password + "', EnrollmentNo='" + enrollment + "', Department='" + dept + "', Semester='" + sem + "', Status='" + status + "' where U_Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }
        public void insert_student(string role, string name, string email, string password, string enrollment, string dept, string sem)
        {
            cmd = new SqlCommand(
                "INSERT INTO User_tbl (Role, FullName, Email, Password, EnrollmentNo, Department, Semester, Status) VALUES ('" + role + "', '" + name + "', '" + email + "', '" + password + "', '" + enrollment + "', '" + dept + "', '" + sem + "', 'Active')", con);
            cmd.ExecuteNonQuery();
        }
        // 1. AES Encryption Method
        public string EncryptText(string plainText)
        {
            string key = "SecurePaper@2026";
            byte[] iv = new byte[16];
            byte[] array;

            using (Aes aes = Aes.Create())
            {
                aes.Key = Encoding.UTF8.GetBytes(key);
                aes.IV = iv;
                ICryptoTransform encryptor = aes.CreateEncryptor(aes.Key, aes.IV);

                using (MemoryStream ms = new MemoryStream())
                {
                    using (CryptoStream cs = new CryptoStream(ms, encryptor, CryptoStreamMode.Write))
                    {
                        using (StreamWriter sw = new StreamWriter(cs))
                        {
                            sw.Write(plainText);
                        }
                        array = ms.ToArray();
                    }
                }
            }
            return Convert.ToBase64String(array);
        }

        // 2. AES Decryption Method
        public string DecryptText(string cipherText)
        {
            string key = "SecurePaper@2026";
            byte[] iv = new byte[16];
            byte[] buffer = Convert.FromBase64String(cipherText);

            using (Aes aes = Aes.Create())
            {
                aes.Key = Encoding.UTF8.GetBytes(key);
                aes.IV = iv;
                ICryptoTransform decryptor = aes.CreateDecryptor(aes.Key, aes.IV);

                using (MemoryStream ms = new MemoryStream(buffer))
                {
                    using (CryptoStream cs = new CryptoStream(ms, decryptor, CryptoStreamMode.Read))
                    {
                        using (StreamReader sr = new StreamReader(cs))
                        {
                            return sr.ReadToEnd();
                        }
                    }
                }
            }
        }

        // 3. Time-Lock Check Method (Exam Date + StartTime thi EndTime vachhe j true)
        public bool IsExamTimeActive(string examDate, string startTime, string endTime)
        {
            DateTime startDateTime = DateTime.Parse(examDate + " " + startTime);
            DateTime endDateTime = DateTime.Parse(examDate + " " + endTime);
            DateTime now = DateTime.Now;

            if (now >= startDateTime && now <= endDateTime)
            {
                return true;
            }
            return false;
        }

        // 4. Insert Quiz Master into QuestionPaper_tbl & Return PaperID
        public int insert_quiz_paper(string paperName, string facultyName, string subject, string uploadDate, string examDate, string startTime, string endTime)
        {
            cmd = new SqlCommand("insert into QuestionPaper_tbl (PaperName, FacultyName, Subject, ExamType, UploadDate, EncryptionStatus, ApprovalStatus, FilePath, ExamDate, StartTime, EndTime) output INSERTED.PaperID values ('" + paperName + "', '" + facultyName + "', '" + subject + "', 'Quiz', '" + uploadDate + "', 'Encrypted', 'Pending', 'MCQ Quiz', '" + examDate + "', '" + startTime + "', '" + endTime + "')", con);
            int paperId = Convert.ToInt32(cmd.ExecuteScalar());
            return paperId;
        }

        // 5. Insert Encrypted Quiz Question into QuizQuestion_tbl
        public void insert_quiz_question(int paperId, int qNo, string question, string optA, string optB, string optC, string optD, string ans, int marks)
        {
            string encQ = EncryptText(question);
            string encA = EncryptText(optA);
            string encB = EncryptText(optB);
            string encC = EncryptText(optC);
            string encD = EncryptText(optD);
            string encAns = EncryptText(ans);

            cmd = new SqlCommand("insert into QuizQuestion_tbl (PaperID, QuestionNumber, QuestionStatement, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, Marks) values (" + paperId + ", " + qNo + ", '" + encQ + "', '" + encA + "', '" + encB + "', '" + encC + "', '" + encD + "', '" + encAns + "', " + marks + ")", con);
            cmd.ExecuteNonQuery();
        }

        // 6. Select Quiz Questions by PaperID (Student Exam / Preview Mate)
        public DataSet select_quiz_questions(int paperId)
        {
            da = new SqlDataAdapter("select * from QuizQuestion_tbl where PaperID=" + paperId + " order by QuestionNumber", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        // 1. AES-256 PDF File Encryption Method
        public void EncryptFile(string inputFilePath, string outputFilePath)
        {
            string key = "SecurePaper@2026";
            byte[] iv = new byte[16];

            using (Aes aes = Aes.Create())
            {
                aes.Key = Encoding.UTF8.GetBytes(key);
                aes.IV = iv;

                using (FileStream fsOutput = new FileStream(outputFilePath, FileMode.Create))
                {
                    using (CryptoStream cs = new CryptoStream(fsOutput, aes.CreateEncryptor(), CryptoStreamMode.Write))
                    {
                        using (FileStream fsInput = new FileStream(inputFilePath, FileMode.Open))
                        {
                            fsInput.CopyTo(cs);
                        }
                    }
                }
            }
        }

        // 2. AES-256 PDF File Decryption Method (Student Exam / Admin Preview Mate)
        public byte[] DecryptFileToBytes(string encryptedFilePath)
        {
            string key = "SecurePaper@2026";
            byte[] iv = new byte[16];

            using (Aes aes = Aes.Create())
            {
                aes.Key = Encoding.UTF8.GetBytes(key);
                aes.IV = iv;

                using (FileStream fsInput = new FileStream(encryptedFilePath, FileMode.Open))
                {
                    using (CryptoStream cs = new CryptoStream(fsInput, aes.CreateDecryptor(), CryptoStreamMode.Read))
                    {
                        using (MemoryStream ms = new MemoryStream())
                        {
                            cs.CopyTo(ms);
                            return ms.ToArray();
                        }
                    }
                }
            }
        }

        // 3. Insert Encrypted Practical / Theory Paper into QuestionPaper_tbl
        public void insert_encrypted_paper(string paperName, string facultyName, string subject, string examType, string uploadDate, string filePath, string examDate, string startTime, string endTime)
        {
            cmd = new SqlCommand("insert into QuestionPaper_tbl (PaperName, FacultyName, Subject, ExamType, UploadDate, EncryptionStatus, ApprovalStatus, FilePath, ExamDate, StartTime, EndTime) values ('" + paperName + "', '" + facultyName + "', '" + subject + "', '" + examType + "', '" + uploadDate + "', 'Encrypted', 'Pending', '" + filePath + "', '" + examDate + "', '" + startTime + "', '" + endTime + "')", con);
            cmd.ExecuteNonQuery();
        }

        public void delete_paper(int id)
        {
            cmd = new SqlCommand("delete from QuizQuestion_tbl where PaperID='" + id + "'", con);
            cmd.ExecuteNonQuery();

            cmd = new SqlCommand("delete from QuestionPaper_tbl where PaperID='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }
        // Send OTP to Evaluator's Email 
        public bool SendOtpEmail(string toEmail, string otp)
        {
            try
            {
                MailMessage mail = new MailMessage();
                mail.From = new MailAddress("vkalariya238@gmail.com"); 
                mail.To.Add(toEmail);
                mail.Subject = "Paper Evaluation OTP - Secure Paper Evaluation System";
                mail.Body = "Hello,\n\nYour 6-digit OTP to unlock the answer sheet is: " + otp + "\n\nNote: This OTP is valid for 5 minutes.";

                SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587);
                smtp.Credentials = new NetworkCredential("kalariya238@gmail.com", "iacj aiyy pmyp xect"); // Gmail App Password
                smtp.EnableSsl = true;
                smtp.Send(mail);

                return true; //send email succesfully
            }
            catch
            {
                return false; // If there is no internet or the password is not set, return false
            }
        }
    }
}