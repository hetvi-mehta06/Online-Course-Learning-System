
<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="ExamResultReport.aspx.cs" Inherits="OnlineCourse.ExamResultReport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style>

    * {
        box-sizing: border-box;
    }

    .report-container {
        min-height: 85vh;
        padding: 45px 30px;
        background: linear-gradient(135deg, #080d25, #171d38, #24134a, #10152b);
        background-size: 300% 300%;
        animation: gradientMove 12s ease infinite;
        border-radius: 18px;
    }

    @keyframes gradientMove {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    .report-card {
        max-width: 1250px;
        margin: auto;
        padding: 35px;
        background: linear-gradient(145deg, #171d38, #10152b);
        border: 1px solid rgba(139, 92, 246, 0.35);
        border-radius: 22px;
        box-shadow: 0 20px 50px rgba(0,0,0,0.45),
                    0 0 25px rgba(139,92,246,0.12);
        animation: cardEnter 0.9s ease, floating 5s ease-in-out infinite;
    }

    @keyframes cardEnter {
        from {
            opacity: 0;
            transform: translateY(35px) scale(0.97);
        }
        to {
            opacity: 1;
            transform: translateY(0) scale(1);
        }
    }

    @keyframes floating {
        0%, 100% { transform: translateY(0); }
        50% { transform: translateY(-5px); }
    }

    .report-title {
        color: #ffffff;
        font-size: 30px;
        font-weight: 800;
        margin-bottom: 10px;
        letter-spacing: 1px;
        text-shadow: 0 0 15px rgba(139,92,246,0.6);
    }

    .report-subtitle {
        color: #a5b4fc;
        font-size: 15px;
        margin-bottom: 30px;
    }

    .btn-report {
        background: linear-gradient(135deg, #7c3aed, #2563eb);
        color: white;
        padding: 13px 28px;
        border: none;
        border-radius: 10px;
        font-size: 15px;
        font-weight: bold;
        cursor: pointer;
        margin-bottom: 20px;
        box-shadow: 0 7px 0 #1e1b4b,
                    0 12px 25px rgba(124,58,237,0.35);
        transition: all 0.3s ease;
    }

    .btn-report:hover {
        transform: translateY(-4px);
        background: linear-gradient(135deg, #06b6d4, #7c3aed);
        box-shadow: 0 10px 25px rgba(6,182,212,0.4);
        color: white;
    }

    .report-table {
        width: 100%;
        margin-top: 20px;
        border-collapse: separate;
        border-spacing: 0;
        border-radius: 12px;
        background: rgba(255,255,255,0.03);
    }

    .report-table th {
        background: linear-gradient(135deg, #6d28d9, #2563eb);
        color: white;
        padding: 16px 12px;
        text-align: center;
        font-size: 14px;
        border: none;
        white-space: nowrap;
    }

    .report-table td {
        padding: 14px 12px;
        text-align: center;
        color: #e2e8f0;
        border-bottom: 1px solid rgba(148,163,184,0.15);
        border-right: 1px solid rgba(148,163,184,0.08);
        font-size: 14px;
        white-space: nowrap;
    }

    .report-table tr:nth-child(even) td {
        background: rgba(99,102,241,0.08);
    }

    .report-table tr:hover td {
        background: rgba(139,92,246,0.20);
        transition: 0.3s ease;
    }

    .report-table tr:last-child td {
        border-bottom: none;
    }

    @media screen and (max-width: 768px) {

        .report-container {
            padding: 20px 10px;
        }

        .report-card {
            padding: 20px 12px;
            overflow-x: auto;
        }

        .report-title {
            font-size: 24px;
        }

        .report-table {
            min-width: 950px;
        }
    }

    @media (prefers-reduced-motion: reduce) {
        .report-container,
        .report-card {
            animation: none;
        }
    }

</style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="report-container">

        <div class="report-card">

            <h2 class="report-title">Exam Result Report</h2>

            <p class="report-subtitle">
                LearnSphere - Student Examination Result Details
            </p>

            <asp:Button ID="btnDownload" runat="server"
                Text="Download PDF"
                CssClass="btn-report"
                OnClick="btnDownload_Click" />

            <asp:GridView ID="gvExamResults" runat="server"
                CssClass="report-table"
                AutoGenerateColumns="False"
                EmptyDataText="No Exam Result Records Found">

                <Columns>

                    <asp:TemplateField HeaderText="Result ID">
                        <ItemTemplate>
                            <%# Eval("ResultID") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Student ID">
                        <ItemTemplate>
                            <%# Eval("StudentID") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Course ID">
                        <ItemTemplate>
                            <%# Eval("CourseID") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Total Questions">
                        <ItemTemplate>
                            <%# Eval("TotalQuestions") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Correct Answers">
                        <ItemTemplate>
                            <%# Eval("CorrectAnswers") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Total Marks">
                        <ItemTemplate>
                            <%# Eval("TotalMarks") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Obtained Marks">
                        <ItemTemplate>
                            <%# Eval("ObtainedMarks") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Exam Date">
                        <ItemTemplate>
                            <%# Eval("ExamDate") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>

            </asp:GridView>

        </div>

    </div>

</asp:Content>
