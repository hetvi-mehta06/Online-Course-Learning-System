using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

// Add new namespace

using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using System.IO;

using iTextSharp.text;
using iTextSharp.text.pdf;

namespace OnlineCourse
{
    public partial class EnrollmentReport : System.Web.UI.Page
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
                "select ID, StudentName, CourseName, EnrollDate, Progress, CertificateStatus " +
                "from Enrollments_tbl", con);

            da = new SqlDataAdapter(cmd);

            ds = new DataSet();
            da.Fill(ds);

            gvEnrollments.DataSource = ds;
            gvEnrollments.DataBind();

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
                "select ID, StudentName, CourseName, EnrollDate, Progress, CertificateStatus " +
                "from Enrollments_tbl", con);

            da = new SqlDataAdapter(cmd);

            ds = new DataSet();
            da.Fill(ds);

            con.Close();

            Document doc = new Document(PageSize.A4, 20, 20, 30, 30);

            MemoryStream ms = new MemoryStream();

            PdfWriter.GetInstance(doc, ms);

            doc.Open();

            Font titleFont = FontFactory.GetFont(
                FontFactory.HELVETICA_BOLD, 20);

            Font headingFont = FontFactory.GetFont(
                FontFactory.HELVETICA_BOLD, 10);

            Paragraph title = new Paragraph(
                "LearnSphere - Enrollment Report", titleFont);

            title.Alignment = Element.ALIGN_CENTER;

            doc.Add(title);

            doc.Add(new Paragraph(" "));

            Paragraph subtitle = new Paragraph(
                "Student Course Enrollment Details");

            subtitle.Alignment = Element.ALIGN_CENTER;

            doc.Add(subtitle);

            doc.Add(new Paragraph(" "));

            PdfPTable table = new PdfPTable(6);

            table.WidthPercentage = 100;

            table.SetWidths(new float[] { 1, 2, 2, 2, 1, 2 });

            string[] headers = {
                "Enrollment ID",
                "Student Name",
                "Course Name",
                "Enroll Date",
                "Progress",
                "Certificate Status"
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
                table.AddCell(ds.Tables[0].Rows[i]["ID"].ToString());

                table.AddCell(ds.Tables[0].Rows[i]["StudentName"].ToString());

                table.AddCell(ds.Tables[0].Rows[i]["CourseName"].ToString());

                table.AddCell(Convert.ToDateTime(
                    ds.Tables[0].Rows[i]["EnrollDate"]).ToString("dd-MM-yyyy"));

                table.AddCell(ds.Tables[0].Rows[i]["Progress"].ToString() + "%");

                table.AddCell(ds.Tables[0].Rows[i]["CertificateStatus"].ToString());
            }

            doc.Add(table);

            doc.Close();

            Response.Clear();

            Response.ContentType = "application/pdf";

            Response.AddHeader(
                "content-disposition",
                "attachment;filename=EnrollmentReport.pdf");

            Response.BinaryWrite(ms.ToArray());

            Response.End();
        }

        protected void gvEnrollments_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}