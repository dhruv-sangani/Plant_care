<%@ Page Title="Notifications" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="Notifications.aspx.cs" Inherits="Plant_care.Notifications" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Notifications
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .notification-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 18px 20px;
            border-bottom: 1px solid var(--border-color);
            transition: background 0.15s;
            gap: 14px;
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
            gap: 16px;
            min-width: 0;
            flex: 1 1 220px;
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
            font-size: 0.8rem;
            color: var(--text-secondary);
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

    <div class="card" style="padding: 10px 0;">
        <div style="padding: 16px 24px; border-bottom: 1px solid var(--border-color); display:flex; align-items:center; justify-content:space-between; flex-wrap:wrap; gap:10px;">
            <h2 style="font-size: 1.15rem; font-weight: 700; color: #111827;">Recent Notifications</h2>
            <asp:Button ID="btnMarkAllRead" runat="server" Text="Mark All Read" CssClass="btn-outline" style="padding:6px 14px; font-size:0.82rem;" OnClick="btnMarkAllRead_Click" CausesValidation="false" />
        </div>

        <asp:Repeater ID="rptNotifications" runat="server" OnItemCommand="rptNotifications_ItemCommand">
            <ItemTemplate>
                <div class='<%# Convert.ToBoolean(Eval("IsRead")) ? "notification-item" : "notification-item unread" %>'>
                    <div class="notif-left">
                        <div class="notif-icon-box">
                            <svg viewBox="0 0 24 24" width="20" height="20" fill="currentColor"><path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"/></svg>
                        </div>
                        <div>
                            <div class="notif-title"><%# Server.HtmlEncode(Eval("Title").ToString()) %></div>
                            <div class="notif-desc"><%# Server.HtmlEncode(Eval("Description").ToString()) %></div>
                        </div>
                    </div>
                    <div style="display:flex; align-items:center; gap:12px;">
                        <div class="notif-time"><%# Convert.ToDateTime(Eval("CreatedAt")).ToString("MMM dd, hh:mm tt") %></div>
                        <asp:LinkButton ID="lnkDeleteNotif" runat="server" CssClass="btn-icon delete" ToolTip="Dismiss"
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
