using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using System.IO;

using iTextSharp.text;
using iTextSharp.text.pdf;

namespace OnlineCourse
{
    public partial class ExamResultReport : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;

        string s = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }

        void fillgrid()
        {
            getcon();

            cmd = new SqlCommand(
                "select ResultID, StudentID, CourseID, TotalQuestions, CorrectAnswers, TotalMarks, ObtainedMarks, ExamDate from Result_tbl", con);

            da = new SqlDataAdapter(cmd);

            ds = new DataSet();
            da.Fill(ds);

            gvExamResults.DataSource = ds;
            gvExamResults.DataBind();

            con.Close();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                fillgrid();
            }
        }

        protected void btnDownload_Click(object sender, EventArgs e)
        {
            getcon();

            cmd = new SqlCommand(
                "select ResultID, StudentID, CourseID, TotalQuestions, CorrectAnswers, TotalMarks, ObtainedMarks, ExamDate from Result_tbl", con);

            da = new SqlDataAdapter(cmd);

            ds = new DataSet();
            da.Fill(ds);

            con.Close();

            Document doc = new Document(PageSize.A4.Rotate(), 20, 20, 30, 30);

            MemoryStream ms = new MemoryStream();

            PdfWriter.GetInstance(doc, ms);

            doc.Open();

            Font titleFont = FontFactory.GetFont(
                FontFactory.HELVETICA_BOLD, 20);

            Font headingFont = FontFactory.GetFont(
                FontFactory.HELVETICA_BOLD, 9);

            Paragraph title = new Paragraph(
                "LearnSphere - Exam Result Report", titleFont);

            title.Alignment = Element.ALIGN_CENTER;

            doc.Add(title);

            doc.Add(new Paragraph(" "));

            Paragraph subtitle = new Paragraph(
                "Student Examination Result Details");

            subtitle.Alignment = Element.ALIGN_CENTER;

            doc.Add(subtitle);

            doc.Add(new Paragraph(" "));

            PdfPTable table = new PdfPTable(8);

            table.WidthPercentage = 100;

            table.SetWidths(new float[] { 1, 1.5f, 1.5f, 1.5f, 1.5f, 1.5f, 1.5f, 2 });

            string[] headers = {
                "Result ID",
                "Student ID",
                "Course ID",
                "Total Questions",
                "Correct Answers",
                "Total Marks",
                "Obtained Marks",
                "Exam Date"
            };

            for (int i = 0; i < headers.Length; i++)
            {
                PdfPCell cell = new PdfPCell(
                    new Phrase(headers[i], headingFont));

                cell.BackgroundColor = new BaseColor(18, 59, 99);

                cell.HorizontalAlignment = Element.ALIGN_CENTER;

                cell.Padding = 8;

                cell.Phrase.Font.Color = BaseColor.WHITE;

                table.AddCell(cell);
            }

            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                table.AddCell(ds.Tables[0].Rows[i]["ResultID"].ToString());

                table.AddCell(ds.Tables[0].Rows[i]["StudentID"].ToString());

                table.AddCell(ds.Tables[0].Rows[i]["CourseID"].ToString());

                table.AddCell(ds.Tables[0].Rows[i]["TotalQuestions"].ToString());

                table.AddCell(ds.Tables[0].Rows[i]["CorrectAnswers"].ToString());

                table.AddCell(ds.Tables[0].Rows[i]["TotalMarks"].ToString());

                table.AddCell(ds.Tables[0].Rows[i]["ObtainedMarks"].ToString());

                table.AddCell(Convert.ToDateTime(
                    ds.Tables[0].Rows[i]["ExamDate"]).ToString("dd-MM-yyyy"));
            }

            doc.Add(table);

            doc.Close();

            Response.Clear();

            Response.ContentType = "application/pdf";

            Response.AddHeader(
                "content-disposition",
                "attachment;filename=ExamResultReport.pdf");

            Response.BinaryWrite(ms.ToArray());

            Response.End();
        }
    }
}