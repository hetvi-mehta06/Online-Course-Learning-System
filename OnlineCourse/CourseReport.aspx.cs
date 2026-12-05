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
    public partial class CourseReport : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;

        string s = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;


        protected void Page_Load(object sender, EventArgs e)
        {

        }

        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            getcon();

            string q = @"select Course_tbl.ID,
                         Course_tbl.CourseName,
                         Category_tbl.CategoryName,
                         Course_tbl.Price,
                         Course_tbl.Status
                         from Course_tbl
                         inner join Category_tbl
                         on Course_tbl.CategoryID = Category_tbl.ID";

            da = new SqlDataAdapter(q, con);

            DataTable dt = new DataTable();

            da.Fill(dt);

            con.Close();


            // Create PDF document

            Document pdfDoc = new Document(PageSize.A4, 10f, 10f, 10f, 10f);

            MemoryStream ms = new MemoryStream();

            PdfWriter.GetInstance(pdfDoc, ms);

            pdfDoc.Open();


            // Add title

            pdfDoc.Add(new Paragraph("LearnSphere - Course Report"));

            pdfDoc.Add(new Paragraph(" "));


            // Create PDF table

            PdfPTable pdfTable = new PdfPTable(dt.Columns.Count);

            pdfTable.WidthPercentage = 100;


            // Add headers

            foreach (DataColumn column in dt.Columns)
            {
                pdfTable.AddCell(new Phrase(column.ColumnName));
            }


            // Add data rows

            foreach (DataRow row in dt.Rows)
            {
                foreach (object cell in row.ItemArray)
                {
                    pdfTable.AddCell(new Phrase(cell.ToString()));
                }
            }


            pdfDoc.Add(pdfTable);

            pdfDoc.Close();


            // Send PDF to browser

            Response.ContentType = "application/pdf";

            Response.AddHeader("content-disposition", "attachment;" +
                "filename=CourseReport.pdf");

            Response.Cache.SetCacheability(HttpCacheability.NoCache);

            Response.BinaryWrite(ms.ToArray());

            Response.End();

        }
    }
}