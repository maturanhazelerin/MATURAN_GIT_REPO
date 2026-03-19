<%@ Page Title="Booking Confirmation" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="BookingConfirmation.aspx.cs" Inherits="WebPortal.BookingConfirmation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
    Booking Confirmation
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>Booking Confirmation</h1>
    </div>

    <div class="confirmation-container">
        <div class="info-card">
            <h3>Next Steps</h3>
            <ul class="info-list">
                <li>Your booking is in queue for verification</li>
                <li>Barangay staff will review your request</li>
                <li>Wait for SMS or email confirmation of approval</li>
                <li>Processing takes 1-2 business days</li>
            </ul>
        </div>

        <div class="info-card">
            <h3>Fee Information</h3>
            <div class="fee-details">
                <div class="fee-row">
                    <span>Booking Fee:</span>
                    <span class="fee-amount">To be advised</span>
                </div>
                <div class="fee-row">
                    <span>Vehicle Usage Fee:</span>
                    <span class="fee-amount">To be advised</span>
                </div>
                <div class="fee-row total">
                    <span>Total Amount:</span>
                    <span class="fee-amount">To be advised</span>
                </div>
            </div>
        </div>

        <div class="info-card">
            <h3>Important Reminders</h3>
            <ul class="info-list">
                <li>Please wait for approval confirmation before the event date</li>
                <li>The vehicle will be released only upon approval</li>
                <li>Ensure all event details are accurate</li>
            </ul>
        </div>

        <div class="reminder-card">
            <p>Thank you for your request. We will notify you once it has been reviewed.</p>
        </div>

        <!-- buttons para bumalik sa home or services -->
        <div class="action-buttons">
            <asp:Button ID="btnReturnHome" runat="server" Text="Return to Home" CssClass="btn-primary" 
                PostBackUrl="~/Default.aspx" />
            <asp:Button ID="btnViewServices" runat="server" Text="View Services" CssClass="btn-secondary" 
                PostBackUrl="~/Services.aspx" />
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

        .confirmation-container {
            max-width: 750px;
            margin: 30px auto 60px;
            padding: 20px;
        }

        .info-card {
            background: white;
            border-radius: 12px;
            padding: 30px;
            margin-bottom: 30px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 12px rgba(0,0,0,0.03);
        }

        .info-card h3 {
            color: #0a1f44;
            font-size: 24px;
            font-weight: 500;
            margin: 0 0 18px 0;
            padding-bottom: 12px;
            border-bottom: 2px solid #b22222;
            display: inline-block;
        }

        .info-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .info-list li {
            padding: 10px 0 10px 28px;
            position: relative;
            color: #2d3748;
            font-size: 17px;
            line-height: 1.5;
            border-bottom: 1px dashed #e2e8f0;
        }

        .info-list li:last-child {
            border-bottom: none;
        }

        .info-list li:before {
            content: "●";
            color: #b22222;
            font-size: 14px;
            position: absolute;
            left: 5px;
            top: 12px;
        }

        .fee-details {
            background: #f8fafc;
            border-radius: 8px;
            padding: 18px;
        }

        .fee-row {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px dashed #e2e8f0;
            color: #2d3748;
            font-size: 17px;
        }

        .fee-row:last-child {
            border-bottom: none;
        }

        .fee-row.total {
            font-weight: 600;
            color: #b22222;
            border-top: 2px solid #b22222;
            margin-top: 10px;
            padding-top: 18px;
            font-size: 18px;
        }

        .fee-amount {
            font-weight: 500;
            color: #0a1f44;
            font-size: 17px;
        }

        .fee-row.total .fee-amount {
            font-size: 18px;
            color: #b22222;
        }

        .reminder-card {
            background: #fff3cd;
            border: 1px solid #ffeeba;
            border-radius: 12px;
            padding: 25px;
            margin: 35px 0;
            text-align: center;
        }

        .reminder-card p {
            color: #856404;
            margin: 0;
            font-size: 18px;
            font-weight: 500;
        }

        .action-buttons {
            display: flex;
            gap: 20px;
            margin-top: 35px;
        }

        .btn-primary {
            background: #b22222;
            color: white;
            border: none;
            padding: 16px 30px;
            border-radius: 8px;
            font-size: 18px;
            font-weight: 500;
            cursor: pointer;
            flex: 1;
            transition: background 0.2s;
        }

        .btn-secondary {
            background: #6c757d;
            color: white;
            border: none;
            padding: 16px 30px;
            border-radius: 8px;
            font-size: 18px;
            font-weight: 500;
            cursor: pointer;
            flex: 1;
            transition: background 0.2s;
        }

        .btn-primary:hover {
            background: #8b1a1a;
        }

        .btn-secondary:hover {
            background: #5a6268;
        }

        .confirm-container, .info-box, .reminder {
            display: none;
        }

        @media (max-width: 768px) {
            .page-header h1 {
                font-size: 36px;
            }

            .confirmation-container {
                padding: 15px;
            }
            
            .info-card {
                padding: 25px 20px;
            }
            
            .info-card h3 {
                font-size: 22px;
            }
            
            .info-list li {
                font-size: 16px;
                padding: 8px 0 8px 25px;
            }
            
            .info-list li:before {
                font-size: 12px;
                top: 10px;
            }
            
            .fee-row {
                font-size: 16px;
            }
            
            .fee-row.total {
                font-size: 17px;
            }
            
            .reminder-card p {
                font-size: 16px;
            }

            .action-buttons {
                flex-direction: column;
                gap: 15px;
            }
            
            .btn-primary, .btn-secondary {
                font-size: 16px;
                padding: 14px 25px;
            }
        }
    </style>
</asp:Content>