
<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="CourseReport.aspx.cs" Inherits="OnlineCourse.CourseReport" %>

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
        max-width: 850px;
        margin: 30px auto;
        padding: 45px;
        background: linear-gradient(145deg, rgba(30,41,80,0.95), rgba(16,21,43,0.95));
        border: 1px solid rgba(139,92,246,0.4);
        border-radius: 25px;
        box-shadow: 0 20px 55px rgba(0,0,0,0.5),
                    0 0 30px rgba(124,58,237,0.15);
        text-align: center;
        transform-style: preserve-3d;
        animation: cardEnter 1s ease both, floating 5s ease-in-out 1s infinite;
        transition: box-shadow 0.4s ease;
    }

    .report-card:hover {
        box-shadow: 0 25px 65px rgba(0,0,0,0.5),
                    0 0 45px rgba(124,58,237,0.35),
                    0 0 25px rgba(6,182,212,0.15);
    }

    @keyframes cardEnter {
        from {
            opacity: 0;
            transform: translateY(50px) rotateX(12deg) scale(0.95);
        }
        to {
            opacity: 1;
            transform: translateY(0) rotateX(0) scale(1);
        }
    }

    @keyframes floating {
        0%, 100% { transform: translateY(0); }
        50% { transform: translateY(-8px); }
    }

    .report-icon {
        width: 90px;
        height: 90px;
        margin: 0 auto 25px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 22px;
        background: linear-gradient(135deg, #7c3aed, #06b6d4);
        color: white;
        font-size: 38px;
        box-shadow: 0 12px 30px rgba(124,58,237,0.4),
                    0 0 25px rgba(6,182,212,0.2);
        animation: iconFloat 3s ease-in-out infinite;
        transform: translateZ(35px);
    }

    @keyframes iconFloat {
        0%, 100% {
            transform: translateY(0) rotateY(0deg);
        }
        50% {
            transform: translateY(-8px) rotateY(10deg);
        }
    }

    .report-title {
        color: #ffffff;
        font-size: 32px;
        font-weight: 800;
        margin-bottom: 12px;
        text-shadow: 0 0 18px rgba(139,92,246,0.45);
        animation: titleGlow 3s ease-in-out infinite alternate;
    }

    @keyframes titleGlow {
        from { text-shadow: 0 0 10px rgba(139,92,246,0.2); }
        to { text-shadow: 0 0 22px rgba(6,182,212,0.55); }
    }

    .report-description {
        color: #a5b4cc;
        font-size: 15px;
        line-height: 1.8;
        margin-bottom: 30px;
    }

    .report-info {
        display: flex;
        justify-content: center;
        flex-wrap: wrap;
        gap: 15px;
        margin-bottom: 32px;
    }

    .info-box {
        min-width: 155px;
        padding: 18px 25px;
        background: rgba(255,255,255,0.05);
        border: 1px solid rgba(139,92,246,0.2);
        border-radius: 15px;
        color: #cbd5e1;
        font-size: 14px;
        transition: all 0.35s ease;
        box-shadow: 0 5px 15px rgba(0,0,0,0.15);
    }

    .info-box:hover {
        transform: translateY(-8px) scale(1.04);
        background: rgba(124,58,237,0.15);
        border-color: #8b5cf6;
        box-shadow: 0 10px 25px rgba(124,58,237,0.2);
    }

    .info-box span {
        display: block;
        color: #06b6d4;
        font-weight: 700;
        margin-bottom: 7px;
        font-size: 13px;
    }

    .download-btn {
        padding: 15px 35px;
        border: none;
        border-radius: 13px;
        background: linear-gradient(135deg, #7c3aed, #2563eb, #06b6d4);
        background-size: 200% 200%;
        color: white;
        font-size: 15px;
        font-weight: 700;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 7px 0 #312e81,
                    0 12px 28px rgba(124,58,237,0.3);
        animation: buttonGradient 3s ease infinite;
    }

    @keyframes buttonGradient {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    .download-btn:hover {
        transform: translateY(-5px);
        box-shadow: 0 11px 0 #312e81,
                    0 20px 35px rgba(6,182,212,0.3);
        background: linear-gradient(135deg, #06b6d4, #7c3aed);
        color: white;
    }

    .download-btn:active {
        transform: translateY(3px);
        box-shadow: 0 3px 0 #312e81;
    }

    .report-note {
        color: #8493ae;
        font-size: 13px;
        margin-top: 25px;
    }

    @media(max-width:600px) {

        .report-container {
            padding: 25px 12px;
        }

        .report-card {
            padding: 30px 18px;
        }

        .report-title {
            font-size: 25px;
        }

        .report-info {
            gap: 10px;
        }

        .info-box {
            width: 100%;
        }

        .download-btn {
            width: 100%;
            padding: 14px;
        }
    }

    @media(prefers-reduced-motion: reduce) {
        .report-container,
        .report-card,
        .report-icon,
        .report-title,
        .download-btn {
            animation: none;
            transition: none;
        }
    }

</style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="report-container">

        <div class="report-card">

            <div class="report-icon">
                <i class="fa fa-file-pdf-o"></i>
            </div>

            <h2 class="report-title">
                Course Report
            </h2>

            <p class="report-description">
                Generate and download the complete Course Report
                of LearnSphere Online Course Learning System.
            </p>

            <div class="report-info">

                <div class="info-box">
                    <span>Report Type</span>
                    Course Details
                </div>

                <div class="info-box">
                    <span>File Format</span>
                    PDF Document
                </div>

                <div class="info-box">
                    <span>Panel</span>
                    Admin Panel
                </div>

            </div>

            <asp:Button
                ID="Button1"
                runat="server"
                Text="Download Course PDF"
                CssClass="download-btn"
                OnClick="Button1_Click" />

            <p class="report-note">
                <i class="fa fa-info-circle"></i>
                Click the button above to download your Course Report.
            </p>

        </div>

    </div>

</asp:Content>
