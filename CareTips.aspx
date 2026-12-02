<%@ Page Title="Care Tips" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="CareTips.aspx.cs" Inherits="Plant_care.CareTips" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Care Tips
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .tips-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
        }
        @media (max-width: 900px) {
            .tips-grid {
                grid-template-columns: 1fr;
            }
        }
        .tip-card {
            background: #FFFFFF;
            border: 1px solid var(--border-color);
            border-radius: 12px;
            padding: 24px;
            transition: all 0.2s;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .tip-card:hover {
            border-color: var(--primary-green);
            transform: translateY(-2px);
            box-shadow: 0 8px 16px rgba(0,0,0,0.04);
        }
        .tip-header {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 12px;
        }
        .tip-icon {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            background: #E8F5E9;
            color: var(--primary-green);
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }
        .tip-title {
            font-size: 1.05rem;
            font-weight: 700;
            color: #111827;
        }
        .tip-desc {
            font-size: 0.88rem;
            color: var(--text-secondary);
            line-height: 1.6;
            margin-bottom: 16px;
        }
        .tip-link {
            font-size: 0.85rem;
            font-weight: 600;
            color: var(--primary-green);
            background: none;
            border: none;
            padding: 0;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
        .tip-link:hover {
            text-decoration: underline;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="tips-grid">
        <asp:Repeater ID="rptCareTips" runat="server">
            <ItemTemplate>
                <div class="tip-card">
                    <div>
                        <div class="tip-header">
                            <div class="tip-icon">
                                <%# GetIconSvg(Eval("IconType").ToString()) %>
                            </div>
                            <div>
                                <div class="tip-title"><%# Server.HtmlEncode(Eval("Title").ToString()) %></div>
                                <span class="badge-count-pill"><%# Server.HtmlEncode(Eval("Category").ToString()) %></span>
                            </div>
                        </div>
                        <p class="tip-desc"><%# Server.HtmlEncode(Eval("Summary").ToString()) %></p>
                    </div>
                    <div>
                        <button type="button" class="tip-link"
                            data-title='<%# Server.HtmlEncode(Eval("Title").ToString()) %>'
                            data-guide='<%# Server.HtmlEncode(Eval("DetailedGuide").ToString()) %>'
                            onclick="openGuideModal(this)">
                            Read Full Guide &rarr;
                        </button>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <div id="tipGuideModal" class="modal-backdrop" style="display:none;" onclick="if(event.target===this) closeGuideModal()">
        <div class="modal-card" style="text-align:left; max-width:480px;">
            <h3 id="tgTitle" style="font-size:1.2rem; font-weight:700; color:#111827; margin-bottom:10px;"></h3>
            <p id="tgBody" style="font-size:0.92rem; color:#4B5563; line-height:1.65; margin-bottom:20px;"></p>
            <div style="text-align:right;">
                <button type="button" class="btn-primary" style="padding:8px 20px;" onclick="closeGuideModal()">Got It</button>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function openGuideModal(btn) {
            document.getElementById('tgTitle').textContent = btn.getAttribute('data-title');
            document.getElementById('tgBody').textContent = btn.getAttribute('data-guide');
            document.getElementById('tipGuideModal').style.display = 'flex';
        }
        function closeGuideModal() {
            document.getElementById('tipGuideModal').style.display = 'none';
        }
    </script>
</asp:Content>
