<%@ Page Title="Search Plants" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="SearchPlants.aspx.cs" Inherits="Plant_care.SearchPlants" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Search Plants
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div style="margin-bottom: 24px;">
        <div style="display:flex; gap:10px; max-width: 600px; flex-wrap:wrap;">
            <div style="position:relative; flex:1 1 220px; min-width:0;">
                <svg viewBox="0 0 24 24" width="18" height="18" fill="#9CA3AF" style="position:absolute; left:14px; top:13px;"><path d="M15.5 14h-.79l-.28-.27A6.471 6.471 0 0 0 16 9.5 6.5 6.5 0 1 0 9.5 16c1.61 0 3.09-.59 4.23-1.57l.27.28v.79l5 4.99L20.49 19l-4.99-5zm-6 0C7.01 14 5 11.99 5 9.5S7.01 5 9.5 5 14 7.01 14 9.5 11.99 14 9.5 14z"/></svg>
                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search your plants, catalog species, or care tips..." style="padding-left: 42px; border-radius: 24px;" />
            </div>
            <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn-primary" style="border-radius:24px; padding:0 22px;" OnClick="btnSearch_Click" />
        </div>
        <div style="margin-top: 14px; font-size: 0.85rem; color: var(--text-secondary);">
            <asp:Label ID="lblResultCount" runat="server" Text="Showing results" />
        </div>
    </div>

    <h3 style="font-size: 1.05rem; font-weight: 700; color: #111827; margin-bottom: 12px;">My Plants Collection</h3>
    <div class="plants-grid" style="margin-bottom: 28px;">
        <asp:Repeater ID="rptSearch" runat="server">
            <ItemTemplate>
                <a href='PlantDetails.aspx?id=<%# Eval("PlantId") %>' class="plant-card">
                    <img src='<%# Eval("ResolvedImage") %>' alt='<%# Server.HtmlEncode(Eval("PlantName").ToString()) %>' class="plant-card-img" onerror="this.src='image/Money_Plant.png'" />
                    <div class="plant-card-title"><%# Server.HtmlEncode(Eval("PlantName").ToString()) %></div>
                    <div class="plant-card-species"><%# Server.HtmlEncode(Eval("Description").ToString()) %></div>
                </a>
            </ItemTemplate>
        </asp:Repeater>
    </div>
    <asp:Label ID="lblNoUserPlants" runat="server" Visible="false" Text="No matching plants in your personal collection." style="display:block; color:var(--text-secondary); font-size:0.88rem; margin-bottom:24px;" />

    <h3 style="font-size: 1.05rem; font-weight: 700; color: #111827; margin-bottom: 12px;">Catalog Species</h3>
    <div class="plants-grid" style="margin-bottom: 28px;">
        <asp:Repeater ID="rptCatalogMatches" runat="server">
            <ItemTemplate>
                <a href='AddPlant.aspx?sysId=<%# Eval("SystemPlantId") %>' class="plant-card">
                    <img src='<%# Eval("ResolvedImage") %>' alt='<%# Server.HtmlEncode(Eval("CommonName").ToString()) %>' class="plant-card-img" onerror="this.src='image/Money_Plant.png'" />
                    <div class="plant-card-title"><%# Server.HtmlEncode(Eval("CommonName").ToString()) %></div>
                    <div class="plant-card-species"><%# Server.HtmlEncode(Eval("Category").ToString()) %> &bull; <%# Server.HtmlEncode(Eval("SunlightNeeds").ToString()) %></div>
                    <span class="badge-count-pill">+ Add to Collection</span>
                </a>
            </ItemTemplate>
        </asp:Repeater>
    </div>
    <asp:Label ID="lblNoCatalog" runat="server" Visible="false" Text="No matching species found in catalog." style="display:block; color:var(--text-secondary); font-size:0.88rem;" />
</asp:Content>
