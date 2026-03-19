<%@ Page Title="Staff Login" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="StaffAccount.aspx.cs" Inherits="WebPortal.StaffAccount" %>

<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
    Staff Login
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>Staff Login</h1>
    </div>

    <div class="login-container">
        <div class="login-card">
            <div class="form-group">
                <div class="label-container">
                    <asp:Label ID="lblUsername" runat="server" Text="Username:" AssociatedControlID="txtUsername"></asp:Label>
                    <asp:RequiredFieldValidator ID="rfvUsername" runat="server" 
                        ControlToValidate="txtUsername"
                        ErrorMessage="Username is required"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="LoginForm"
                        Text="*"
                        CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                </div>
                <asp:TextBox ID="txtUsername" runat="server" placeholder="Enter your username" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="form-group">
                <div class="label-container">
                    <asp:Label ID="lblPassword" runat="server" Text="Password:" AssociatedControlID="txtPassword"></asp:Label>
                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
                        ControlToValidate="txtPassword"
                        ErrorMessage="Password is required"
                        ForeColor="Red"
                        Display="Dynamic"
                        ValidationGroup="LoginForm"
                        Text="*"
                        CssClass="validator-asterisk"></asp:RequiredFieldValidator>
                </div>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Enter your password" CssClass="form-control"></asp:TextBox>
            </div>

            <asp:Button ID="btnLogin" runat="server" Text="LOG IN" CssClass="btn-login" 
                OnClick="btnLogin_Click" ValidationGroup="LoginForm" />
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

        .login-container {
            max-width: 500px;
            margin: 30px auto 60px;
            padding: 20px;
        }

        .login-card {
            background: white;
            border-radius: 12px;
            padding: 45px 40px;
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

        .btn-login {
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
            letter-spacing: 0.5px;
            margin-top: 15px;
        }

        .btn-login:hover {
            background: #8b1a1a;
        }

        @media (max-width: 768px) {
            .page-header h1 {
                font-size: 36px;
            }

            .login-container {
                width: 95%;
                padding: 10px;
            }

            .login-card {
                padding: 30px 25px;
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
            
            .btn-login {
                font-size: 16px;
                padding: 14px 20px;
            }
        }
    </style>
</asp:Content>