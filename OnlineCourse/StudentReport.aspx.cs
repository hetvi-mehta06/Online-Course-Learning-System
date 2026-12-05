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
    public partial class StudentReport : System.Web.UI.Page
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
                "select Id, [Full Name], [Email Address], [Mobile Number], Gender " +
                "from Registration_tbl", con);

            da = new SqlDataAdapter(cmd);

            ds = new DataSet();
            da.Fill(ds);

            gvStudents.DataSource = ds;
            gvStudents.DataBind();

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
                "select Id, [Full Name], [Email Address], [Mobile Number], Gender " +
                "from Registration_tbl", con);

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
                FontFactory.HELVETICA_BOLD, 11);

            Paragraph title = new Paragraph(
                "LearnSphere - Student Report", titleFont);

            title.Alignment = Element.ALIGN_CENTER;

            doc.Add(title);

            doc.Add(new Paragraph(" "));

            Paragraph subtitle = new Paragraph(
                "Student Registration Details");

            subtitle.Alignment = Element.ALIGN_CENTER;

            doc.Add(subtitle);

            doc.Add(new Paragraph(" "));

            PdfPTable table = new PdfPTable(5);

            table.WidthPercentage = 100;

            table.SetWidths(new float[] { 1, 2, 3, 2, 1 });

            string[] headers = {
                "Student ID",
                "Full Name",
                "Email Address",
                "Mobile Number",
                "Gender"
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
                table.AddCell(ds.Tables[0].Rows[i]["Id"].ToString());

                table.AddCell(ds.Tables[0].Rows[i]["Full Name"].ToString());

                table.AddCell(ds.Tables[0].Rows[i]["Email Address"].ToString());

                table.AddCell(ds.Tables[0].Rows[i]["Mobile Number"].ToString());

                table.AddCell(ds.Tables[0].Rows[i]["Gender"].ToString());
            }

            doc.Add(table);

            doc.Close();

            Response.Clear();

            Response.ContentType = "application/pdf";

            Response.AddHeader(
                "content-disposition",
                "attachment;filename=StudentReport.pdf");

            Response.BinaryWrite(ms.ToArray());

            Response.End();
        }
    }
}