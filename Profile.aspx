<%@ Page Title="My Profile" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="Plant_care.UserProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    My Profile
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .profile-header-card {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
            margin-bottom: 28px;
            padding-bottom: 20px;
            border-bottom: 1px solid var(--border-color);
        }
        .profile-avatar-large {
            width: 72px;
            height: 72px;
            border-radius: 50%;
            background: #E8F5E9;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            flex-shrink: 0;
        }
        .profile-avatar-large svg {
            width: 44px;
            height: 44px;
            fill: #2E7D32;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <div class="profile-header-card">
            <div class="profile-avatar-large">
                <svg viewBox="0 0 24 24"><path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/></svg>
            </div>
            <div>
                <h2 style="font-size: 1.25rem; font-weight: 700; color: #111827;"><asp:Label ID="lblProfileHeading" runat="server" Text="User" /></h2>
                <div style="font-size: 0.85rem; color: var(--text-secondary);"><asp:Label ID="lblProfileRole" runat="server" Text="Plant Care Member" /></div>
            </div>
        </div>

        <asp:Label ID="lblMsg" runat="server" Visible="false" />

        <div class="form-row">
            <div class="form-group">
                <label class="form-label" for="txtFullName">Full Name</label>
                <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" />
                <asp:RequiredFieldValidator ID="rfvFullName" runat="server"
                    ControlToValidate="txtFullName"
                    ErrorMessage="Full name is required."
                    Display="Dynamic"
                    CssClass="validation-error" />
            </div>

            <div class="form-group">
                <label class="form-label" for="txtEmail">Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" />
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

        <div class="form-row">
            <div class="form-group">
                <label class="form-label" for="txtContact">Contact Number</label>
                <asp:TextBox ID="txtContact" runat="server" CssClass="form-control" />
                <asp:RequiredFieldValidator ID="rfvContact" runat="server"
                    ControlToValidate="txtContact"
                    ErrorMessage="Contact number is required."
                    Display="Dynamic"
                    CssClass="validation-error" />
            </div>

            <div class="form-group">
                <label class="form-label" for="txtLocation">Location</label>
                <asp:TextBox ID="txtLocation" runat="server" CssClass="form-control" />
            </div>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label class="form-label" for="txtRole">Account Role</label>
                <asp:TextBox ID="txtRole" runat="server" CssClass="form-control" ReadOnly="true" style="background:#F9FAFB;" />
            </div>

            <div class="form-group">
                <label class="form-label" for="txtOrg">Organization (Optional)</label>
                <asp:TextBox ID="txtOrg" runat="server" CssClass="form-control" />
            </div>
        </div>

        <div style="display: flex; gap: 14px; margin-top: 20px; flex-wrap: wrap;">
            <asp:Button ID="btnSaveProfile" runat="server" Text="Save Profile Changes" CssClass="btn-primary" OnClick="btnSaveProfile_Click" />
            <a href="Dashboard.aspx" class="btn-outline">Cancel</a>
        </div>
    </div>
</asp:Content>
