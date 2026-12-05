
<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="EnrollmentReport.aspx.cs" Inherits="OnlineCourse.EnrollmentReport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style>

    .report-container {
        padding: 50px 25px;
        min-height: 90vh;
        display: flex;
        align-items: center;
        justify-content: center;
        background: linear-gradient(125deg, #080d25, #171d38, #24134a, #10152b);
        background-size: 300% 300%;
        animation: backgroundMove 12s ease infinite;
        perspective: 1200px;
        overflow: hidden;
    }

    @keyframes backgroundMove {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    .report-card {
        position: relative;
        width: 100%;
        margin: 30px auto;
        padding: 40px;
        background: linear-gradient(145deg, #171d38, #10152b);
        border: 1px solid rgba(139, 92, 246, 0.3);
        border-radius: 22px;
        box-shadow: 0 15px 45px rgba(0,0,0,0.35);
        animation: cardEnter 1s ease both, floating 5s ease-in-out 1s infinite;
        transform-style: preserve-3d;
        transition: 0.4s ease;
    }

    .report-card:hover {
        box-shadow: 0 25px 55px rgba(0,0,0,0.45),
                    0 0 30px rgba(139,92,246,0.2);
    }

    @keyframes cardEnter {
        from {
            opacity: 0;
            transform: translateY(40px) rotateX(10deg);
        }
        to {
            opacity: 1;
            transform: translateY(0) rotateX(0);
        }
    }

    @keyframes floating {
        0%, 100% { transform: translateY(0); }
        50% { transform: translateY(-7px); }
    }

    .report-title {
        color: #ffffff;
        font-size: 30px;
        font-weight: 700;
        margin-bottom: 12px;
        text-shadow: 0 0 15px rgba(139,92,246,0.3);
    }

    .report-subtitle {
        color: #a5b4cc;
        font-size: 15px;
        line-height: 1.8;
        margin-bottom: 30px;
    }

    .btn-report {
        padding: 14px 32px;
        border: none;
        border-radius: 12px;
        background: linear-gradient(135deg, #7c3aed, #2563eb);
        color: white;
        font-size: 15px;
        font-weight: 600;
        cursor: pointer;
        transition: 0.3s ease;
        box-shadow: 0 7px 0 #312e81,
                    0 12px 25px rgba(124,58,237,0.3);
        margin-bottom: 20px;
    }

    .btn-report:hover {
        background: linear-gradient(135deg, #06b6d4, #7c3aed);
        box-shadow: 0 8px 25px rgba(6,182,212,0.35);
        transform: translateY(-4px);
        color: white;
    }

    .btn-report:active {
        transform: translateY(3px);
        box-shadow: 0 3px 0 #312e81;
    }

    .report-table {
        width: 100%;
        margin-top: 20px;
        border-collapse: separate;
        border-spacing: 0 8px;
        background: transparent;
    }

    .report-table th {
        background: linear-gradient(135deg, #7c3aed, #2563eb);
        color: white;
        padding: 17px 12px;
        text-align: center;
        font-size: 13px;
        font-weight: 700;
        border: none;
        white-space: nowrap;
    }

    .report-table th:first-child {
        border-radius: 10px 0 0 10px;
    }

    .report-table th:last-child {
        border-radius: 0 10px 10px 0;
    }

    .report-table td {
        padding: 16px 12px;
        text-align: center;
        color: #cbd5e1;
        font-size: 13px;
        font-weight: 500;
        background: rgba(255,255,255,0.05);
        border-top: 1px solid rgba(139,92,246,0.12);
        border-bottom: 1px solid rgba(139,92,246,0.12);
        transition: 0.3s ease;
    }

    .report-table tr td:first-child {
        border-radius: 10px 0 0 10px;
    }

    .report-table tr td:last-child {
        border-radius: 0 10px 10px 0;
    }

    .report-table tr {
        transition: 0.3s ease;
    }

    .report-table tr:hover {
        transform: translateY(-3px);
    }

    .report-table tr:hover td {
        background: rgba(124,58,237,0.18);
        color: #ffffff;
        box-shadow: 0 5px 18px rgba(124,58,237,0.15);
    }

    @media(max-width:768px) {

        .report-container {
            padding: 25px 12px;
        }

        .report-card {
            padding: 25px 15px;
            overflow-x: auto;
        }

        .report-title {
            font-size: 24px;
        }

        .report-table th,
        .report-table td {
            padding: 10px;
            font-size: 11px;
        }
    }

    @media(prefers-reduced-motion: reduce) {
        .report-container,
        .report-card {
            animation: none;
        }

        .report-card,
        .report-table tr,
        .btn-report {
            transition: none;
        }
    }

</style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="report-container">

        <div class="report-card">

            <h2 class="report-title">
                <i class="fa fa-file-text"></i>
                Enrollment Report
            </h2>

            <p class="report-subtitle">
                LearnSphere - Student Course Enrollment Details
            </p>

            <asp:Button ID="btnDownload" runat="server"
                Text="Download PDF"
                CssClass="btn-report"
                OnClick="btnDownload_Click" />

            <asp:GridView ID="gvEnrollments" runat="server"
                CssClass="report-table"
                AutoGenerateColumns="False"
                EmptyDataText="No Enrollment Records Found"
                OnSelectedIndexChanged="gvEnrollments_SelectedIndexChanged">

                <Columns>

                    <asp:TemplateField HeaderText="Enrollment ID">
                        <ItemTemplate>
                            <%# Eval("ID") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Student Name">
                        <ItemTemplate>
                            <%# Eval("StudentName") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Course Name">
                        <ItemTemplate>
                            <%# Eval("CourseName") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Enrollment Date">
                        <ItemTemplate>
                            <%# Eval("EnrollDate", "{0:dd-MM-yyyy}") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Certificate Status">
                        <ItemTemplate>
                            <%# Eval("CertificateStatus") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Progress">
                        <ItemTemplate>
                            <%# Eval("Progress") %>%
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>

            </asp:GridView>

        </div>

    </div>

</asp:Content>
