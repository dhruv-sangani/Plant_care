<%@ Page Title="Settings" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="Settings.aspx.cs" Inherits="Plant_care.Settings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Settings
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .settings-list {
            display: flex;
            flex-direction: column;
            gap: 14px;
        }
        .settings-item {
            background: #FFFFFF;
            border: 1px solid var(--border-color);
            border-radius: 12px;
            padding: 18px 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 14px 18px;
            cursor: pointer;
            transition: all 0.2s;
            text-decoration: none;
            color: inherit;
        }
        @media (max-width: 600px) {
            .settings-item {
                padding: 16px;
            }
            .settings-panel {
                padding: 16px;
            }
        }
        .settings-item:hover {
            border-color: var(--primary-green);
            transform: translateX(3px);
        }
        .settings-item.danger-item {
            background: #FFF5F5;
            border-color: #FED7D7;
        }
        .settings-item.danger-item:hover {
            border-color: var(--danger);
        }
        .settings-icon {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            background: #F3F4F6;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #4B5563;
            flex-shrink: 0;
        }
        .danger-item .settings-icon {
            background: #FEE2E2;
            color: var(--danger);
        }
        .settings-panel {
            background: #FFFFFF;
            border: 1px solid var(--border-color);
            border-radius: 12px;
            padding: 22px 24px;
            margin-top: 10px;
        }
        .pref-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
            padding: 10px 0;
            border-bottom: 1px solid var(--border-color);
        }
        .pref-row:last-child {
            border-bottom: none;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div style="max-width: 900px;">
        <asp:Label ID="lblMsg" runat="server" Visible="false" />

        <h2 style="font-size: 1.15rem; font-weight: 700; color: #111827; margin-bottom: 20px;">App Configurations</h2>

        <div class="settings-list">
            <!-- 1. Account Information -->
            <a href="Profile.aspx" class="settings-item">
                <div style="display:flex; align-items:center; gap:18px;">
                    <div class="settings-icon">
                        <svg viewBox="0 0 24 24" width="20" height="20" fill="currentColor"><path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/></svg>
                    </div>
                    <div>
                        <div style="font-weight: 600; color: #111827; font-size: 0.95rem;">Account Information</div>
                        <div style="font-size: 0.8rem; color: var(--text-secondary);">Modify email settings, name, contact and location options.</div>
                    </div>
                </div>
                <span style="color:var(--primary-green); font-size:0.85rem; font-weight:600;">Edit Profile &rarr;</span>
            </a>

            <!-- 2. Security & Password -->
            <asp:LinkButton ID="lnkTogglePassword" runat="server" CssClass="settings-item" OnClick="lnkTogglePassword_Click" CausesValidation="false">
                <div style="display:flex; align-items:center; gap:18px;">
                    <div class="settings-icon">
                        <svg viewBox="0 0 24 24" width="20" height="20" fill="currentColor"><path d="M18 8h-1V6c0-2.76-2.24-5-5-5S7 3.24 7 6v2H6c-1.1 0-2 .9-2 2v10c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V10c0-1.1-.9-2-2-2zm-6 9c-1.1 0-2-.9-2-2s.9-2 2-2 2 .9 2 2-.9 2-2 2zm3.1-9H8.9V6c0-1.71 1.39-3.1 3.1-3.1 1.71 0 3.1 1.39 3.1 3.1v2z"/></svg>
                    </div>
                    <div>
                        <div style="font-weight: 600; color: #111827; font-size: 0.95rem;">Security &amp; Password</div>
                        <div style="font-size: 0.8rem; color: var(--text-secondary);">Update your account password securely.</div>
                    </div>
                </div>
                <span style="color:var(--primary-green); font-size:0.85rem; font-weight:600;">Change Password</span>
            </asp:LinkButton>

            <asp:Panel ID="pnlChangePassword" runat="server" Visible="false" CssClass="settings-panel">
                <h3 style="font-size:1rem; font-weight:700; margin-bottom:14px;">Change Password</h3>
                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label" for="txtCurrentPwd">Current Password</label>
                        <asp:TextBox ID="txtCurrentPwd" runat="server" TextMode="Password" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label" for="txtNewPwd">New Password</label>
                        <asp:TextBox ID="txtNewPwd" runat="server" TextMode="Password" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label" for="txtConfirmPwd">Confirm New Password</label>
                        <asp:TextBox ID="txtConfirmPwd" runat="server" TextMode="Password" CssClass="form-control" />
                    </div>
                </div>
                <div style="display:flex; gap:10px; flex-wrap:wrap;">
                    <asp:Button ID="btnUpdatePassword" runat="server" Text="Save New Password" CssClass="btn-primary" OnClick="btnUpdatePassword_Click" CausesValidation="false" />
                    <asp:Button ID="btnCancelPassword" runat="server" Text="Cancel" CssClass="btn-outline" OnClick="btnCancelPanels_Click" CausesValidation="false" />
                </div>
            </asp:Panel>

            <!-- 3. Notification Preferences -->
            <asp:LinkButton ID="lnkTogglePrefs" runat="server" CssClass="settings-item" OnClick="lnkTogglePrefs_Click" CausesValidation="false">
                <div style="display:flex; align-items:center; gap:18px;">
                    <div class="settings-icon">
                        <svg viewBox="0 0 24 24" width="20" height="20" fill="currentColor"><path d="M12 22c1.1 0 2-.9 2-2h-4c0 1.1.89 2 2 2zm6-6v-5c0-3.07-1.64-5.64-4.5-6.32V4c0-.83-.67-1.5-1.5-1.5s-1.5.67-1.5 1.5v.68C7.63 5.36 6 7.92 6 11v5l-2 2v1h16v-1l-2-2z"/></svg>
                    </div>
                    <div>
                        <div style="font-weight: 600; color: #111827; font-size: 0.95rem;">Notification Preferences</div>
                        <div style="font-size: 0.8rem; color: var(--text-secondary);">Configure watering alerts, email notifications, and care tip reminders.</div>
                    </div>
                </div>
                <span style="color:var(--primary-green); font-size:0.85rem; font-weight:600;">Configure</span>
            </asp:LinkButton>

            <asp:Panel ID="pnlNotificationsPrefs" runat="server" Visible="false" CssClass="settings-panel">
                <h3 style="font-size:1rem; font-weight:700; margin-bottom:12px;">Notification Preferences</h3>
                <div class="pref-row">
                    <div>
                        <div style="font-weight:600; font-size:0.9rem;">Watering Schedule Alerts</div>
                        <div style="font-size:0.78rem; color:var(--text-secondary);">Receive portal reminders when plants are due for watering.</div>
                    </div>
                    <asp:CheckBox ID="chkWaterAlerts" runat="server" />
                </div>
                <div class="pref-row">
                    <div>
                        <div style="font-weight:600; font-size:0.9rem;">Email Digests</div>
                        <div style="font-size:0.78rem; color:var(--text-secondary);">Receive summary updates about account and plant changes.</div>
                    </div>
                    <asp:CheckBox ID="chkEmailAlerts" runat="server" />
                </div>
                <div class="pref-row">
                    <div>
                        <div style="font-weight:600; font-size:0.9rem;">Seasonal Care Tips</div>
                        <div style="font-size:0.78rem; color:var(--text-secondary);">Get personalized seasonal plant care recommendations.</div>
                    </div>
                    <asp:CheckBox ID="chkCareTips" runat="server" />
                </div>
                <div style="display:flex; gap:10px; margin-top:14px; flex-wrap:wrap;">
                    <asp:Button ID="btnSavePrefs" runat="server" Text="Save Preferences" CssClass="btn-primary" OnClick="btnSavePrefs_Click" CausesValidation="false" />
                    <asp:Button ID="btnCancelPrefs" runat="server" Text="Cancel" CssClass="btn-outline" OnClick="btnCancelPanels_Click" CausesValidation="false" />
                </div>
            </asp:Panel>

            <!-- 4. Delete Account -->
            <asp:LinkButton ID="lnkToggleDelete" runat="server" CssClass="settings-item danger-item" OnClick="lnkToggleDelete_Click" CausesValidation="false">
                <div style="display:flex; align-items:center; gap:18px;">
                    <div class="settings-icon">
                        <svg viewBox="0 0 24 24" width="20" height="20" fill="currentColor"><path d="M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z"/></svg>
                    </div>
                    <div>
                        <div style="font-weight: 600; color: var(--danger); font-size: 0.95rem;">Delete Account</div>
                        <div style="font-size: 0.8rem; color: #B91C1C;">Permanently remove this user profile and all linked plants and reminders from the database.</div>
                    </div>
                </div>
                <span style="color:var(--danger); font-size:0.85rem; font-weight:600;">Remove</span>
            </asp:LinkButton>

            <asp:Panel ID="pnlDeleteAccount" runat="server" Visible="false" CssClass="settings-panel" style="border-color:#FECACA; background:#FFF5F5;">
                <h3 style="font-size:1rem; font-weight:700; color:var(--danger); margin-bottom:8px;">Confirm Permanent Account Deletion</h3>
                <p style="font-size:0.85rem; color:#7F1D1D; margin-bottom:14px;">
                    Enter your current password to permanently delete your account, all your plants, reminders, and notifications.
                </p>
                <div class="form-group" style="max-width:340px;">
                    <label class="form-label" for="txtDeleteConfirmPwd">Current Password</label>
                    <asp:TextBox ID="txtDeleteConfirmPwd" runat="server" TextMode="Password" CssClass="form-control" />
                </div>
                <div style="display:flex; gap:10px; flex-wrap:wrap;">
                    <asp:Button ID="btnConfirmDeleteAccount" runat="server" Text="Permanently Delete Account" CssClass="btn-danger"
                        OnClientClick="return confirm('This action cannot be undone. Permanently delete your account?');"
                        OnClick="btnConfirmDeleteAccount_Click" CausesValidation="false" />
                    <asp:Button ID="btnCancelDelete" runat="server" Text="Cancel" CssClass="btn-outline" OnClick="btnCancelPanels_Click" CausesValidation="false" />
                </div>
            </asp:Panel>
        </div>
    </div>
</asp:Content>
