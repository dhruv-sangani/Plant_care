<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="Plant_care.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Admin Dashboard
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .charts-row {
            display: grid;
            grid-template-columns: 1.2fr 1fr;
            gap: 24px;
        }
        @media (max-width: 900px) {
            .charts-row {
                grid-template-columns: 1fr;
            }
        }
        .chart-legend {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 14px;
            margin-top: 18px;
            font-size: 0.78rem;
            color: var(--text-secondary);
        }
        .legend-indicator {
            width: 10px;
            height: 10px;
            border-radius: 2px;
            display: inline-block;
            margin-right: 5px;
        }
        .bar-value-top {
            font-size: 0.72rem;
            font-weight: 700;
            color: #374151;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Stat Cards -->
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-icon green">
                <svg viewBox="0 0 24 24" width="22" height="22" fill="currentColor"><path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/></svg>
            </div>
            <div class="stat-info">
                <div class="stat-label">Total Users</div>
                <div class="stat-value"><asp:Label ID="lblTotalUsers" runat="server" Text="0" /></div>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-icon blue">
                <svg viewBox="0 0 24 24" width="22" height="22" fill="currentColor"><path d="M12 2C8 6 4 10 4 15a8 8 0 0 0 16 0c0-5-4-9-8-13z"/></svg>
            </div>
            <div class="stat-info">
                <div class="stat-label">Catalog Plants</div>
                <div class="stat-value"><asp:Label ID="lblTotalPlants" runat="server" Text="0" /></div>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-icon yellow">
                <svg viewBox="0 0 24 24" width="22" height="22" fill="currentColor"><path d="M19 3H5c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm-7 14l-5-5 1.41-1.41L12 14.17l7.59-7.59L21 8l-9 9z"/></svg>
            </div>
            <div class="stat-info">
                <div class="stat-label">Categories</div>
                <div class="stat-value"><asp:Label ID="lblTotalCategories" runat="server" Text="0" /></div>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-icon purple">
                <svg viewBox="0 0 24 24" width="22" height="22" fill="currentColor"><path d="M19 3h-1V1h-2v2H8V1H6v2H5c-1.11 0-1.99.9-1.99 2L3 19c0 1.1.89 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm0 16H5V8h14v11z"/></svg>
            </div>
            <div class="stat-info">
                <div class="stat-label">Total Reminders</div>
                <div class="stat-value"><asp:Label ID="lblTotalReminders" runat="server" Text="0" /></div>
            </div>
        </div>
    </div>

    <!-- Charts Row -->
    <div class="charts-row">
        <!-- Database Platform Overview Bar Chart -->
        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Platform Records Overview</h3>
            </div>
            <div class="bar-chart-container">
                <asp:Repeater ID="rptOverviewBars" runat="server">
                    <ItemTemplate>
                        <div class="bar-column">
                            <span class="bar-value-top"><%# Eval("CountValue") %></span>
                            <div class="bar" style='height: <%# Eval("BarHeightPx") %>px; width: 32px;'></div>
                            <span class="bar-label"><%# Server.HtmlEncode(Eval("MetricLabel").ToString()) %></span>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

        <!-- Plants by Category Donut Chart -->
        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Catalog Plants by Category</h3>
            </div>
            <div class="donut-chart-box" id="donutBox" runat="server">
                <div class="donut-inner">
                    <span style="font-size: 1.3rem; font-weight: 800; color: #111827;"><asp:Label ID="lblDonutTotal" runat="server" Text="0" /></span>
                    <span style="font-size: 0.7rem; color: var(--text-secondary);">Total Plants</span>
                </div>
            </div>
            <div class="chart-legend">
                <asp:Literal ID="litCategoryLegend" runat="server" />
            </div>
        </div>
    </div>
</asp:Content>
