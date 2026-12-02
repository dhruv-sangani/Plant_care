<%@ Page Title="Manage Categories" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="ManageCategories.aspx.cs" Inherits="Plant_care.ManageCategories" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Manage Categories
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Label ID="lblMsg" runat="server" Visible="false" />
    <asp:HiddenField ID="hfEditCatId" runat="server" Value="" />

    <div class="card">
        <div class="card-header">
            <h2 class="card-title">Plant Categories</h2>
            <asp:Button ID="btnShowAddCat" runat="server" Text="+ Add Category" CssClass="btn-primary" style="padding: 8px 18px; font-size: 0.85rem;" OnClick="btnShowAddCat_Click" CausesValidation="false" />
        </div>

        <asp:Panel ID="pnlAddCategory" runat="server" Visible="false" style="background:#F9FAFB; border:1px solid var(--border-color); border-radius:10px; padding:16px; margin-bottom:18px;">
            <h3 style="font-size:1rem; font-weight:700; margin-bottom:12px;">
                <asp:Label ID="lblCatPanelTitle" runat="server" Text="Add New Category" />
            </h3>
            <div class="form-row">
                <div class="form-group">
                    <label class="form-label" for="txtCatName">Category Name <span style="color:var(--danger);">*</span></label>
                    <asp:TextBox ID="txtCatName" runat="server" CssClass="form-control" placeholder="e.g. Flowering Plants" />
                </div>
                <div class="form-group">
                    <label class="form-label" for="txtCatBreeds">Listed Breeds</label>
                    <asp:TextBox ID="txtCatBreeds" runat="server" CssClass="form-control" Text="10" />
                </div>
            </div>
            <div class="form-group">
                <label class="form-label" for="txtCatDesc">Description</label>
                <asp:TextBox ID="txtCatDesc" runat="server" CssClass="form-control" placeholder="Brief description of the category..." />
            </div>
            <div style="display:flex; gap:10px; flex-wrap:wrap;">
                <asp:Button ID="btnSaveCategory" runat="server" Text="Save Category" CssClass="btn-primary" OnClick="btnSaveCategory_Click" CausesValidation="false" />
                <asp:Button ID="btnCancelCategory" runat="server" Text="Cancel" CssClass="btn-outline" OnClick="btnCancelCategory_Click" CausesValidation="false" />
            </div>
        </asp:Panel>

        <div class="table-container">
            <table class="custom-table responsive-table">
                <thead>
                    <tr>
                        <th>Category Name</th>
                        <th>Description</th>
                        <th>Listed Breeds</th>
                        <th style="text-align: right;">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptCategories" runat="server" OnItemCommand="rptCategories_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td data-label="Category Name" style="font-weight: 600;"><%# Server.HtmlEncode(Eval("CategoryName").ToString()) %></td>
                                <td data-label="Description"><%# Server.HtmlEncode(Eval("Description").ToString()) %></td>
                                <td data-label="Listed Breeds"><span class="badge-count-pill"><%# Eval("ListedBreeds") %> species</span></td>
                                <td data-label="Actions">
                                    <div class="action-buttons" style="justify-content: flex-end;">
                                        <asp:LinkButton ID="lnkEditCat" runat="server" CssClass="btn-icon" ToolTip="Edit Category"
                                            CommandName="EditCategory" CommandArgument='<%# Eval("CategoryId") %>' CausesValidation="false">
                                            <svg viewBox="0 0 24 24" width="16" height="16" fill="currentColor"><path d="M3 17.25V21h3.75L17.81 9.94l-3.75-3.75L3 17.25zM20.71 7.04c.39-.39.39-1.02 0-1.41l-2.34-2.34c-.39-.39-1.02-.39-1.41 0l-1.83 1.83 3.75 3.75 1.83-1.83z"/></svg>
                                        </asp:LinkButton>
                                        <asp:LinkButton ID="lnkDeleteCat" runat="server" CssClass="btn-icon delete" ToolTip="Delete Category"
                                            CommandName="DeleteCategory" CommandArgument='<%# Eval("CategoryId") %>'
                                            OnClientClick="return confirm('Are you sure you want to delete this category?');" CausesValidation="false">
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
    </div>
</asp:Content>
