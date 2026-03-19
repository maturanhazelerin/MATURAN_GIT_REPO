<%@ Page Title="My Profile" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="StaffProfile.aspx.cs" Inherits="WebPortal.StaffProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
    My Profile
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>My Profile</h1>
    </div>

    <div class="profile-container">
        <div class="profile-cards">
            <div class="profile-card">
                <h3>Employee Information</h3>
                <div class="info-list">
                    <div class="info-item">
                        <span class="info-label">Employee ID:</span>
                        <span class="info-value"><asp:Label ID="lblEmployeeID" runat="server" Text=""></asp:Label></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Full Name:</span>
                        <span class="info-value"><asp:Label ID="lblFullName" runat="server" Text=""></asp:Label></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Position:</span>
                        <span class="info-value"><asp:Label ID="lblPosition" runat="server" Text=""></asp:Label></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Phone Number:</span>
                        <span class="info-value"><asp:Label ID="lblPhoneNumber" runat="server" Text=""></asp:Label></span>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <style>
        .page-header {
            margin: 100px auto 30px;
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
            right: 0;
            width: 100%;
            height: 3px;
            background: #b22222;
        }

        .profile-container {
            width: 85%;
            max-width: 650px;
            margin: 30px auto 80px;
        }

        .profile-cards {
            display: grid;
            grid-template-columns: 1fr;
            gap: 35px;
            justify-content: center;
        }

        .profile-card {
            background: white;
            border-radius: 12px;
            padding: 35px 30px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 12px rgba(0,0,0,0.03);
        }

        .profile-card h3 {
            color: #0a1f44;
            font-size: 28px;
            font-weight: 500;
            margin: 0 0 20px 0;
            padding-bottom: 14px;
            border-bottom: 2px solid #b22222;
            display: inline-block;
            width: 100%;
            text-align: center;
        }

        .info-list {
            display: flex;
            flex-direction: column;
            gap: 18px;
            text-align: left;
            width: 100%;
        }

        .info-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            border-bottom: 1px dashed #e2e8f0;
        }

        .info-item:last-child {
            border-bottom: none;
        }

        .info-label {
            font-weight: 600;
            color: #2d3748;
            font-size: 18px;
        }

        .info-value {
            color: #4a5568;
            font-size: 18px;
        }

        @media (max-width: 768px) {
            .page-header h1 {
                font-size: 36px;
            }

            .profile-container {
                width: 95%;
            }
            
            .profile-cards {
                gap: 25px;
            }

            .profile-card {
                padding: 30px 25px;
            }

            .profile-card h3 {
                font-size: 24px;
            }

            .info-item {
                flex-direction: column;
                align-items: flex-start;
                gap: 6px;
            }
            
            .info-label, .info-value {
                font-size: 16px;
            }
        }
    </style>
</asp:Content>