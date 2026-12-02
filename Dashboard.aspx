<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Plant_care.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Dashboard
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .dashboard-layout {
            display: grid;
            grid-template-columns: 1.15fr 1fr;
            gap: 18px;
            align-items: start;
        }
        @media (max-width: 992px) {
            .dashboard-layout {
                grid-template-columns: 1fr;
            }
        }
        .reminder-item {
            background: #F9FAFB;
            border: 1px solid var(--border-color);
            border-radius: 8px;
            padding: 10px 14px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 8px;
        }
        .reminder-info {
            display: flex;
            align-items: center;
            gap: 10px;
            min-width: 0;
            flex: 1 1 180px;
        }
        .reminder-icon {
            width: 32px;
            height: 32px;
            border-radius: 6px;
            background: #E8F5E9;
            color: var(--primary-green);
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }
        .reminder-icon svg {
            width: 16px;
            height: 16px;
        }
        .btn-action-small {
            background: var(--primary-green);
            color: #FFFFFF;
            border: none;
            padding: 6px 14px;
            border-radius: 6px;
            font-size: 0.78rem;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            white-space: nowrap;
        }
        .btn-action-small:hover {
            background: var(--primary-hover);
        }
        .mini-plants-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
        }
        @media (max-width: 520px) {
            .mini-plants-grid {
                grid-template-columns: 1fr;
            }
        }
        .mini-plant-card {
            background: #F9FAFB;
            border: 1px solid var(--border-color);
            border-radius: 8px;
            padding: 10px 8px;
            text-align: center;
            text-decoration: none;
            color: inherit;
            transition: all 0.15s;
        }
        .mini-plant-card:hover {
            border-color: var(--primary-green);
            background: #FFFFFF;
        }
        .mini-plant-card .mini-plant-img {
            width: 50px;
            height: 50px;
            object-fit: contain;
            margin: 0 auto 6px auto;
            display: block;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Label ID="lblMsg" runat="server" Visible="false" />

    <!-- Stat Cards -->
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-icon green">
                <svg viewBox="0 0 24 24" width="22" height="22" fill="currentColor"><path d="M12 2C8 6 4 10 4 15a8 8 0 0 0 16 0c0-5-4-9-8-13z"/></svg>
            </div>
            <div class="stat-info">
                <div class="stat-label">Total Plants</div>
                <div class="stat-value"><asp:Label ID="lblTotalPlants" runat="server" Text="0" /></div>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-icon blue">
                <svg viewBox="0 0 24 24" width="22" height="22" fill="currentColor"><path d="M19 3h-1V1h-2v2H8V1H6v2H5c-1.11 0-1.99.9-1.99 2L3 19c0 1.1.89 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm0 16H5V8h14v11z"/></svg>
            </div>
            <div class="stat-info">
                <div class="stat-label">Pending Reminders</div>
                <div class="stat-value"><asp:Label ID="lblRemindersCount" runat="server" Text="0" /></div>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-icon yellow">
                <svg viewBox="0 0 24 24" width="22" height="22" fill="currentColor"><path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm1 15h-2v-6h2v6zm0-8h-2V7h2v2z"/></svg>
            </div>
            <div class="stat-info">
                <div class="stat-label">Care Tips</div>
                <div class="stat-value"><asp:Label ID="lblCareTipsCount" runat="server" Text="0" /></div>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-icon purple">
                <svg viewBox="0 0 24 24" width="22" height="22" fill="currentColor"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z"/></svg>
            </div>
            <div class="stat-info">
                <div class="stat-label">Tasks Complete</div>
                <div class="stat-value"><asp:Label ID="lblTasksDone" runat="server" Text="0" /></div>
            </div>
        </div>
    </div>

    <!-- Main Dashboard Row -->
    <div class="dashboard-layout">
        <!-- Upcoming / Today's Reminders -->
        <div class="card">
            <div class="card-header">
                <h2 class="card-title">Upcoming Reminders</h2>
                <a href="Reminders.aspx" style="color: var(--primary-green); font-size: 0.85rem; font-weight:600; text-decoration:none;">View All</a>
            </div>

            <asp:Repeater ID="rptReminders" runat="server" OnItemCommand="rptReminders_ItemCommand">
                <ItemTemplate>
                    <div class="reminder-item">
                        <div class="reminder-info">
                            <div class="reminder-icon">
                                <svg viewBox="0 0 24 24" width="20" height="20" fill="#0284C7"><path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"/></svg>
                            </div>
                            <div>
                                <div style="font-weight: 600; color: #111827; font-size: 0.9rem;"><%# Server.HtmlEncode(Eval("Title").ToString()) %></div>
                                <div style="font-size: 0.78rem; color: var(--text-secondary);">
                                    <%# Convert.ToDateTime(Eval("ReminderDate")).ToString("MMM dd") %> at <%# Server.HtmlEncode(Eval("ReminderTime").ToString()) %> &bull; <%# Server.HtmlEncode(Eval("TaskType").ToString()) %>
                                </div>
                            </div>
                        </div>
                        <asp:Button ID="btnDone" runat="server" Text='<%# "Complete " + Server.HtmlEncode(Eval("TaskType").ToString()) %>' CommandName="Complete" CommandArgument='<%# Eval("ReminderId") %>' CssClass="btn-action-small" CausesValidation="false" />
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            <asp:Label ID="lblNoReminders" runat="server" Visible="false" Text="No pending reminders! You are all caught up." style="display:block; color:var(--text-secondary); font-size:0.88rem; padding:12px 0;" />
        </div>

        <!-- My Plants Overview -->
        <div class="card">
            <div class="card-header">
                <h2 class="card-title">My Plants Overview</h2>
                <a href="MyPlants.aspx" style="color: var(--primary-green); font-size: 0.85rem; font-weight:600; text-decoration:none;">View All</a>
            </div>

            <div class="mini-plants-grid">
                <asp:Repeater ID="rptPlants" runat="server">
                    <ItemTemplate>
                        <a href='PlantDetails.aspx?id=<%# Eval("PlantId") %>' class="mini-plant-card">
                            <img src='<%# Eval("ResolvedImage") %>' alt='<%# Server.HtmlEncode(Eval("PlantName").ToString()) %>' class="mini-plant-img" onerror="this.src='image/Money_Plant.png'" />
                            <div style="font-weight:600; font-size:0.85rem; color:#111827;"><%# Server.HtmlEncode(Eval("PlantName").ToString()) %></div>
                            <div style="font-size:0.75rem; color:var(--text-secondary);"><%# Server.HtmlEncode(Eval("HealthStatus").ToString()) %> &bull; <%# Server.HtmlEncode(Eval("Category").ToString()) %></div>
                        </a>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
            <asp:Label ID="lblNoPlants" runat="server" Visible="false" style="display:block; color:var(--text-secondary); font-size:0.88rem; padding:12px 0;">
                No plants added yet. <a href="AddPlant.aspx" style="color:var(--primary-green); font-weight:600;">Add your first plant</a>!
            </asp:Label>
        </div>
    </div>
</asp:Content>
