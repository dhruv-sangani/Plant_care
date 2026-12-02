<%@ Page Title="Add / Edit User" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AddUser.aspx.cs" Inherits="Plant_care.AddUser" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    <asp:Label ID="lblPageTitle" runat="server" Text="Add New User" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .form-grid-2col {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
        }
        @media (max-width: 850px) {
            .form-grid-2col {
                grid-template-columns: 1fr;
            }
        }
        .section-header {
            border-bottom: 1px solid var(--border-color);
            padding-bottom: 10px;
            margin-bottom: 20px;
            margin-top: 10px;
        }
        .section-title {
            font-size: 1.05rem;
            font-weight: 700;
            color: #111827;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .back-nav-link {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-size: 0.88rem;
            font-weight: 500;
            color: var(--text-secondary);
            text-decoration: none;
            margin-bottom: 18px;
            transition: color 0.15s;
        }
        .back-nav-link:hover {
            color: var(--primary-green);
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div style="max-width: 960px;">
        <a href="ManageUsers.aspx" class="back-nav-link">
            <svg viewBox="0 0 24 24" width="18" height="18" fill="currentColor"><path d="M20 11H7.83l5.59-5.59L12 4l-8 8 8 8 1.41-1.41L7.83 13H20v-2z"/></svg>
            Back to Users Directory
        </a>

        <div class="card">
            <div class="card-header" style="border-bottom: 1px solid var(--border-color); padding-bottom: 16px; margin-bottom: 24px;">
                <div>
                    <h2 class="card-title" style="font-size: 1.3rem;"><asp:Label ID="lblFormHeading" runat="server" Text="Create System User Account" /></h2>
                    <p style="font-size: 0.85rem; color: var(--text-secondary); margin-top: 4px;">
                        Configure user account details, assigned roles, and account status.
                    </p>
                </div>
            </div>

            <asp:Label ID="lblMsg" runat="server" Visible="false" />

            <!-- User Personal Information Section -->
            <div class="section-header">
                <span class="section-title">
                    <svg viewBox="0 0 24 24" width="20" height="20" fill="var(--primary-green)"><path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/></svg>
                    Personal Information
                </span>
            </div>

            <div class="form-grid-2col">
                <div class="form-group">
                    <label class="form-label" for="txtFullName">Full Name <span style="color:var(--danger);">*</span></label>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="e.g. Eleanor Vance" />
                    <asp:RequiredFieldValidator ID="rfvFullName" runat="server"
                        ControlToValidate="txtFullName"
                        ErrorMessage="Full name is required."
                        Display="Dynamic"
                        CssClass="validation-error" />
                </div>

                <div class="form-group">
                    <label class="form-label" for="txtEmail">Email Address <span style="color:var(--danger);">*</span></label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="e.g. eleanor@example.com" />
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
            </div>

            <div class="form-grid-2col">
                <div class="form-group">
                    <label class="form-label" for="txtPhone">Phone Number <span style="color:var(--danger);">*</span></label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="e.g. +91 9876543210" />
                    <asp:RequiredFieldValidator ID="rfvPhone" runat="server"
                        ControlToValidate="txtPhone"
                        ErrorMessage="Phone number is required."
                        Display="Dynamic"
                        CssClass="validation-error" />
                    <asp:RegularExpressionValidator ID="revPhone" runat="server"
                        ControlToValidate="txtPhone"
                        ValidationExpression="^[0-9+\s\-()]{8,16}$"
                        ErrorMessage="Please enter a valid phone number (at least 8 digits)."
                        Display="Dynamic"
                        CssClass="validation-error" />
                </div>

                <div class="form-group">
                    <label class="form-label" for="txtLocation">City / Location</label>
                    <asp:TextBox ID="txtLocation" runat="server" CssClass="form-control" placeholder="e.g. Rajkot, Gujarat" />
                </div>
            </div>

            <!-- Role & Permission Section -->
            <div class="section-header" style="margin-top: 16px;">
                <span class="section-title">
                    <svg viewBox="0 0 24 24" width="20" height="20" fill="var(--primary-green)"><path d="M12 1L3 5v6c0 5.55 3.84 10.74 9 12 5.16-1.26 9-6.45 9-12V5l-9-4zm0 10.99h7c-.53 4.12-3.28 7.79-7 8.94V12H5V6.3l7-3.11v8.8z"/></svg>
                    Role &amp; Account Status
                </span>
            </div>

            <div class="form-grid-2col">
                <div class="form-group">
                    <label class="form-label" for="ddlRole">System Role <span style="color:var(--danger);">*</span></label>
                    <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-control">
                        <asp:ListItem Text="-- Select System Role --" Value="" />
                        <asp:ListItem Text="Standard User" Value="User" Selected="True" />
                        <asp:ListItem Text="Plant Specialist / Gardener" Value="Gardener" />
                        <asp:ListItem Text="System Administrator" Value="Admin" />
                        <asp:ListItem Text="Community Moderator" Value="Moderator" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvRole" runat="server"
                        ControlToValidate="ddlRole"
                        InitialValue=""
                        ErrorMessage="Please select a system role."
                        Display="Dynamic"
                        CssClass="validation-error" />
                </div>

                <div class="form-group">
                    <label class="form-label" for="ddlStatus">Account Status</label>
                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                        <asp:ListItem Text="Active" Value="Active" Selected="True" />
                        <asp:ListItem Text="Pending Verification" Value="Pending" />
                        <asp:ListItem Text="Suspended" Value="Suspended" />
                        <asp:ListItem Text="Inactive" Value="Inactive" />
                    </asp:DropDownList>
                </div>
            </div>

            <!-- Security Credentials Section -->
            <div class="section-header" style="margin-top: 16px;">
                <span class="section-title">
                    <svg viewBox="0 0 24 24" width="20" height="20" fill="var(--primary-green)"><path d="M18 8h-1V6c0-2.76-2.24-5-5-5S7 3.24 7 6v2H6c-1.1 0-2 .9-2 2v10c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V10c0-1.1-.9-2-2-2zm-6 9c-1.1 0-2-.9-2-2s.9-2 2-2 2 .9 2 2-.9 2-2 2zm3.1-9H8.9V6c0-1.71 1.39-3.1 3.1-3.1 1.71 0 3.1 1.39 3.1 3.1v2z"/></svg>
                    Security Credentials <asp:Label ID="lblPwdOptionalNote" runat="server" Visible="false" Text="(Leave blank to keep existing password)" style="font-size:0.8rem; font-weight:400; color:var(--text-secondary);" />
                </span>
            </div>

            <div class="form-grid-2col">
                <div class="form-group">
                    <label class="form-label" for="txtPassword">Account Password</label>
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
                        ErrorMessage="Please confirm password."
                        Display="Dynamic"
                        CssClass="validation-error" />
                    <asp:CompareValidator ID="cvPassword" runat="server"
                        ControlToValidate="txtConfirmPassword"
                        ControlToCompare="txtPassword"
                        ErrorMessage="Passwords do not match."
                        Display="Dynamic"
                        CssClass="validation-error" />
                </div>
            </div>

            <!-- Form Action Buttons -->
            <div style="display: flex; justify-content: flex-end; flex-wrap: wrap; gap: 12px; margin-top: 32px; padding-top: 20px; border-top: 1px solid var(--border-color);">
                <a href="ManageUsers.aspx" class="btn-outline" style="min-width: 120px; flex: 0 1 auto; text-align: center; text-decoration: none;">Cancel</a>
                <asp:Button ID="btnSaveUser" runat="server" Text="Create User Account" CssClass="btn-primary" style="min-width: 180px; flex: 0 1 auto;" OnClick="btnSaveUser_Click" />
            </div>
        </div>
    </div>
</asp:Content>
