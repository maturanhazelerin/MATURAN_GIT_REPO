<%@ Page Title="Vehicle Booking" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="VehicleBooking.aspx.cs" Inherits="WebPortal.VehicleBooking" %>

<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
    Vehicle Booking
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>Vehicle Booking</h1>
        <p class="subhead">Fill up the information below to request a vehicle</p>
    </div>

    <div class="form-container">
        <div class="form-card">
            <div class="form-group">
                <div class="label-container">
                    <asp:Label ID="lblRequesterName" runat="server" Text="Requester Name/Organization:" AssociatedControlID="txtRequesterName"></asp:Label>
                    <asp:RequiredFieldValidator ID="rfvRequesterName" runat="server" 
                        ControlToValidate="txtRequesterName"
                        ErrorMessage="Requester name is required"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="SubmitForm"
                        Text="*"
                        CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                </div>
                <asp:TextBox ID="txtRequesterName" runat="server" placeholder="Full name or organization name" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="form-group">
                <div class="label-container">
                    <asp:Label ID="lblEventType" runat="server" Text="Type of Event:" AssociatedControlID="txtEventType"></asp:Label>
                    <asp:RequiredFieldValidator ID="rfvEventType" runat="server" 
                        ControlToValidate="txtEventType"
                        ErrorMessage="Event type is required"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="SubmitForm"
                        Text="*"
                        CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                </div>
                <asp:TextBox ID="txtEventType" runat="server" placeholder="e.g., Intramurals, Fiesta, Medical Mission" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="row-2">
                <div class="form-group">
                    <div class="label-container">
                        <asp:Label ID="lblEventDate" runat="server" Text="Event Date:" AssociatedControlID="txtEventDate"></asp:Label>
                        <asp:RequiredFieldValidator ID="rfvEventDate" runat="server" 
                            ControlToValidate="txtEventDate"
                            ErrorMessage="Event date is required"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="SubmitForm"
                            Text="*"
                            CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                    </div>
                    <asp:TextBox ID="txtEventDate" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="form-group">
                    <div class="label-container">
                        <asp:Label ID="lblEventTime" runat="server" Text="Event Time:" AssociatedControlID="txtEventTime"></asp:Label>
                        <asp:RequiredFieldValidator ID="rfvEventTime" runat="server" 
                            ControlToValidate="txtEventTime"
                            ErrorMessage="Event time is required"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="SubmitForm"
                            Text="*"
                            CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                    </div>
                    <asp:TextBox ID="txtEventTime" runat="server" TextMode="Time" CssClass="form-control"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <div class="label-container">
                    <asp:Label ID="lblEventLocation" runat="server" Text="Event Location:" AssociatedControlID="txtEventLocation"></asp:Label>
                    <asp:RequiredFieldValidator ID="rfvEventLocation" runat="server" 
                        ControlToValidate="txtEventLocation"
                        ErrorMessage="Event location is required"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="SubmitForm"
                        Text="*"
                        CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                </div>
                <asp:TextBox ID="txtEventLocation" runat="server" placeholder="Complete address of the event" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="form-group">
                <div class="label-container">
                    <asp:Label ID="lblVehicleType" runat="server" Text="Vehicle Type:" AssociatedControlID="ddlVehicleType"></asp:Label>
                    <asp:RequiredFieldValidator ID="rfvVehicleType" runat="server" 
                        ControlToValidate="ddlVehicleType"
                        ErrorMessage="Please select vehicle type"
                        ForeColor="Red"
                        Display="Dynamic"
                        InitialValue=""
                        ValidationGroup="SubmitForm"
                        Text="*"
                        CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                </div>
                <asp:DropDownList ID="ddlVehicleType" runat="server" CssClass="form-control">
                    <asp:ListItem Text="Select Vehicle Type" Value="" />
                    <asp:ListItem Text="Ambulance" Value="Ambulance" />
                    <asp:ListItem Text="Fire Truck" Value="Fire Truck" />
                    <asp:ListItem Text="Patrol Car" Value="Patrol Car" />
                    <asp:ListItem Text="Utility Vehicle" Value="Utility Vehicle" />
                    <asp:ListItem Text="Multi-Purpose Vehicle" Value="Multi-Purpose Vehicle" />
                </asp:DropDownList>
            </div>

            <div class="form-group">
                <div class="label-container">
                    <asp:Label ID="lblPurpose" runat="server" Text="Purpose of Booking:" AssociatedControlID="txtPurpose"></asp:Label>
                    <asp:RequiredFieldValidator ID="rfvPurpose" runat="server" 
                        ControlToValidate="txtPurpose"
                        ErrorMessage="Purpose is required"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="SubmitForm"
                        Text="*"
                        CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                </div>
                <asp:TextBox ID="txtPurpose" runat="server" TextMode="MultiLine" Rows="4" placeholder="Explain why you need the vehicle" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="row-2">
                <div class="form-group">
                    <div class="label-container">
                        <asp:Label ID="lblDuration" runat="server" Text="Duration (hours):" AssociatedControlID="txtDuration"></asp:Label>
                        <asp:RequiredFieldValidator ID="rfvDuration" runat="server" 
                            ControlToValidate="txtDuration"
                            ErrorMessage="Duration is required"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="SubmitForm"
                            Text="*"
                            CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                    </div>
                    <asp:TextBox ID="txtDuration" runat="server" placeholder="e.g., 4" CssClass="form-control"></asp:TextBox>
                    <asp:RegularExpressionValidator ID="revDuration" runat="server" 
                        ControlToValidate="txtDuration"
                        ErrorMessage="Enter a valid number"
                        ValidationExpression="^\d+$"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="SubmitForm"
                        CssClass="validator-message"></asp:RegularExpressionValidator>
                </div>

                <div class="form-group">
                    <div class="label-container">
                        <asp:Label ID="lblParticipants" runat="server" Text="Participants:" AssociatedControlID="txtParticipants"></asp:Label>
                        <asp:RequiredFieldValidator ID="rfvParticipants" runat="server" 
                            ControlToValidate="txtParticipants"
                            ErrorMessage="Number of participants is required"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="SubmitForm"
                            Text="*"
                            CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                    </div>
                    <asp:TextBox ID="txtParticipants" runat="server" placeholder="Number of people" CssClass="form-control"></asp:TextBox>
                    <asp:RegularExpressionValidator ID="revParticipants" runat="server" 
                        ControlToValidate="txtParticipants"
                        ErrorMessage="Enter a valid number"
                        ValidationExpression="^\d+$"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="SubmitForm"
                        CssClass="validator-message"></asp:RegularExpressionValidator>
                </div>
            </div>

            <div class="row-2">
                <div class="form-group">
                    <div class="label-container">
                        <asp:Label ID="lblContactNumber" runat="server" Text="Contact Number:" AssociatedControlID="txtContactNumber"></asp:Label>
                        <asp:RequiredFieldValidator ID="rfvContactNumber" runat="server" 
                            ControlToValidate="txtContactNumber"
                            ErrorMessage="Contact number is required"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="SubmitForm"
                            Text="*"
                            CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                    </div>
                    <asp:TextBox ID="txtContactNumber" runat="server" TextMode="Phone" placeholder="09123456789" MaxLength="11" CssClass="form-control"></asp:TextBox>
                    <asp:RegularExpressionValidator ID="revContactNumber" runat="server" 
                        ControlToValidate="txtContactNumber"
                        ErrorMessage="Enter a valid 11-digit phone number"
                        ValidationExpression="\d{11}"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="SubmitForm"
                        CssClass="validator-message"></asp:RegularExpressionValidator>
                </div>

                <div class="form-group">
                    <div class="label-container">
                        <asp:Label ID="lblEmail" runat="server" Text="Email Address:" AssociatedControlID="txtEmail"></asp:Label>
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                            ControlToValidate="txtEmail"
                            ErrorMessage="Email is required"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="SubmitForm"
                            Text="*"
                            CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                    </div>
                    <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" placeholder="your@email.com" CssClass="form-control"></asp:TextBox>
                    <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                        ControlToValidate="txtEmail"
                        ErrorMessage="Enter a valid email address"
                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="SubmitForm"
                        CssClass="validator-message"></asp:RegularExpressionValidator>
                </div>
            </div>

            <div class="form-actions">
                <asp:Button ID="btnSubmit" runat="server" Text="Submit Booking Request" CssClass="btn-submit" 
                    OnClick="btnSubmit_Click" ValidationGroup="SubmitForm" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn-cancel" 
                    OnClientClick="window.location.href='Services.aspx'; return false;" />
            </div>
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

        .subhead {
            color: #4a5568;
            font-size: 20px;
            font-style: italic;
            margin-top: 15px;
        }

        .form-container {
            width: 75%;
            max-width: 1100px;
            margin: 30px auto 60px;
        }

        .form-card {
            background: white;
            border-radius: 12px;
            padding: 45px 50px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 12px rgba(0,0,0,0.03);
        }

        .form-group {
            margin-bottom: 25px;
        }

        .label-container {
            display: flex;
            align-items: center;
            margin-bottom: 8px;
        }

        label {
            font-size: 18px;
            font-weight: 500;
            color: #2d3748;
            margin-right: 5px;
        }

        .validator-asterisk {
            color: #b22222;
            font-weight: bold;
            font-size: 18px;
            margin-left: 2px;
        }

        .validator-message {
            display: block;
            margin-top: 6px;
            font-size: 15px;
            color: #b22222;
        }

        .form-control {
            width: 100%;
            padding: 14px 18px;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            font-size: 17px;
            font-family: 'Segoe UI';
            transition: border-color 0.2s;
            box-sizing: border-box;
        }

        .form-control:focus {
            outline: none;
            border-color: #b22222;
            box-shadow: 0 0 0 3px rgba(178,34,34,0.1);
        }

        select.form-control {
            background-color: white;
            cursor: pointer;
            height: 52px;
        }

        textarea.form-control {
            resize: vertical;
            min-height: 120px;
            font-size: 17px;
        }

        .row-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 25px;
        }

        .form-actions {
            display: flex;
            gap: 20px;
            margin-top: 35px;
        }

        .btn-submit {
            background: #b22222;
            color: white;
            border: none;
            padding: 16px 30px;
            border-radius: 8px;
            font-size: 18px;
            font-weight: 500;
            cursor: pointer;
            flex: 2;
            transition: background 0.2s;
        }

        .btn-cancel {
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

        .btn-submit:hover {
            background: #8b1a1a;
        }

        .btn-cancel:hover {
            background: #5a6268;
        }

        .form-control::placeholder {
            font-size: 16px;
            color: #a0aec0;
        }

        @media (max-width: 768px) {
            .page-header h1 {
                font-size: 36px;
            }

            .subhead {
                font-size: 18px;
            }

            .form-container {
                width: 95%;
            }

            .form-card {
                padding: 25px 20px;
            }

            label {
                font-size: 16px;
            }

            .form-control {
                font-size: 15px;
                padding: 12px 15px;
            }
            
            textarea.form-control {
                font-size: 15px;
                min-height: 100px;
            }

            .form-control::placeholder {
                font-size: 14px;
            }

            .row-2 {
                grid-template-columns: 1fr;
                gap: 0;
            }

            .form-actions {
                flex-direction: column;
                gap: 15px;
            }

            .btn-submit, .btn-cancel {
                font-size: 16px;
                padding: 14px 25px;
            }
        }
    </style>
</asp:Content>