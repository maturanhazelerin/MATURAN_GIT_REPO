<%@ Page Title="Staff Dashboard" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="StaffHome.aspx.cs" Inherits="WebPortal.StaffHome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
    Staff Dashboard
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>Staff Dashboard</h1>
    </div>

    <asp:Panel ID="pnlUpdateAnnouncement" runat="server" Visible="false" CssClass="update-panel">
        <div class="update-header">
            <h3>Update Announcement #<asp:Label ID="lblUpdateAnnouncementID" runat="server" Text=""></asp:Label></h3>
        </div>
        
        <div class="update-form">
            <asp:HiddenField ID="hfUpdateAnnouncementID" runat="server" />
            
            <div class="form-group">
                <div class="label-container">
                    <asp:Label ID="lblUpdateTitle" runat="server" Text="Title:" AssociatedControlID="txtUpdateTitle"></asp:Label>
                    <asp:RequiredFieldValidator ID="rfvUpdateTitle" runat="server" 
                        ControlToValidate="txtUpdateTitle"
                        ErrorMessage="Title is required"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="UpdateForm"
                        Text="*"
                        CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                </div>
                <asp:TextBox ID="txtUpdateTitle" runat="server" CssClass="form-control" placeholder="Enter announcement title"></asp:TextBox>
            </div>
            
            <div class="form-group">
                <div class="label-container">
                    <asp:Label ID="lblUpdateContent" runat="server" Text="Content:" AssociatedControlID="txtUpdateContent"></asp:Label>
                    <asp:RequiredFieldValidator ID="rfvUpdateContent" runat="server" 
                        ControlToValidate="txtUpdateContent"
                        ErrorMessage="Content is required"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="UpdateForm"
                        Text="*"
                        CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                </div>
                <asp:TextBox ID="txtUpdateContent" runat="server" TextMode="MultiLine" Rows="5" CssClass="form-control" placeholder="Enter announcement content"></asp:TextBox>
            </div>
            
            <div class="button-row">
                <asp:Button ID="btnUpdateAnnouncement" runat="server" Text="UPDATE" CssClass="btn-update" 
                    OnClick="btnUpdateAnnouncement_Click" ValidationGroup="UpdateForm" />
                <asp:Button ID="btnCancelUpdateAnnouncement" runat="server" Text="CANCEL" CssClass="btn-cancel" 
                    OnClick="btnCancelUpdateAnnouncement_Click" />
            </div>
            
            <asp:Label ID="lblUpdateMessage" runat="server" CssClass="update-message"></asp:Label>
        </div>
    </asp:Panel>

    <div class="add-section">
        <h2>Add New Announcement</h2>
        <div class="form-group">
            <div class="label-container">
                <asp:Label ID="lblNewTitle" runat="server" Text="Title:" AssociatedControlID="txtNewTitle"></asp:Label>
                <asp:RequiredFieldValidator ID="rfvNewTitle" runat="server" 
                    ControlToValidate="txtNewTitle"
                    ErrorMessage="Title is required"
                    ForeColor="Red"
                    Display="Dynamic"
                    ValidationGroup="AddForm"
                    Text="*"
                    CssClass="validator-asterisk"></asp:RequiredFieldValidator>
            </div>
            <asp:TextBox ID="txtNewTitle" runat="server" placeholder="Enter announcement title" CssClass="form-control"></asp:TextBox>
        </div>
        
        <div class="form-group">
            <div class="label-container">
                <asp:Label ID="lblNewContent" runat="server" Text="Content:" AssociatedControlID="txtNewContent"></asp:Label>
                <asp:RequiredFieldValidator ID="rfvNewContent" runat="server" 
                    ControlToValidate="txtNewContent"
                    ErrorMessage="Content is required"
                    ForeColor="Red"
                    Display="Dynamic"
                    ValidationGroup="AddForm"
                    Text="*"
                    CssClass="validator-asterisk"></asp:RequiredFieldValidator>
            </div>
            <asp:TextBox ID="txtNewContent" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" placeholder="Enter announcement content"></asp:TextBox>
        </div>
        
        <asp:Button ID="btnAddAnnouncement" runat="server" Text="PUBLISH ANNOUNCEMENT" CssClass="btn-publish" 
            OnClick="btnAddAnnouncement_Click" ValidationGroup="AddForm" />
    </div>

    <div class="announcements-section">
        <div class="section-header">
            <h2>Recent Announcements</h2>
        </div>
        <div class="announcement-grid" id="announcementContent" runat="server"></div>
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

        .section-header {
            margin-bottom: 25px;
            padding-bottom: 12px;
            border-bottom: 2px solid #b22222;
        }

        .section-header h2 {
            color: #0a1f44;
            font-size: 28px;
            font-weight: 500;
            margin: 0;
        }

        .add-section {
            width: 70%;
            margin: 30px auto;
            padding: 35px;
            background: white;
            border-radius: 12px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 12px rgba(0,0,0,0.03);
        }

        .add-section h2 {
            color: #0a1f44;
            font-size: 26px;
            font-weight: 500;
            margin: 0 0 25px 0;
            padding-bottom: 12px;
            border-bottom: 2px solid #b22222;
            display: inline-block;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .label-container {
            display: flex;
            align-items: center;
            margin-bottom: 8px;
        }

        .form-group label {
            font-size: 18px;
            font-weight: 500;
            color: #2d3748;
            margin-right: 5px;
        }

        .validator-asterisk {
            color: #b22222;
            font-weight: bold;
            font-size: 18px;
            margin-left: 3px;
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

        .form-control::placeholder {
            font-size: 16px;
            color: #a0aec0;
        }

        textarea.form-control {
            resize: vertical;
            min-height: 120px;
            font-size: 17px;
        }

        .btn-publish {
            background: #b22222;
            color: white;
            border: none;
            padding: 16px 20px;
            border-radius: 8px;
            font-size: 18px;
            font-weight: 500;
            cursor: pointer;
            width: 100%;
            transition: background 0.2s;
        }

        .btn-publish:hover {
            background: #8b1a1a;
        }

        .update-panel {
            width: 70%;
            margin: 20px auto 30px;
            background: white;
            border-radius: 12px;
            border: 2px solid #b22222;
            overflow: hidden;
        }

        .update-header {
            background: #b22222;
            color: white;
            padding: 18px 25px;
            text-align: center;
        }

        .update-header h3 {
            margin: 0;
            font-size: 20px;
            font-weight: 500;
        }

        .update-form {
            padding: 30px;
            background: #f9f9f9;
        }

        .button-row {
            display: flex;
            gap: 15px;
            margin-top: 20px;
        }

        .btn-update {
            background: #6c757d;
            color: white;
            border: none;
            padding: 14px 20px;
            border-radius: 8px;
            font-size: 17px;
            font-weight: 500;
            cursor: pointer;
            flex: 2;
            transition: background 0.2s;
        }

        .btn-cancel {
            background: #6c757d;
            color: white;
            border: none;
            padding: 14px 20px;
            border-radius: 8px;
            font-size: 17px;
            font-weight: 500;
            cursor: pointer;
            flex: 1;
            transition: background 0.2s;
        }

        .btn-update:hover {
            background: #5a6268;
        }

        .btn-cancel:hover {
            background: #5a6268;
        }

        .update-message {
            display: block;
            text-align: center;
            margin-top: 15px;
            font-weight: 500;
            font-size: 16px;
        }

        .announcements-section {
            width: 80%;
            margin: 40px auto 60px;
        }

        .announcement-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 25px;
        }

        .announcement-card {
            background: white;
            border-radius: 12px;
            padding: 30px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 12px rgba(0,0,0,0.03);
            transition: transform 0.2s;
        }

        .announcement-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.05);
        }

        .announcement-card h3 {
            color: #0a1f44;
            font-size: 24px;
            font-weight: 500;
            margin: 0 0 15px 0;
            padding-bottom: 12px;
            border-bottom: 2px solid #b22222;
        }

        .announcement-card p {
            color: #2d3748;
            font-size: 17px;
            line-height: 1.6;
            margin: 0 0 15px 0;
        }

        .announcement-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 15px;
            padding-top: 12px;
            border-top: 1px dashed #e2e8f0;
        }

        .announcement-date {
            color: #b22222;
            font-size: 15px;
            font-weight: 500;
        }

        .announcement-actions {
            display: flex;
            gap: 8px;
        }

        .announcement-edit {
            background: #6c757d;
            color: white;
            padding: 6px 14px;
            border-radius: 4px;
            font-size: 14px;
            text-decoration: none;
            font-weight: 500;
            transition: background 0.2s;
        }

        .announcement-delete {
            background: #dc3545;
            color: white;
            padding: 6px 14px;
            border-radius: 4px;
            font-size: 14px;
            text-decoration: none;
            font-weight: 500;
            transition: background 0.2s;
        }

        .announcement-edit:hover {
            background: #5a6268;
        }

        .announcement-delete:hover {
            background: #c82333;
        }

        @media (max-width: 768px) {
            .page-header h1 {
                font-size: 36px;
            }

            .add-section,
            .update-panel,
            .announcements-section {
                width: 95%;
            }

            .add-section {
                padding: 25px;
            }
            
            .add-section h2 {
                font-size: 22px;
            }
            
            .section-header h2 {
                font-size: 24px;
            }

            .announcement-grid {
                grid-template-columns: 1fr;
            }
            
            .announcement-card {
                padding: 25px;
            }
            
            .announcement-card h3 {
                font-size: 22px;
            }
            
            .announcement-card p {
                font-size: 16px;
            }
            
            .announcement-date {
                font-size: 14px;
            }

            .section-header {
                text-align: center;
            }

            .button-row {
                flex-direction: column;
            }
            
            .form-group label {
                font-size: 16px;
            }
            
            .form-control {
                font-size: 15px;
                padding: 12px 15px;
            }
            
            .form-control::placeholder {
                font-size: 14px;
            }
        }
    </style>
</asp:Content>