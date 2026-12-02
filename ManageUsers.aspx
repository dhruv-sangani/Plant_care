<%@ Page Title="Manage Users" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="ManageUsers.aspx.cs" Inherits="Plant_care.ManageUsers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Manage Users
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Label ID="lblMsg" runat="server" Visible="false" />

    <div class="card">
        <div class="card-header" style="flex-wrap:wrap; gap:12px;">
            <h2 class="card-title">Users Directory</h2>
            <div style="display:flex; gap:10px; align-items:center; flex-wrap:wrap; flex:1 1 auto; justify-content:flex-end;">
                <asp:TextBox ID="txtSearchUser" runat="server" CssClass="form-control" placeholder="Search name or email..." style="flex:1 1 200px; max-width:260px; height:38px;" />
                <asp:Button ID="btnSearchUser" runat="server" Text="Search" CssClass="btn-outline" style="padding:7px 16px; font-size:0.84rem;" OnClick="btnSearchUser_Click" CausesValidation="false" />
                <a href="AddUser.aspx" class="btn-primary" style="padding: 8px 18px; font-size: 0.85rem; text-decoration: none; display: inline-flex; align-items: center; gap: 6px; white-space: nowrap;">
                    + Add New User
                </a>
            </div>
        </div>

        <div class="table-container">
            <table class="custom-table responsive-table" id="usersTable">
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Role</th>
                        <th>Registered</th>
                        <th>Status</th>
                        <th style="text-align: right;">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptUsers" runat="server" OnItemCommand="rptUsers_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td data-label="Name" style="font-weight: 600;"><%# Server.HtmlEncode(Eval("FullName").ToString()) %></td>
                                <td data-label="Email"><%# Server.HtmlEncode(Eval("Email").ToString()) %></td>
                                <td data-label="Role"><%# Server.HtmlEncode(Eval("Role").ToString()) %></td>
                                <td data-label="Registered"><%# Convert.ToDateTime(Eval("CreatedAt")).ToString("MMM dd, yyyy") %></td>
                                <td data-label="Status">
                                    <span class='<%# GetStatusClass(Eval("Status").ToString()) %>'>
                                        <%# Server.HtmlEncode(Eval("Status").ToString()) %>
                                    </span>
                                </td>
                                <td data-label="Actions">
                                    <div class="action-buttons" style="justify-content: flex-end;">
                                        <a href='AddUser.aspx?id=<%# Eval("UserId") %>' class="btn-icon" title="Edit User">
                                            <svg viewBox="0 0 24 24" width="16" height="16" fill="currentColor"><path d="M3 17.25V21h3.75L17.81 9.94l-3.75-3.75L3 17.25zM20.71 7.04c.39-.39.39-1.02 0-1.41l-2.34-2.34c-.39-.39-1.02-.39-1.41 0l-1.83 1.83 3.75 3.75 1.83-1.83z"/></svg>
                                        </a>
                                        <asp:LinkButton ID="lnkToggleStatus" runat="server" CssClass="btn-icon" ToolTip="Toggle Active/Suspended"
                                            CommandName="ToggleStatus" CommandArgument='<%# Eval("UserId") %>' CausesValidation="false">
                                            <svg viewBox="0 0 24 24" width="16" height="16" fill="currentColor"><path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm0 18c-4.41 0-8-3.59-8-8s3.59-8 8-8 8 3.59 8 8-3.59 8-8 8zm-1-13h2v6h-2zm0 8h2v2h-2z"/></svg>
                                        </asp:LinkButton>
                                        <asp:LinkButton ID="lnkDeleteUser" runat="server" CssClass="btn-icon delete" ToolTip="Delete User"
                                            CommandName="DeleteUser" CommandArgument='<%# Eval("UserId") %>'
                                            OnClientClick="return confirm('Are you sure you want to delete this user from the database?');" CausesValidation="false">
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
        <asp:Label ID="lblEmpty" runat="server" Visible="false" Text="No users matched your search." style="display:block; text-align:center; padding:24px; color:var(--text-secondary);" />
    </div>
</asp:Content>
