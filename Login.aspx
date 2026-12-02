<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Plant_care.Login" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Login - Plant Care</title>
    <link href="~/css/style.css?v=20261202" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server" novalidate="novalidate">
        <div class="auth-wrapper">
            <!-- Left Form Side -->
            <div class="auth-form-side">
                <div class="auth-card">
                    <div class="auth-logo-header">
                        <svg viewBox="0 0 24 24"><path d="M12 2C8 6 4 10 4 15a8 8 0 0 0 16 0c0-5-4-9-8-13zm0 18c-3.3 0-6-2.7-6-6 0-3.1 2.5-6.3 6-9.7 3.5 3.4 6 6.6 6 9.7 0 3.3-2.7 6-6 6z"/></svg>
                        <span>Plant Care</span>
                    </div>

                    <h2 class="auth-title">Welcome Back!</h2>
                    <p class="auth-subtitle">Login to access your personalized plant dashboard.</p>

                    <asp:Label ID="lblMsg" runat="server" Visible="false" />

                    <div class="form-group">
                        <label class="form-label" for="txtEmail">Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="manav@gmail.com" />
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                            ControlToValidate="txtEmail"
                            ErrorMessage="Email address is required."
                            Display="Dynamic"
                            CssClass="validation-error" />
                        <asp:RegularExpressionValidator ID="revEmail" runat="server"
                            ControlToValidate="txtEmail"
                            ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                            ErrorMessage="Please enter a valid email address."
                            Display="Dynamic"
                            CssClass="validation-error" />
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="txtPassword">Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="password" />
                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                            ControlToValidate="txtPassword"
                            ErrorMessage="Password is required."
                            Display="Dynamic"
                            CssClass="validation-error" />
                    </div>

                    <div class="form-checkbox-row">
                        <label class="checkbox-label">
                            <asp:CheckBox ID="chkRemember" runat="server" />
                            <span>Remember me</span>
                        </label>
                        <a href="ForgotPassword.aspx" class="forgot-link">Forgot Password?</a>
                    </div>

                    <asp:Button ID="btnLogin" runat="server" Text="Log In" CssClass="btn-primary" style="width: 100%; height: 44px;" OnClick="btnLogin_Click" />

                    <div class="auth-footer-text">
                        Don't have an account? <a href="Register.aspx">Register</a>
                    </div>

                    <div style="text-align:center; margin-top: 16px;">
                        <a href="AdminLogin.aspx" class="forgot-link" style="font-size:0.8rem; color:#2E7D32;">Looking for Admin Portal? Click here</a>
                    </div>

                    <div class="auth-footer-text" style="margin-top: 16px;">
                        <a href="Default.aspx">Back to Public Homepage</a>
                    </div>
                </div>
            </div>

            <!-- Right Visual Side -->
            <div class="auth-sidebar-img">
                <div class="quote">Nature heals the soul.</div>
                <img src="image/login.png" alt="Nature heals the soul" style="max-width: 85%; max-height: 70vh; object-fit: contain; filter: drop-shadow(0 20px 30px rgba(0,0,0,0.3));" />
            </div>
        </div>
    </form>
</body>
</html>
