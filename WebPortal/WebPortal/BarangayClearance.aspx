<%@ Page Title="Barangay Clearance" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="BarangayClearance.aspx.cs" Inherits="WebPortal.BarangayClearance" %>

<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
    Barangay Clearance
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>Barangay Clearance</h1>
        <p class="subhead">Fill up the information below to request your clearance</p>
    </div>

    <div class="form-container">
        <div class="form-card">
            <div class="form-group">
                <div class="label-container">
                    <asp:Label ID="lblName" runat="server" Text="Full Name:" AssociatedControlID="txtName"></asp:Label>
                    <asp:RequiredFieldValidator ID="rfvName" runat="server" 
                        ControlToValidate="txtName"
                        ErrorMessage="Name is required"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="SubmitForm"
                        Text="*"
                        CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                </div>
                <asp:TextBox ID="txtName" runat="server" placeholder="First Name, Middle Initial, Last Name" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="row-2">
                <div class="form-group">
                    <div class="label-container">
                        <asp:Label ID="lblDOB" runat="server" Text="Date of Birth:" AssociatedControlID="txtDOB"></asp:Label>
                        <asp:RequiredFieldValidator ID="rfvDOB" runat="server" 
                            ControlToValidate="txtDOB"
                            ErrorMessage="Date of Birth is required"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="SubmitForm"
                            Text="*"
                            CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                    </div>
                    <asp:TextBox ID="txtDOB" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="form-group">
                    <div class="label-container">
                        <asp:Label ID="lblPlaceOfBirth" runat="server" Text="Place of Birth:" AssociatedControlID="txtPlaceOfBirth"></asp:Label>
                        <asp:RequiredFieldValidator ID="rfvPlaceOfBirth" runat="server" 
                            ControlToValidate="txtPlaceOfBirth"
                            ErrorMessage="Place of Birth is required"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="SubmitForm"
                            Text="*"
                            CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                    </div>
                    <asp:TextBox ID="txtPlaceOfBirth" runat="server" placeholder="Enter place of birth" CssClass="form-control"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <div class="label-container">
                    <asp:Label ID="lblGender" runat="server" Text="Gender:" AssociatedControlID="ddlGender"></asp:Label>
                    <asp:RequiredFieldValidator ID="rfvGender" runat="server" 
                        ControlToValidate="ddlGender"
                        ErrorMessage="Please select Gender"
                        ForeColor="Red"
                        Display="Dynamic"
                        InitialValue=""
                        ValidationGroup="SubmitForm"
                        Text="*"
                        CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                </div>
                <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-control">
                    <asp:ListItem Text="Select Gender" Value="" />
                    <asp:ListItem Text="Male" Value="Male" />
                    <asp:ListItem Text="Female" Value="Female" />
                </asp:DropDownList>
            </div>

            <div class="form-group">
                <div class="label-container">
                    <asp:Label ID="lblAddress" runat="server" Text="Complete Address:" AssociatedControlID="txtAddress"></asp:Label>
                    <asp:RequiredFieldValidator ID="rfvAddress" runat="server" 
                        ControlToValidate="txtAddress"
                        ErrorMessage="Address is required"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="SubmitForm"
                        Text="*"
                        CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                </div>
                <asp:TextBox ID="txtAddress" runat="server" placeholder="House/Street, Barangay, City/Municipality" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="row-2">
                <div class="form-group">
                    <div class="label-container">
                        <asp:Label ID="lblLengthOfStay" runat="server" Text="Length of Stay:" AssociatedControlID="txtLengthOfStay"></asp:Label>
                        <asp:RequiredFieldValidator ID="rfvLengthOfStay" runat="server" 
                            ControlToValidate="txtLengthOfStay"
                            ErrorMessage="Length of Stay is required"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="SubmitForm"
                            Text="*"
                            CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                    </div>
                    <asp:TextBox ID="txtLengthOfStay" runat="server" placeholder="e.g., 5 years" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="form-group">
                    <div class="label-container">
                        <asp:Label ID="lblCivilStatus" runat="server" Text="Civil Status:" AssociatedControlID="ddlCivilStatus"></asp:Label>
                        <asp:RequiredFieldValidator ID="rfvCivilStatus" runat="server" 
                            ControlToValidate="ddlCivilStatus"
                            ErrorMessage="Please select Civil Status"
                            ForeColor="Red"
                            Display="Dynamic"
                            InitialValue=""
                            ValidationGroup="SubmitForm"
                            Text="*"
                            CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                    </div>
                    <asp:DropDownList ID="ddlCivilStatus" runat="server" CssClass="form-control">
                        <asp:ListItem Text="Select Civil Status" Value="" />
                        <asp:ListItem Text="Single" Value="Single" />
                        <asp:ListItem Text="Married" Value="Married" />
                        <asp:ListItem Text="Divorced" Value="Divorced" />
                        <asp:ListItem Text="Separated" Value="Separated" />
                        <asp:ListItem Text="Widowed" Value="Widowed" />
                    </asp:DropDownList>
                </div>
            </div>

            <div class="row-2">
                <div class="form-group">
                    <div class="label-container">
                        <asp:Label ID="lblCitizenship" runat="server" Text="Citizenship:" AssociatedControlID="txtCitizenship"></asp:Label>
                        <asp:RequiredFieldValidator ID="rfvCitizenship" runat="server" 
                            ControlToValidate="txtCitizenship"
                            ErrorMessage="Citizenship is required"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="SubmitForm"
                            Text="*"
                            CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                    </div>
                    <asp:TextBox ID="txtCitizenship" runat="server" placeholder="e.g., Filipino" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="form-group">
                    <div class="label-container">
                        <asp:Label ID="lblPhone" runat="server" Text="Phone Number:" AssociatedControlID="txtPhone"></asp:Label>
                        <asp:RequiredFieldValidator ID="rfvPhone" runat="server" 
                            ControlToValidate="txtPhone"
                            ErrorMessage="Phone number is required"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="SubmitForm"
                            Text="*"
                            CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                    </div>
                    <asp:TextBox ID="txtPhone" runat="server" TextMode="Phone" placeholder="09123456789" MaxLength="11" CssClass="form-control"></asp:TextBox>
                    <!-- eto yung nagchecheck kung 11 digits yung nilagay na number -->
                    <asp:RegularExpressionValidator ID="revPhone" runat="server" 
                        ControlToValidate="txtPhone"
                        ErrorMessage="Enter a valid 11-digit phone number"
                        ValidationExpression="\d{11}"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="SubmitForm"
                        CssClass="validator-message"></asp:RegularExpressionValidator>
                </div>
            </div>

            <div class="form-group">
                <div class="label-container">
                    <asp:Label ID="lblPurpose" runat="server" Text="Purpose of Certificate:" AssociatedControlID="txtPurpose"></asp:Label>
                    <asp:RequiredFieldValidator ID="rfvPurpose" runat="server" 
                        ControlToValidate="txtPurpose"
                        ErrorMessage="Purpose is required"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="SubmitForm"
                        Text="*"
                        CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                </div>
                <asp:TextBox ID="txtPurpose" runat="server" placeholder="e.g., Employment, Travel, School Requirements" CssClass="form-control"></asp:TextBox>
            </div>

            <!-- email address sa validator din para sure na valid email -->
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
                <!-- taga-check kung may @ at .com yung email basta alam mo na yun te tinuro naman ni sir -->
                <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                    ControlToValidate="txtEmail"
                    ErrorMessage="Enter a valid email address"
                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                    ForeColor="Red"
                    Display="Dynamic"
                    ValidationGroup="SubmitForm"
                    CssClass="validator-message"></asp:RegularExpressionValidator>
            </div>

            <!-- eto yung buttons sa submit at cancel -->
            <div class="form-actions">
                <asp:Button ID="btnSubmit" runat="server" Text="Submit Request" CssClass="btn-submit" 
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
            width: 70%;
            max-width: 1000px;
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

        .row-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 25px;
        }

        /* design sa buttons */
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

        /* placeholder text size */
        .form-control::placeholder {
            font-size: 16px;
            color: #a0aec0;
        }

        /* para sa phone 'to explain mo nalang */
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