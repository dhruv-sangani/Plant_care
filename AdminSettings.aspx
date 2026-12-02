<%@ Page Title="Admin Settings" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AdminSettings.aspx.cs" Inherits="Plant_care.AdminSettings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    System Settings
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .settings-grid {
            display: grid;
            grid-template-columns: 1.2fr 1fr;
            gap: 24px;
            align-items: start;
        }
        @media (max-width: 900px) {
            .settings-grid {
                grid-template-columns: 1fr;
            }
        }
        .toggle-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
            padding: 12px 0;
            border-bottom: 1px solid var(--border-color);
        }
        .toggle-row:last-child {
            border-bottom: none;
        }
        .quick-link-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
            padding: 12px 14px;
            border: 1px solid var(--border-color);
            border-radius: 10px;
            text-decoration: none;
            color: inherit;
            margin-bottom: 10px;
            transition: border-color 0.2s;
        }
        .quick-link-item:hover {
            border-color: var(--primary-green);
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Label ID="lblMsg" runat="server" Visible="false" />

    <div class="settings-grid">
        <!-- Left: Global System Configuration (SystemSettings Table) -->
        <div class="card">
            <div class="card-header">
                <h2 class="card-title">System Configuration</h2>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label class="form-label" for="txtAppName">Application Name</label>
                    <asp:TextBox ID="txtAppName" runat="server" CssClass="form-control" />
                </div>
                <div class="form-group">
                    <label class="form-label" for="txtSupportEmail">Support Email</label>
                    <asp:TextBox ID="txtSupportEmail" runat="server" CssClass="form-control" />
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label class="form-label" for="ddlLanguage">Default Language</label>
                    <asp:DropDownList ID="ddlLanguage" runat="server" CssClass="form-control">
                        <asp:ListItem Text="English (en)" Value="en" />
                        <asp:ListItem Text="Hindi (hi)" Value="hi" />
                        <asp:ListItem Text="Gujarati (gu)" Value="gu" />
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <label class="form-label" for="ddlTimezone">Timezone</label>
                    <asp:DropDownList ID="ddlTimezone" runat="server" CssClass="form-control">
                        <asp:ListItem Text="IST (UTC+05:30)" Value="IST" />
                        <asp:ListItem Text="UTC" Value="UTC" />
                        <asp:ListItem Text="EST (UTC-05:00)" Value="EST" />
                        <asp:ListItem Text="PST (UTC-08:00)" Value="PST" />
                    </asp:DropDownList>
                </div>
            </div>

            <div style="margin-top:8px; margin-bottom:18px;">
                <div class="toggle-row">
                    <div>
                        <div style="font-weight:600; font-size:0.9rem;">Registration Open</div>
                        <div style="font-size:0.78rem; color:var(--text-secondary);">Allow new users to create accounts via the public Register page.</div>
                    </div>
                    <asp:CheckBox ID="chkRegOpen" runat="server" />
                </div>

                <div class="toggle-row">
                    <div>
                        <div style="font-weight:600; font-size:0.9rem;">Water Alerts Enabled</div>
                        <div style="font-size:0.78rem; color:var(--text-secondary);">Enable automated watering alert notifications system-wide.</div>
                    </div>
                    <asp:CheckBox ID="chkWaterAlerts" runat="server" />
                </div>

                <div class="toggle-row">
                    <div>
                        <div style="font-weight:600; font-size:0.9rem;">Weather &amp; Seasonal Tips</div>
                        <div style="font-size:0.78rem; color:var(--text-secondary);">Show seasonal plant care tips on user dashboards.</div>
                    </div>
                    <asp:CheckBox ID="chkWeatherTips" runat="server" />
                </div>

                <div class="toggle-row">
                    <div>
                        <div style="font-weight:600; font-size:0.9rem; color:var(--warning);">Maintenance Mode</div>
                        <div style="font-size:0.78rem; color:var(--text-secondary);">Displays a maintenance notice banner across public and user pages.</div>
                    </div>
                    <asp:CheckBox ID="chkMaintenanceMode" runat="server" />
                </div>
            </div>

            <asp:Button ID="btnSaveSettings" runat="server" Text="Save System Settings" CssClass="btn-primary" OnClick="btnSaveSettings_Click" CausesValidation="false" />
        </div>

        <!-- Right: Admin Password & Quick Tools -->
        <div>
            <div class="card">
                <div class="card-header">
                    <h2 class="card-title">Change Admin Password</h2>
                </div>
                <div class="form-group">
                    <label class="form-label" for="txtCurAdminPwd">Current Password</label>
                    <asp:TextBox ID="txtCurAdminPwd" runat="server" TextMode="Password" CssClass="form-control" />
                </div>
                <div class="form-group">
                    <label class="form-label" for="txtNewAdminPwd">New Password</label>
                    <asp:TextBox ID="txtNewAdminPwd" runat="server" TextMode="Password" CssClass="form-control" />
                </div>
                <div class="form-group">
                    <label class="form-label" for="txtConfirmAdminPwd">Confirm New Password</label>
                    <asp:TextBox ID="txtConfirmAdminPwd" runat="server" TextMode="Password" CssClass="form-control" />
                </div>
                <asp:Button ID="btnChangeAdminPwd" runat="server" Text="Update Admin Password" CssClass="btn-primary" style="width:100%;" OnClick="btnChangeAdminPwd_Click" CausesValidation="false" />
            </div>

            <div class="card">
                <div class="card-header">
                    <h2 class="card-title">Administrative Shortcuts</h2>
                </div>
                <a href="AdminProfile.aspx" class="quick-link-item">
                    <span style="font-weight:600; font-size:0.9rem;">Admin Profile Settings</span>
                    <span style="color:var(--primary-green); font-size:0.85rem;">Open &rarr;</span>
                </a>
                <a href="AdminNotifications.aspx" class="quick-link-item">
                    <span style="font-weight:600; font-size:0.9rem;">Notifications &amp; Contact Inbox</span>
                    <span style="color:var(--primary-green); font-size:0.85rem;">View &rarr;</span>
                </a>
                <a href="Logout.aspx" class="quick-link-item" style="border-color:#FECACA; background:#FFF5F5; color:#B91C1C; margin-bottom:0;">
                    <span style="font-weight:600; font-size:0.9rem;">Sign Out of Admin Portal</span>
                    <span style="font-size:0.85rem;">Logout &rarr;</span>
                </a>
            </div>
        </div>
    </div>
</asp:Content>
