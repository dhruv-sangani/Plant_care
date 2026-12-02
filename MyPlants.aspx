<%@ Page Title="My Plants" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="MyPlants.aspx.cs" Inherits="Plant_care.MyPlants" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    My Plants
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .myplants-toolbar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 20px;
            flex-wrap: wrap;
            gap: 16px;
        }
        .plant-tabs {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }
        .plant-tab {
            padding: 8px 16px;
            border-radius: 8px;
            font-size: 0.84rem;
            font-weight: 600;
            color: var(--text-secondary);
            cursor: pointer;
            text-decoration: none;
            background: #FFFFFF;
            border: 1px solid var(--border-color);
        }
        .plant-tab.active {
            background: #E8F5E9;
            color: var(--primary-green);
            border-color: #A7F3D0;
        }
        .filter-drawer {
            background: #FFFFFF;
            border: 1px solid var(--border-color);
            border-radius: 10px;
            padding: 16px 20px;
            margin-bottom: 20px;
            display: flex;
            gap: 16px;
            flex-wrap: wrap;
            align-items: flex-end;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Label ID="lblMsg" runat="server" Visible="false" />

    <div class="myplants-toolbar">
        <div class="plant-tabs">
            <asp:LinkButton ID="lnkAll" runat="server" CssClass="plant-tab active" OnClick="FilterTab_Click" CommandArgument="All" CausesValidation="false">All (<asp:Label ID="lblAllCount" runat="server" Text="0" />)</asp:LinkButton>
            <asp:LinkButton ID="lnkIndoor" runat="server" CssClass="plant-tab" OnClick="FilterTab_Click" CommandArgument="Indoor" CausesValidation="false">Indoor (<asp:Label ID="lblIndoorCount" runat="server" Text="0" />)</asp:LinkButton>
            <asp:LinkButton ID="lnkOutdoor" runat="server" CssClass="plant-tab" OnClick="FilterTab_Click" CommandArgument="Outdoor" CausesValidation="false">Outdoor (<asp:Label ID="lblOutdoorCount" runat="server" Text="0" />)</asp:LinkButton>
            <asp:LinkButton ID="lnkSucculent" runat="server" CssClass="plant-tab" OnClick="FilterTab_Click" CommandArgument="Succulent" CausesValidation="false">Succulents (<asp:Label ID="lblSucculentCount" runat="server" Text="0" />)</asp:LinkButton>
            <asp:LinkButton ID="lnkHanging" runat="server" CssClass="plant-tab" OnClick="FilterTab_Click" CommandArgument="Hanging" CausesValidation="false">Hanging (<asp:Label ID="lblHangingCount" runat="server" Text="0" />)</asp:LinkButton>
        </div>
        <div style="display: flex; gap: 12px; align-items: center; flex-wrap: wrap;">
            <asp:Button ID="btnToggleFilter" runat="server" Text="Filter" CssClass="btn-outline" style="padding: 8px 16px; font-size: 0.85rem;" OnClick="btnToggleFilter_Click" CausesValidation="false" />
            <a href="AddPlant.aspx" class="btn-primary" style="padding: 8px 20px; font-size: 0.85rem;">
                + Add Plant
            </a>
        </div>
    </div>

    <asp:Panel ID="pnlFilters" runat="server" Visible="false" CssClass="filter-drawer">
        <div style="min-width: min(170px, 100%); flex:1;">
            <label class="form-label">Health Status</label>
            <asp:DropDownList ID="ddlHealthFilter" runat="server" CssClass="form-control">
                <asp:ListItem Text="All Statuses" Value="All" />
                <asp:ListItem Text="Healthy" Value="Healthy" />
                <asp:ListItem Text="Needs Water" Value="Needs Water" />
                <asp:ListItem Text="Critical" Value="Critical" />
            </asp:DropDownList>
        </div>
        <div style="min-width: min(170px, 100%); flex:1;">
            <label class="form-label">Sunlight Needs</label>
            <asp:DropDownList ID="ddlSunlightFilter" runat="server" CssClass="form-control">
                <asp:ListItem Text="All Sunlight Levels" Value="All" />
                <asp:ListItem Text="Low Light" Value="Low" />
                <asp:ListItem Text="Indirect Light" Value="Indirect" />
                <asp:ListItem Text="Direct Sunlight" Value="Direct" />
            </asp:DropDownList>
        </div>
        <div style="display:flex; gap:10px; flex-wrap:wrap;">
            <asp:Button ID="btnApplyFilter" runat="server" Text="Apply" CssClass="btn-primary" style="height:44px;" OnClick="btnApplyFilter_Click" CausesValidation="false" />
            <asp:Button ID="btnResetFilter" runat="server" Text="Reset" CssClass="btn-outline" style="height:44px;" OnClick="btnResetFilter_Click" CausesValidation="false" />
        </div>
    </asp:Panel>

    <!-- Plants Grid -->
    <div class="plants-grid">
        <asp:Repeater ID="rptMyPlants" runat="server">
            <ItemTemplate>
                <a href='PlantDetails.aspx?id=<%# Eval("PlantId") %>' class="plant-card">
                    <img src='<%# Eval("ResolvedImage") %>' alt='<%# Server.HtmlEncode(Eval("PlantName").ToString()) %>' class="plant-card-img" onerror="this.src='image/Money_Plant.png'" />
                    <div class="plant-card-title"><%# Server.HtmlEncode(Eval("PlantName").ToString()) %></div>
                    <div class="plant-card-species">Species: <%# Server.HtmlEncode(string.IsNullOrEmpty(Eval("BotanicalName").ToString()) ? Eval("Category").ToString() : Eval("BotanicalName").ToString()) %></div>
                    <span class='<%# GetStatusClass(Eval("HealthStatus").ToString()) %>'><%# Server.HtmlEncode(Eval("HealthStatus").ToString()) %></span>
                </a>
            </ItemTemplate>
        </asp:Repeater>
    </div>
    <asp:Label ID="lblEmpty" runat="server" Visible="false" style="display:block; text-align:center; padding:40px; color:var(--text-secondary);">
        No plants match this view. <a href="AddPlant.aspx" style="color:var(--primary-green); font-weight:600;">+ Add a new plant</a>
    </asp:Label>
</asp:Content>
