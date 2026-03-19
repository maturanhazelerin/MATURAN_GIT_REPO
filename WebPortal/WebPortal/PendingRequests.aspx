<%@ Page Title="Pending Requests" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="PendingRequests.aspx.cs" Inherits="WebPortal.PendingRequests" %>

<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
    Pending Requests
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>Pending Requests</h1>
    </div>

    <div class="requests-container">
        <div class="request-cards">
            <div class="request-card">
                <h3>Barangay Clearance</h3>
                <p>View all barangay clearance requests submitted by residents</p>
                <asp:Button ID="btnViewBarangay" runat="server" Text="View Records" 
                    CssClass="view-btn" PostBackUrl="~/BarangayClearanceRecords.aspx" />
            </div>

            <div class="request-card">
                <h3>Certificate of Residency</h3>
                <p>View all residency certificate requests submitted by residents</p>
                <asp:Button ID="btnViewResidency" runat="server" Text="View Records" 
                    CssClass="view-btn" PostBackUrl="~/ResidencyRecords.aspx" />
            </div>

            <div class="request-card">
                <h3>Vehicle Booking</h3>
                <p>View all vehicle booking requests for events and community activities</p>
                <asp:Button ID="btnViewVehicle" runat="server" Text="View Records" 
                    CssClass="view-btn" PostBackUrl="~/VehicleBookingRecords.aspx" />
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

        .requests-container {
            width: 85%;
            max-width: 1300px;
            margin: 30px auto 80px;
        }

        .request-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 35px;
            justify-content: center;
        }

        .request-card {
            background: white;
            border-radius: 12px;
            padding: 35px 30px;
            text-align: center;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 12px rgba(0,0,0,0.03);
            display: flex;
            flex-direction: column;
            height: 100%;
        }

        .request-card h3 {
            color: #0a1f44;
            font-size: 28px;
            font-weight: 500;
            margin: 0 0 18px 0;
            padding-bottom: 14px;
            border-bottom: 2px solid #b22222;
            display: inline-block;
        }

        .request-card p {
            color: #4a5568;
            font-size: 18px;
            line-height: 1.6;
            margin-bottom: 30px;
            flex-grow: 1;
        }

        .view-btn {
            background: #b22222;
            color: white;
            border: none;
            padding: 14px 30px;
            border-radius: 8px;
            font-weight: 500;
            font-size: 18px;
            cursor: pointer;
            width: 100%;
            max-width: 200px;
            margin: 0 auto;
            letter-spacing: 0.5px;
            transition: background 0.2s;
        }

        .view-btn:hover {
            background: #8b1a1a;
        }

        @media (max-width: 768px) {
            .page-header h1 {
                font-size: 36px;
            }

            .requests-container {
                width: 95%;
            }
            
            .request-cards {
                grid-template-columns: 1fr;
                gap: 25px;
            }

            .request-card {
                padding: 30px 25px;
            }

            .request-card h3 {
                font-size: 24px;
            }
            
            .request-card p {
                font-size: 16px;
            }
            
            .view-btn {
                font-size: 16px;
                padding: 12px 25px;
                max-width: 180px;
            }
        }
    </style>
</asp:Content>