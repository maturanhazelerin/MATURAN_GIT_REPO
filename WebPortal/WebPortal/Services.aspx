<%@ Page Title="Services" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Services.aspx.cs" Inherits="WebPortal.Services" %>

<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
    Services
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>Documents & Services</h1>
    </div>

    <div class="description-card">
        <p>Please select the service you wish to request below.</p>
    </div>

    <div class="services-grid">
        <div class="service-card">
            <h2>Barangay Clearance</h2>
            <div class="certificate-badge">BARANGAY CLEARANCE</div>
            <p class="service-description">Official document certifying that an individual is a bonafide resident of Barangay Pulo with no derogatory records.</p>
            <div class="service-details">
                <p><span>Requirements:</span> Valid ID, Proof of Residency</p>
                <p><span>Fee:</span> To be advised</p>
            </div>
            <asp:Button ID="btnRequestClearance" runat="server" Text="Request Document" CssClass="request-button" PostBackUrl="~/BarangayClearance.aspx" />
        </div>

        <div class="service-card">
            <h2>Certificate of Residency</h2>
            <div class="certificate-badge">CERTIFICATE OF RESIDENCY</div>
            <p class="service-description">To whom it may concern, This is to certify that the following person has been duly registered as a resident of Barangay Pulo, Cabuyao, Laguna.</p>
            <div class="service-details">
                <p><span>Requirements:</span> Barangay Clearance, Valid ID</p>
                <p><span>Fee:</span> To be advised</p>
            </div>
            <asp:Button ID="btnRequestResidency" runat="server" Text="Request Document" CssClass="request-button" PostBackUrl="~/Residency.aspx" />
        </div>

        <div class="service-card">
            <h2>Vehicle Booking</h2>
            <div class="certificate-badge">BARANGAY VEHICLE ASSISTANCE</div>
            <p class="service-description">Request barangay vehicles for events, medical emergencies, or community activities. Available vehicles include ambulance, fire truck, patrol car, and utility vehicles.</p>
            <div class="service-details">
                <p><span>Requirements:</span> Valid ID, Event Details, Purpose</p>
                <p><span>Fee:</span> To be advised</p>
            </div>
            <asp:Button ID="btnRequestVehicle" runat="server" Text="Book Vehicle" CssClass="request-button" PostBackUrl="~/VehicleBooking.aspx" />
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
            right: 0;
            width: 100%;
            height: 3px;
            background: #b22222;
        }

        .description-card {
            background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
            border-radius: 12px;
            width: 70%;
            margin: 30px auto 40px;
            padding: 25px 35px;
            border: 1px solid #e2e8f0;
            text-align: center;
        }

        .description-card p {
            color: #2d3748;
            font-size: 18px;
            margin: 0;
        }

        .services-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(380px, 1fr));
            gap: 35px;
            width: 85%;
            max-width: 1300px;
            margin: 0 auto 60px;
            padding: 10px 0;
        }

        .service-card {
            background: white;
            border-radius: 12px;
            padding: 35px 30px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 12px rgba(0,0,0,0.03);
            display: flex;
            flex-direction: column;
            height: 100%;
        }

        .service-card h2 {
            color: #0a1f44;
            font-size: 28px;
            font-weight: 500;
            margin: 0 0 10px 0;
            padding-bottom: 12px;
            border-bottom: 2px solid #b22222;
        }

        .certificate-badge {
            color: #b22222;
            font-size: 15px;
            font-weight: 500;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            margin-bottom: 18px;
        }

        .service-description {
            color: #2d3748;
            font-size: 17px;
            line-height: 1.7;
            margin: 0 0 25px 0;
            flex-grow: 1;
        }

        .service-details {
            background: #f8fafc;
            border-radius: 8px;
            padding: 18px;
            margin-bottom: 25px;
            border: 1px solid #e2e8f0;
        }

        .service-details p {
            margin: 10px 0;
            color: #2d3748;
            font-size: 16px;
            display: flex;
            justify-content: space-between;
        }

        .service-details p:first-child {
            margin-top: 0;
        }

        .service-details p:last-child {
            margin-bottom: 0;
        }

        .service-details span {
            font-weight: 500;
            color: #0a1f44;
            font-size: 16px;
        }

        .request-button {
            background: #b22222;
            color: white;
            border: none;
            padding: 14px 20px;
            border-radius: 6px;
            font-size: 17px;
            font-weight: 500;
            cursor: pointer;
            width: 100%;
            transition: background 0.2s;
            margin-top: auto;
        }

        .request-button:hover {
            background: #8b1a1a;
        }

        @media (max-width: 768px) {
            .page-header h1 {
                font-size: 36px;
            }

            .description-card {
                width: 90%;
                padding: 20px 25px;
            }
            
            .description-card p {
                font-size: 16px;
            }

            .services-grid {
                width: 95%;
                grid-template-columns: 1fr;
                gap: 25px;
            }

            .service-card {
                padding: 25px 20px;
            }

            .service-card h2 {
                font-size: 24px;
            }
            
            .certificate-badge {
                font-size: 14px;
            }
            
            .service-description {
                font-size: 16px;
            }

            .service-details p {
                flex-direction: column;
                gap: 5px;
                text-align: left;
                font-size: 15px;
            }
            
            .service-details span {
                font-size: 15px;
            }
            
            .request-button {
                font-size: 16px;
                padding: 12px 20px;
            }
        }
    </style>
</asp:Content>