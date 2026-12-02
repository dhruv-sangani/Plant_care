<%@ Page Title="Admin Notifications & Inbox" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AdminNotifications.aspx.cs" Inherits="Plant_care.AdminNotifications" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Inbox &amp; Notifications
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .notification-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 16px 20px;
            border-bottom: 1px solid var(--border-color);
            transition: background 0.15s;
            gap: 16px;
            flex-wrap: wrap;
        }
        .notification-item:last-child {
            border-bottom: none;
        }
        .notification-item:hover {
            background: #F9FAFB;
        }
        .notification-item.unread {
            background: #F0FDF4;
        }
        .notif-left {
            display: flex;
            align-items: center;
            gap: 14px;
            flex: 1 1 220px;
            min-width: 0;
        }
        .notif-left > div:last-child {
            min-width: 0;
            overflow-wrap: anywhere;
        }
        .notif-icon-box {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #DCFCE7;
            color: #16A34A;
            flex-shrink: 0;
        }
        .notif-title {
            font-size: 0.95rem;
            font-weight: 600;
            color: #111827;
            margin-bottom: 3px;
        }
        .notif-desc {
            font-size: 0.82rem;
            color: var(--text-secondary);
            line-height: 1.45;
        }
        .notif-time {
            font-size: 0.78rem;
            color: var(--text-muted);
            white-space: nowrap;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Label ID="lblMsg" runat="server" Visible="false" />

    <!-- Customer Contact Messages -->
    <div class="card" style="padding: 10px 0; margin-bottom: 24px;">
        <div style="padding: 16px 24px; border-bottom: 1px solid var(--border-color); display: flex; align-items: center; justify-content: space-between; flex-wrap:wrap; gap:10px;">
            <h2 style="font-size: 1.15rem; font-weight: 700; color: #111827;">Customer Contact Inquiries</h2>
            <a href="AdminDashboard.aspx" class="btn-outline" style="padding: 6px 14px; font-size: 0.82rem; text-decoration: none;">Back to Dashboard</a>
        </div>

        <asp:Repeater ID="rptMessages" runat="server" OnItemCommand="rptMessages_ItemCommand">
            <ItemTemplate>
                <div class='<%# Convert.ToBoolean(Eval("IsRead")) ? "notification-item" : "notification-item unread" %>'>
                    <div class="notif-left">
                        <div class="notif-icon-box" style="background:#E0F2FE; color:#0284C7;">
                            <svg viewBox="0 0 24 24" width="20" height="20" fill="currentColor"><path d="M20 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 4l-8 5-8-5V6l8 5 8-5v2z"/></svg>
                        </div>
                        <div>
                            <div class="notif-title">
                                <%# Server.HtmlEncode(Eval("Subject").ToString()) %>
                                <span style="font-weight:400; font-size:0.82rem; color:var(--text-secondary);">
                                    &mdash; <%# Server.HtmlEncode(Eval("SenderName").ToString()) %> (<%# Server.HtmlEncode(Eval("SenderEmail").ToString()) %>)
                                </span>
                            </div>
                            <div class="notif-desc"><%# Server.HtmlEncode(Eval("MessageText").ToString()) %></div>
                        </div>
                    </div>
                    <div style="display:flex; align-items:center; gap:10px;">
                        <div class="notif-time"><%# Convert.ToDateTime(Eval("SentAt")).ToString("MMM dd, hh:mm tt") %></div>
                        <asp:Button ID="btnMarkReadMsg" runat="server" Text="Mark Read" CommandName="MarkReadMsg" CommandArgument='<%# Eval("MessageId") %>'
                            Visible='<%# !Convert.ToBoolean(Eval("IsRead")) %>' CssClass="btn-outline" style="padding:4px 10px; font-size:0.76rem;" CausesValidation="false" />
                        <asp:LinkButton ID="lnkDeleteMsg" runat="server" CssClass="btn-icon delete" ToolTip="Delete Inquiry"
                            CommandName="DeleteMsg" CommandArgument='<%# Eval("MessageId") %>'
                            OnClientClick="return confirm('Delete this contact message?');" CausesValidation="false">
                            <svg viewBox="0 0 24 24" width="15" height="15" fill="currentColor"><path d="M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z"/></svg>
                        </asp:LinkButton>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
        <asp:Label ID="lblNoMessages" runat="server" Visible="false" Text="No contact form submissions yet." style="display:block; padding:24px; color:var(--text-secondary);" />
    </div>

    <!-- System & User Activity Notifications -->
    <div class="card" style="padding: 10px 0;">
        <div style="padding: 16px 24px; border-bottom: 1px solid var(--border-color); display: flex; align-items: center; justify-content: space-between; flex-wrap:wrap; gap:10px;">
            <h2 style="font-size: 1.15rem; font-weight: 700; color: #111827;">System &amp; User Activity Logs</h2>
            <asp:Button ID="btnMarkAllNotifsRead" runat="server" Text="Mark All Read" CssClass="btn-outline" style="padding: 6px 14px; font-size: 0.82rem;" OnClick="btnMarkAllNotifsRead_Click" CausesValidation="false" />
        </div>

        <asp:Repeater ID="rptNotifications" runat="server" OnItemCommand="rptNotifications_ItemCommand">
            <ItemTemplate>
                <div class='<%# Convert.ToBoolean(Eval("IsRead")) ? "notification-item" : "notification-item unread" %>'>
                    <div class="notif-left">
                        <div class="notif-icon-box">
                            <svg viewBox="0 0 24 24" width="20" height="20" fill="currentColor"><path d="M12 22c1.1 0 2-.9 2-2h-4c0 1.1.89 2 2 2zm6-6v-5c0-3.07-1.64-5.64-4.5-6.32V4c0-.83-.67-1.5-1.5-1.5s-1.5.67-1.5 1.5v.68C7.63 5.36 6 7.92 6 11v5l-2 2v1h16v-1l-2-2z"/></svg>
                        </div>
                        <div>
                            <div class="notif-title"><%# Server.HtmlEncode(Eval("Title").ToString()) %></div>
                            <div class="notif-desc">
                                <%# Server.HtmlEncode(Eval("Description").ToString()) %>
                                <%# string.IsNullOrEmpty(Eval("UserName").ToString()) ? "" : " &bull; <strong>" + Server.HtmlEncode(Eval("UserName").ToString()) + "</strong>" %>
                            </div>
                        </div>
                    </div>
                    <div style="display:flex; align-items:center; gap:10px;">
                        <div class="notif-time"><%# Convert.ToDateTime(Eval("CreatedAt")).ToString("MMM dd, hh:mm tt") %></div>
                        <asp:LinkButton ID="lnkDeleteNotif" runat="server" CssClass="btn-icon delete" ToolTip="Delete Log"
                            CommandName="DeleteNotif" CommandArgument='<%# Eval("NotificationId") %>' CausesValidation="false">
                            <svg viewBox="0 0 24 24" width="15" height="15" fill="currentColor"><path d="M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z"/></svg>
                        </asp:LinkButton>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
        <asp:Label ID="lblNoNotif" runat="server" Visible="false" Text="No notifications yet." style="display:block; padding:24px; color:var(--text-secondary);" />
    </div>
</asp:Content>
