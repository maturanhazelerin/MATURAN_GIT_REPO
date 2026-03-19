<%@ Page Title="Vehicle Booking Records" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="VehicleBookingRecords.aspx.cs" Inherits="WebPortal.VehicleBookingRecords" %>

<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
    Vehicle Booking Records
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>Vehicle Booking Records</h1>
        <p class="subhead">View all vehicle booking requests</p>
    </div>

    <asp:Panel ID="pnlUpdate" runat="server" Visible="false" CssClass="update-panel">
        <div class="update-header">
            <h3>UPDATE RECORD #<asp:Label ID="lblUpdateID" runat="server" Text=""></asp:Label></h3>
        </div>
        
        <div class="update-form">
            <asp:HiddenField ID="hfUpdateID" runat="server" />
            
            <div class="form-row">
                <asp:Label ID="lblRequesterName" runat="server" Text="Requester Name:" CssClass="form-label"></asp:Label>
                <asp:TextBox ID="txtRequesterName" runat="server" CssClass="form-control" placeholder="Enter requester name"></asp:TextBox>
            </div>
            
            <div class="form-row">
                <asp:Label ID="lblEventType" runat="server" Text="Event Type:" CssClass="form-label"></asp:Label>
                <asp:TextBox ID="txtEventType" runat="server" CssClass="form-control" placeholder="Enter event type"></asp:TextBox>
            </div>
            
            <div class="form-row">
                <asp:Label ID="lblEventDate" runat="server" Text="Event Date:" CssClass="form-label"></asp:Label>
                <asp:TextBox ID="txtEventDate" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
            </div>
            
            <div class="form-row">
                <asp:Label ID="lblEventTime" runat="server" Text="Event Time:" CssClass="form-label"></asp:Label>
                <asp:TextBox ID="txtEventTime" runat="server" TextMode="Time" CssClass="form-control"></asp:TextBox>
            </div>
            
            <div class="form-row">
                <asp:Label ID="lblEventLocation" runat="server" Text="Location:" CssClass="form-label"></asp:Label>
                <asp:TextBox ID="txtEventLocation" runat="server" CssClass="form-control" placeholder="Enter event location"></asp:TextBox>
            </div>
            
            <div class="form-row">
                <asp:Label ID="lblVehicleType" runat="server" Text="Vehicle Type:" CssClass="form-label"></asp:Label>
                <asp:DropDownList ID="ddlVehicleType" runat="server" CssClass="form-control">
                    <asp:ListItem Text="Ambulance" Value="Ambulance" />
                    <asp:ListItem Text="Fire Truck" Value="Fire Truck" />
                    <asp:ListItem Text="Patrol Car" Value="Patrol Car" />
                    <asp:ListItem Text="Utility Vehicle" Value="Utility Vehicle" />
                    <asp:ListItem Text="Multi-Purpose Vehicle" Value="Multi-Purpose Vehicle" />
                </asp:DropDownList>
            </div>
            
            <div class="form-row">
                <asp:Label ID="lblPurpose" runat="server" Text="Purpose:" CssClass="form-label"></asp:Label>
                <asp:TextBox ID="txtPurpose" runat="server" CssClass="form-control" placeholder="Enter purpose"></asp:TextBox>
            </div>
            
            <div class="form-row">
                <asp:Label ID="lblDuration" runat="server" Text="Duration (hrs):" CssClass="form-label"></asp:Label>
                <asp:TextBox ID="txtDuration" runat="server" CssClass="form-control" placeholder="e.g., 4"></asp:TextBox>
            </div>
            
            <div class="form-row">
                <asp:Label ID="lblParticipants" runat="server" Text="Participants:" CssClass="form-label"></asp:Label>
                <asp:TextBox ID="txtParticipants" runat="server" CssClass="form-control" placeholder="Number of people"></asp:TextBox>
            </div>
            
            <div class="form-row">
                <asp:Label ID="lblContactNumber" runat="server" Text="Phone:" CssClass="form-label"></asp:Label>
                <asp:TextBox ID="txtContactNumber" runat="server" CssClass="form-control" placeholder="Enter phone number"></asp:TextBox>
            </div>
            
            <div class="form-row">
                <asp:Label ID="lblEmail" runat="server" Text="Email:" CssClass="form-label"></asp:Label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="Enter email address"></asp:TextBox>
            </div>
            
            <div class="form-row">
                <asp:Label ID="lblStatus" runat="server" Text="Status:" CssClass="form-label"></asp:Label>
                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                    <asp:ListItem Text="Pending" Value="Pending" />
                    <asp:ListItem Text="Approved" Value="Approved" />
                    <asp:ListItem Text="Ongoing" Value="Ongoing" />
                    <asp:ListItem Text="Completed" Value="Completed" />
                    <asp:ListItem Text="Cancelled" Value="Cancelled" />
                </asp:DropDownList>
            </div>
            
            <div class="form-buttons">
                <asp:Button ID="btnUpdate" runat="server" Text="UPDATE RECORD" CssClass="update-btn" OnClick="btnUpdate_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="CANCEL" CssClass="cancel-btn" OnClick="btnCancelUpdate_Click" />
            </div>
            
            <asp:Label ID="lblUpdateMessage" runat="server" CssClass="update-message"></asp:Label>
        </div>
    </asp:Panel>

    <div class="records-container">
        <div class="table-container">
            <table class="records-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Requester</th>
                        <th>Event Type</th>
                        <th>Event Date</th>
                        <th>Time</th>
                        <th>Location</th>
                        <th>Vehicle</th>
                        <th>Duration</th>
                        <th>Participants</th>
                        <th>Phone</th>
                        <th>Email</th>
                        <th>Status</th>
                        <th>Date Booked</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody id="recordsBody" runat="server">
                    <tr><td colspan="14" class="no-records">Loading records...</td></tr>
                </tbody>
            </table>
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
            font-size: 38px;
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

        .subhead {
            color: #4a5568;
            font-size: 16px;
            font-style: italic;
            margin-top: 15px;
        }
        
        .update-panel {
            width: 70%;
            margin: 20px auto 30px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 5px 25px rgba(0,0,0,0.2);
            border: 2px solid #b22222;
            overflow: hidden;
            animation: slideDown 0.3s ease;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .update-header {
            background: linear-gradient(135deg, #ff4e4e 0%, #b22222 100%);
            color: white;
            padding: 15px 25px;
            text-align: center;
        }

        .update-header h3 {
            margin: 0;
            font-size: 20px;
            font-weight: 600;
        }

        .update-form {
            padding: 25px;
            background: #f9f9f9;
        }

        .form-row {
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            background: white;
            padding: 10px 15px;
            border-radius: 5px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.05);
        }

        .form-label {
            width: 130px;
            font-weight: 600;
            color: #333;
            font-size: 14px;
        }

        .form-control {
            flex: 1;
            padding: 10px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            font-family: 'Segoe UI';
            transition: all 0.2s ease;
        }

        .form-control:focus {
            outline: none;
            border-color: #b22222;
            box-shadow: 0 0 5px rgba(178,34,34,0.2);
        }

        select.form-control {
            background-color: white;
            cursor: pointer;
            height: 42px;
        }

        .form-buttons {
            margin-top: 25px;
            display: flex;
            gap: 15px;
            justify-content: center;
            padding: 0 15px;
        }

        .update-btn {
            background: linear-gradient(135deg, #6c757d, #5a6268);
            color: white;
            border: none;
            padding: 12px 35px;
            border-radius: 5px;
            font-weight: bold;
            font-size: 16px;
            cursor: pointer;
            transition: all 0.3s ease;
            flex: 2;
        }

        .cancel-btn {
            background: linear-gradient(135deg, #6c757d, #5a6268);
            color: white;
            border: none;
            padding: 12px 35px;
            border-radius: 5px;
            font-weight: bold;
            font-size: 16px;
            cursor: pointer;
            transition: all 0.3s ease;
            flex: 1;
        }

        .update-btn:hover, .cancel-btn:hover {
            transform: scale(1.02);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            background: linear-gradient(135deg, #5a6268, #4a5258);
        }

        .update-message {
            display: block;
            text-align: center;
            margin-top: 15px;
            font-weight: bold;
            font-size: 14px;
        }

        .records-container {
            width: 95%;
            margin: 0 auto 50px;
            background: rgba(255,255,255,0.95);
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }

        .table-container {
            overflow-x: auto;
        }

        .records-table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .records-table thead {
            background: linear-gradient(135deg, #ff4e4e 0%, #b22222 100%);
            color: white;
        }

        .records-table th {
            padding: 15px 10px;
            text-align: left;
            font-weight: 600;
            font-size: 14px;
            white-space: nowrap;
        }

        .records-table td {
            padding: 12px 10px;
            border-bottom: 1px solid #eee;
            font-size: 14px;
            white-space: nowrap;
        }

        .records-table tbody tr:hover {
            background-color: #f5f5f5;
        }

        .status-badge {
            padding: 4px 8px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: bold;
            text-align: center;
            display: inline-block;
            min-width: 80px;
        }

        .status-pending {
            background-color: #ffc107;
            color: #000;
        }

        .status-approved {
            background-color: #28a745;
            color: white;
        }

        .status-ongoing {
            background-color: #17a2b8;
            color: white;
        }

        .status-completed {
            background-color: #6c757d;
            color: white;
        }

        .status-cancelled {
            background-color: #dc3545;
            color: white;
        }

        .action-buttons {
            white-space: nowrap;
            text-align: center;
        }

        .edit-btn {
            background: #6c757d;
            color: white;
            border: none;
            padding: 5px 12px;
            border-radius: 3px;
            cursor: pointer;
            font-weight: bold;
            font-size: 12px;
            text-decoration: none;
            display: inline-block;
            transition: all 0.2s ease;
        }

        .edit-btn:hover {
            background: #5a6268;
            transform: scale(1.05);
        }

        .no-records {
            text-align: center;
            padding: 40px !important;
            color: #666;
            font-style: italic;
        }

        @media (max-width: 768px) {
            .page-header h1 {
                font-size: 30px;
            }

            .records-container {
                width: 95%;
                padding: 20px;
            }
            
            .update-panel {
                width: 95%;
            }
            
            .form-row {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .form-label {
                width: 100%;
                margin-bottom: 5px;
            }
            
            .form-buttons {
                flex-direction: column;
            }
        }
    </style>
</asp:Content>