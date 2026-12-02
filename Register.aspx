<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="Plant_care.Register" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Create Account - Plant Care</title>
    <link href="~/css/style.css?v=20261202" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server" novalidate="novalidate">
        <div class="auth-wrapper">
            <!-- Left Visual Side -->
            <div class="auth-sidebar-img">
                <img src="image/Areca_Palm.jpeg" alt="Create Account" style="max-width: 85%; max-height: 75vh; object-fit: contain; border-radius: 12px; filter: drop-shadow(0 20px 30px rgba(0,0,0,0.3));" />
            </div>

            <!-- Right Form Side -->
            <div class="auth-form-side">
                <div class="auth-card">
                    <div class="auth-logo-header">
                        <svg viewBox="0 0 24 24"><path d="M12 2C8 6 4 10 4 15a8 8 0 0 0 16 0c0-5-4-9-8-13zm0 18c-3.3 0-6-2.7-6-6 0-3.1 2.5-6.3 6-9.7 3.5 3.4 6 6.6 6 9.7 0 3.3-2.7 6-6 6z"/></svg>
                        <span>Plant Care</span>
                    </div>

                    <h2 class="auth-title">Create Account</h2>
                    <p class="auth-subtitle">Join us to start monitoring and nurturing your plants today.</p>

                    <asp:Label ID="lblMsg" runat="server" Visible="false" />

                    <asp:Panel ID="pnlRegForm" runat="server">
                        <div class="form-group">
                            <label class="form-label" for="txtFullName">Full Name</label>
                            <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="Dhruv" />
                            <asp:RequiredFieldValidator ID="rfvFullName" runat="server"
                                ControlToValidate="txtFullName"
                                ErrorMessage="Full name is required."
                                Display="Dynamic"
                                CssClass="validation-error" />
                        </div>

                        <div class="form-group">
                            <label class="form-label" for="txtEmail">Email Address</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="dhruv@gmail.com" />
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
                            <label class="form-label" for="txtMobile">Mobile Number</label>
                            <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control" placeholder="+91 8760332409" />
                            <asp:RequiredFieldValidator ID="rfvMobile" runat="server"
                                ControlToValidate="txtMobile"
                                ErrorMessage="Mobile number is required."
                                Display="Dynamic"
                                CssClass="validation-error" />
                            <asp:RegularExpressionValidator ID="revMobile" runat="server"
                                ControlToValidate="txtMobile"
                                ValidationExpression="^[0-9+\s\-()]{8,16}$"
                                ErrorMessage="Please enter a valid phone number."
                                Display="Dynamic"
                                CssClass="validation-error" />
                        </div>

                        <div class="form-group">
                            <label class="form-label" for="txtPassword">Password</label>
                            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="••••••••" />
                            <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                                ControlToValidate="txtPassword"
                                ErrorMessage="Password is required."
                                Display="Dynamic"
                                CssClass="validation-error" />
                        </div>

                        <div class="form-group">
                            <label class="form-label" for="txtConfirmPassword">Confirm Password</label>
                            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="••••••••" />
                            <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server"
                                ControlToValidate="txtConfirmPassword"
                                ErrorMessage="Please confirm your password."
                                Display="Dynamic"
                                CssClass="validation-error" />
                            <asp:CompareValidator ID="cvPassword" runat="server"
                                ControlToValidate="txtConfirmPassword"
                                ControlToCompare="txtPassword"
                                ErrorMessage="Passwords do not match."
                                Display="Dynamic"
                                CssClass="validation-error" />
                        </div>

                        <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn-primary" style="width: 100%; height: 44px; margin-top: 8px;" OnClick="btnRegister_Click" />
                    </asp:Panel>

                    <div class="auth-footer-text">
                        Already have an account? <a href="Login.aspx">Log In</a>
                    </div>
                    <div class="auth-footer-text" style="margin-top: 12px;">
                        <a href="Default.aspx">Back to Public Homepage</a>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
