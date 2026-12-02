<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs" Inherits="Plant_care.AdminLogin" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Admin Portal - Plant Care</title>
    <link href="~/css/style.css?v=20261202" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server" novalidate="novalidate">
        <div class="auth-wrapper">
            <!-- Left Eucalyptus Botanical Graphic Side -->
            <div class="auth-sidebar-img">
                <svg viewBox="0 0 360 460" fill="none" xmlns="http://www.w3.org/2000/svg" style="width: 100%; max-width: 360px; height: auto;">
                    <path d="M40 450 Q90 350 140 250 Q190 150 240 60" stroke="#B91C1C" stroke-width="4" stroke-linecap="round"/>
                    <path d="M70 410 C40 390 40 370 70 370 C100 370 100 390 70 410 Z" fill="#2D6A4F"/>
                    <path d="M100 350 C70 330 70 310 100 310 C130 310 130 330 100 350 Z" fill="#40916C"/>
                    <path d="M125 300 C155 280 155 260 125 260 C95 260 95 280 125 300 Z" fill="#52B788"/>
                    <path d="M150 230 C120 210 120 190 150 190 C180 190 180 210 150 230 Z" fill="#40916C"/>
                    <path d="M180 180 C210 160 210 140 180 140 C150 140 150 160 180 180 Z" fill="#74C69D"/>
                    <path d="M210 120 C180 100 180 80 210 80 C240 80 240 100 210 120 Z" fill="#52B788"/>
                    <path d="M235 70 C220 50 230 30 245 40 C260 50 250 70 235 70 Z" fill="#95D5B2"/>
                    <path d="M140 250 Q180 230 220 200 Q260 170 300 130" stroke="#B91C1C" stroke-width="3" stroke-linecap="round"/>
                    <path d="M190 230 C190 205 210 205 220 220 C220 235 200 245 190 230 Z" fill="#52B788"/>
                    <path d="M230 195 C230 170 250 170 260 185 C260 200 240 210 230 195 Z" fill="#40916C"/>
                    <path d="M270 160 C270 135 290 135 300 150 C300 165 280 175 270 160 Z" fill="#74C69D"/>
                </svg>
            </div>

            <!-- Right Admin Login Side -->
            <div class="auth-form-side">
                <div class="auth-card">
                    <div class="auth-logo-header">
                        <svg viewBox="0 0 24 24"><path d="M12 2C8 6 4 10 4 15a8 8 0 0 0 16 0c0-5-4-9-8-13zm0 18c-3.3 0-6-2.7-6-6 0-3.1 2.5-6.3 6-9.7 3.5 3.4 6 6.6 6 9.7 0 3.3-2.7 6-6 6z"/></svg>
                        <span>Plant Care</span>
                    </div>

                    <h2 class="auth-title">Admin Portal</h2>
                    <p class="auth-subtitle">Enter administrative access credentials.</p>

                    <asp:Label ID="lblMsg" runat="server" Visible="false" />

                    <div class="form-group">
                        <label class="form-label" for="txtAdminUser">Admin Username or Email</label>
                        <asp:TextBox ID="txtAdminUser" runat="server" CssClass="form-control" placeholder="e.g., admin" />
                        <asp:RequiredFieldValidator ID="rfvAdminUser" runat="server"
                            ControlToValidate="txtAdminUser"
                            ErrorMessage="Admin username is required."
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

                    <asp:Button ID="btnAdminLogin" runat="server" Text="Administrative Login" CssClass="btn-primary" style="width: 100%; height: 44px; margin-top: 10px;" OnClick="btnAdminLogin_Click" />

                    <div class="auth-footer-text" style="margin-top: 20px;">
                        <a href="Login.aspx">Go to User Login</a> &bull; <a href="Default.aspx">Homepage</a>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
