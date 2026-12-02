<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="Plant_care.ForgotPassword" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Reset Password - Plant Care</title>
    <link href="~/css/style.css?v=20261202" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server" novalidate="novalidate">
        <div class="auth-wrapper">
            <!-- Left Visual Side -->
            <div class="auth-sidebar-img">
                <img src="image/about_plants.png" alt="Forgot Password" style="max-width: 85%; max-height: 75vh; object-fit: contain; filter: drop-shadow(0 20px 30px rgba(0,0,0,0.3));" />
            </div>

            <!-- Right Form Side -->
            <div class="auth-form-side">
                <div class="auth-card">
                    <div class="auth-logo-header">
                        <svg viewBox="0 0 24 24"><path d="M12 2C8 6 4 10 4 15a8 8 0 0 0 16 0c0-5-4-9-8-13zm0 18c-3.3 0-6-2.7-6-6 0-3.1 2.5-6.3 6-9.7 3.5 3.4 6 6.6 6 9.7 0 3.3-2.7 6-6 6z"/></svg>
                        <span>Plant Care</span>
                    </div>

                    <h2 class="auth-title">Reset Password</h2>
                    <p class="auth-subtitle">Verify your registered email and mobile number to set a new password.</p>

                    <asp:Label ID="lblMsg" runat="server" Visible="false" />

                    <asp:Panel ID="pnlVerify" runat="server">
                        <div class="form-group">
                            <label class="form-label" for="txtEmail">Registered Email Address</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="manav@gmail.com" />
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                                ControlToValidate="txtEmail"
                                ValidationGroup="VerifyStep"
                                ErrorMessage="Email address is required."
                                Display="Dynamic"
                                CssClass="validation-error" />
                            <asp:RegularExpressionValidator ID="revEmail" runat="server"
                                ControlToValidate="txtEmail"
                                ValidationGroup="VerifyStep"
                                ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                                ErrorMessage="Please enter a valid email address."
                                Display="Dynamic"
                                CssClass="validation-error" />
                        </div>

                        <div class="form-group">
                            <label class="form-label" for="txtMobile">Registered Mobile Number</label>
                            <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control" placeholder="e.g. 2569396389" />
                            <asp:RequiredFieldValidator ID="rfvMobile" runat="server"
                                ControlToValidate="txtMobile"
                                ValidationGroup="VerifyStep"
                                ErrorMessage="Registered mobile number is required."
                                Display="Dynamic"
                                CssClass="validation-error" />
                        </div>

                        <asp:Button ID="btnVerify" runat="server" Text="Verify Account" CssClass="btn-primary" style="width: 100%; height: 44px; margin-top: 10px;" ValidationGroup="VerifyStep" OnClick="btnVerify_Click" />
                    </asp:Panel>

                    <asp:Panel ID="pnlNewPassword" runat="server" Visible="false">
                        <div class="form-group">
                            <label class="form-label" for="txtNewPassword">New Password</label>
                            <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter new password" />
                            <asp:RequiredFieldValidator ID="rfvNewPassword" runat="server"
                                ControlToValidate="txtNewPassword"
                                ValidationGroup="ResetStep"
                                ErrorMessage="New password is required."
                                Display="Dynamic"
                                CssClass="validation-error" />
                        </div>

                        <div class="form-group">
                            <label class="form-label" for="txtConfirmPassword">Confirm New Password</label>
                            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Confirm new password" />
                            <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server"
                                ControlToValidate="txtConfirmPassword"
                                ValidationGroup="ResetStep"
                                ErrorMessage="Please confirm your new password."
                                Display="Dynamic"
                                CssClass="validation-error" />
                            <asp:CompareValidator ID="cvPassword" runat="server"
                                ControlToValidate="txtConfirmPassword"
                                ControlToCompare="txtNewPassword"
                                ValidationGroup="ResetStep"
                                ErrorMessage="Passwords do not match."
                                Display="Dynamic"
                                CssClass="validation-error" />
                        </div>

                        <asp:Button ID="btnReset" runat="server" Text="Update Password" CssClass="btn-primary" style="width: 100%; height: 44px; margin-top: 10px;" ValidationGroup="ResetStep" OnClick="btnReset_Click" />
                    </asp:Panel>

                    <div class="auth-footer-text">
                        <a href="Login.aspx">Back to Login</a>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
