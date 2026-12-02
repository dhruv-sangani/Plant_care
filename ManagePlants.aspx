<%@ Page Title="Manage Plants" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="ManagePlants.aspx.cs" Inherits="Plant_care.ManagePlants" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Manage Plants
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Label ID="lblMsg" runat="server" Visible="false" />

    <div class="card">
        <div class="card-header" style="flex-wrap:wrap; gap:12px;">
            <h2 class="card-title">System Plant Directory</h2>
            <div style="display:flex; gap:10px; align-items:center; flex-wrap:wrap; flex:1 1 auto; justify-content:flex-end;">
                <asp:TextBox ID="txtSearchPlant" runat="server" CssClass="form-control" placeholder="Search plants or category..." style="flex:1 1 200px; max-width:260px; height:38px;" />
                <asp:Button ID="btnSearchPlant" runat="server" Text="Search" CssClass="btn-outline" style="padding:7px 16px; font-size:0.84rem;" OnClick="btnSearchPlant_Click" CausesValidation="false" />
                <a href="AdminAddPlant.aspx" class="btn-primary" style="padding: 8px 18px; font-size: 0.85rem; text-decoration: none; display: inline-flex; align-items: center; gap: 6px; white-space: nowrap;">
                    + Add System Plant
                </a>
            </div>
        </div>

        <div class="table-container">
            <table class="custom-table responsive-table">
                <thead>
                    <tr>
                        <th>Plant</th>
                        <th>Category</th>
                        <th>Watering</th>
                        <th>Sunlight</th>
                        <th>Optimal Temp</th>
                        <th style="text-align: right;">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptSystemPlants" runat="server" OnItemCommand="rptSystemPlants_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td data-label="Plant">
                                    <div style="display:flex; align-items:center; gap:10px; text-align:left;">
                                        <img src='<%# Eval("ResolvedImage") %>' alt='<%# Server.HtmlEncode(Eval("CommonName").ToString()) %>' style="width:38px; height:38px; object-fit:contain; border-radius:6px; border:1px solid #E5E7EB; background:#F9FAFB; flex-shrink:0;" onerror="this.src='image/Money_Plant.png'" />
                                        <div>
                                            <div style="font-weight: 600; color:#111827;"><%# Server.HtmlEncode(Eval("CommonName").ToString()) %></div>
                                            <div style="font-size:0.75rem; color:var(--text-secondary); font-style:italic;"><%# Server.HtmlEncode(Eval("BotanicalName").ToString()) %></div>
                                        </div>
                                    </div>
                                </td>
                                <td data-label="Category"><span class="badge-count-pill"><%# Server.HtmlEncode(Eval("Category").ToString()) %></span></td>
                                <td data-label="Watering"><%# Server.HtmlEncode(Eval("WateringSchedule").ToString()) %></td>
                                <td data-label="Sunlight"><%# Server.HtmlEncode(Eval("SunlightNeeds").ToString()) %></td>
                                <td data-label="Optimal Temp"><%# Server.HtmlEncode(Eval("OptimalTemp").ToString()) %></td>
                                <td data-label="Actions">
                                    <div class="action-buttons" style="justify-content: flex-end;">
                                        <a href='AdminAddPlant.aspx?id=<%# Eval("SystemPlantId") %>' class="btn-icon" title="Edit Plant">
                                            <svg viewBox="0 0 24 24" width="16" height="16" fill="currentColor"><path d="M3 17.25V21h3.75L17.81 9.94l-3.75-3.75L3 17.25zM20.71 7.04c.39-.39.39-1.02 0-1.41l-2.34-2.34c-.39-.39-1.02-.39-1.41 0l-1.83 1.83 3.75 3.75 1.83-1.83z"/></svg>
                                        </a>
                                        <asp:LinkButton ID="lnkDeletePlant" runat="server" CssClass="btn-icon delete" ToolTip="Delete Plant"
                                            CommandName="DeletePlant" CommandArgument='<%# Eval("SystemPlantId") %>'
                                            OnClientClick="return confirm('Are you sure you want to remove this plant from the system directory?');" CausesValidation="false">
                                            <svg viewBox="0 0 24 24" width="16" height="16" fill="currentColor"><path d="M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z"/></svg>
                                        </asp:LinkButton>
                                    </div>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
        <asp:Label ID="lblEmpty" runat="server" Visible="false" Text="No system plants matched your search." style="display:block; text-align:center; padding:24px; color:var(--text-secondary);" />
    </div>
</asp:Content>
