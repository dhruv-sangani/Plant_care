<%@ Page Title="System Reports" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Reports.aspx.cs" Inherits="Plant_care.Reports" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    System Reports
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .reports-grid {
            display: grid;
            grid-template-columns: 1.2fr 1fr;
            gap: 24px;
        }
        @media (max-width: 900px) {
            .reports-grid {
                grid-template-columns: 1fr;
            }
        }
        .bar-value-top {
            font-size: 0.72rem;
            font-weight: 700;
            color: #374151;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div style="margin-bottom: 24px;">
        <h2 style="font-size: 1.15rem; font-weight: 700; color: #111827; margin-bottom: 16px;">Diagnostic Reports Overview</h2>

        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-info">
                    <div class="stat-label">Active Subscribers</div>
                    <div class="stat-value" style="color: #111827;"><asp:Label ID="lblActiveUsers" runat="server" Text="0" /></div>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-info">
                    <div class="stat-label">User Plants Tracked</div>
                    <div class="stat-value" style="color: var(--primary-green);"><asp:Label ID="lblUserPlants" runat="server" Text="0" /></div>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-info">
                    <div class="stat-label">Tasks Completed</div>
                    <div class="stat-value" style="color: #0284C7;"><asp:Label ID="lblCompletedTasks" runat="server" Text="0" /></div>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-info">
                    <div class="stat-label">Contact Inquiries</div>
                    <div class="stat-value" style="color: #D97706;"><asp:Label ID="lblContactCount" runat="server" Text="0" /></div>
                </div>
            </div>
        </div>
    </div>

    <div class="reports-grid">
        <!-- Chart: Reminders by Task Type -->
        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Reminders Breakdown by Task Type</h3>
            </div>
            <div class="bar-chart-container">
                <asp:Repeater ID="rptTaskBars" runat="server">
                    <ItemTemplate>
                        <div class="bar-column">
                            <span class="bar-value-top"><%# Eval("TotalCount") %></span>
                            <div class="bar" style='height: <%# Eval("BarHeightPx") %>px; width: 36px;'></div>
                            <span class="bar-label"><%# Server.HtmlEncode(Eval("TaskType").ToString()) %></span>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

        <!-- Table: User Plants by Category -->
        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Tracked User Plants by Category</h3>
            </div>
            <div class="table-container">
                <table class="custom-table">
                    <thead>
                        <tr>
                            <th>Category</th>
                            <th style="text-align:right;">Tracked Count</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptCategoryReport" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td style="font-weight:600;"><%# Server.HtmlEncode(Eval("Category").ToString()) %></td>
                                    <td style="text-align:right;"><span class="badge-count-pill"><%# Eval("PlantCount") %></span></td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>
            <asp:Label ID="lblNoPlantData" runat="server" Visible="false" Text="No user plants tracked yet." style="display:block; padding:16px; color:var(--text-secondary);" />
        </div>
    </div>
</asp:Content>
