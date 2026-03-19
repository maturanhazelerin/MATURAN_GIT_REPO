<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WebPortal.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
    Home
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>Announcements</h1>
        <p class="subhead">Latest Updates from Barangay Pulo</p>
    </div>

    <div class="announcements-section">
        <!-- dito ilalagay yung mga announcements galing sa database -->
        <div class="announcement-grid" id="announcementContent" runat="server">
        </div>
    </div>

    <style>
        .page-header {
            margin: 100px auto 20px;
            text-align: center;
            position: relative;
        }

        .page-header h1 {
            color: #0a1f44;
            font-size: 48px;
            font-weight: 600;
            letter-spacing: 1px;
            margin-bottom: 8px;
            position: relative;
            display: inline-block;
        }

        .page-header h1:after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 0; 
            transform: none; 
            width: 100%; 
            height: 3px;
            background: #b22222;
        }

        .subhead {
            color: #4a5568;
            font-size: 20px;
            font-style: italic;
            margin-top: 15px;
        }

        .announcements-section {
            width: 80%;
            margin: 40px auto 60px;
        }

        .announcement-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 25px;
            padding: 10px 0;
        }

        .announcement-card {
            background: white;
            border-radius: 12px;
            padding: 30px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 12px rgba(0,0,0,0.03);
            transition: none;
        }

        .announcement-card h3 {
            color: #0a1f44;
            font-size: 28px;
            font-weight: 500;
            margin: 0 0 15px 0;
            padding-bottom: 12px;
            border-bottom: 2px solid #b22222;
        }

        .announcement-card p {
            color: #2d3748;
            font-size: 18px;
            line-height: 1.6;
            margin: 0 0 15px 0;
        }

        .announcement-date {
            color: #b22222;
            font-size: 16px;
            font-weight: 500;
            margin-top: 10px;
            padding-top: 10px;
            border-top: 1px dashed #e2e8f0;
            text-align: right;
        }

        @media (max-width: 768px) {
            .page-header h1 {
                font-size: 36px;
            }
            
            .subhead {
                font-size: 18px;
            }

            .announcements-section {
                width: 90%;
            }

            .announcement-grid {
                grid-template-columns: 1fr;
            }

            .announcement-card {
                padding: 25px;
            }
            
            .announcement-card h3 {
                font-size: 24px;
            }
            
            .announcement-card p {
                font-size: 16px;
            }
            
            .announcement-date {
                font-size: 15px;
            }
        }
    </style>
</asp:Content>