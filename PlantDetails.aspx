<%@ Page Title="Plant Details" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="PlantDetails.aspx.cs" Inherits="Plant_care.PlantDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Plant Details
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .plant-details-layout {
            display: grid;
            grid-template-columns: 1fr 1.2fr;
            gap: 32px;
        }
        @media (max-width: 900px) {
            .plant-details-layout {
                grid-template-columns: 1fr;
            }
        }
        .plant-hero-box {
            background: #FFFFFF;
            border: 1px solid var(--border-color);
            border-radius: 12px;
            padding: 24px;
            text-align: center;
        }
        .hero-img-box {
            width: 100%;
            height: 280px;
            background: #F9FAFB;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 20px;
        }
        @media (max-width: 600px) {
            .hero-img-box {
                height: 210px;
            }
        }
        .requirements-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
            margin-bottom: 24px;
        }
        @media (max-width: 520px) {
            .requirements-grid {
                grid-template-columns: 1fr;
            }
        }
        .req-card {
            background: #F9FAFB;
            border: 1px solid var(--border-color);
            border-radius: 10px;
            padding: 16px;
        }
        .req-card-label {
            font-size: 0.8rem;
            color: var(--text-secondary);
            margin-bottom: 4px;
        }
        .req-card-value {
            font-size: 1rem;
            font-weight: 700;
            color: #111827;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div style="margin-bottom: 16px;">
        <a href="MyPlants.aspx" style="color: var(--primary-green); text-decoration: none; font-size: 0.88rem; font-weight: 600;">
            &larr; Back to My Plants
        </a>
    </div>

    <asp:Label ID="lblMsg" runat="server" Visible="false" />

    <div class="plant-details-layout">
        <!-- Left: Plant Card -->
        <div class="plant-hero-box">
            <div class="hero-img-box">
                <asp:Image ID="imgPlant" runat="server" ImageUrl="image/Money_Plant.png" AlternateText="Plant" style="max-width: 220px; max-height: 240px; object-fit: contain;" />
            </div>
            <div style="display:flex; align-items:center; justify-content:space-between; flex-wrap:wrap; margin-bottom: 6px; gap:10px;">
                <h2 style="font-size: 1.4rem; font-weight: 800; color: #111827; text-align:left;"><asp:Label ID="lblPlantName" runat="server" /></h2>
                <asp:Label ID="lblStatus" runat="server" CssClass="status-badge status-active" Text="Healthy" />
            </div>
            <div style="text-align:left; font-size:0.85rem; color:var(--primary-green); font-style:italic; margin-bottom:6px;">
                <asp:Label ID="lblBotanical" runat="server" />
            </div>
            <div style="text-align:left; font-size: 0.82rem; color: var(--text-secondary);">
                Category: <asp:Label ID="lblCategory" runat="server" /> &bull; Added on <asp:Label ID="lblAddedDate" runat="server" />
            </div>
            <div style="text-align:left; font-size: 0.82rem; color: var(--text-secondary); margin-top:4px;">
                Last Watered: <strong><asp:Label ID="lblLastWatered" runat="server" Text="Not logged yet" /></strong>
            </div>
        </div>

        <!-- Right: Care Requirements & Actions -->
        <div class="card">
            <h3 style="font-size: 1.15rem; font-weight: 700; color: #111827; margin-bottom: 20px;">Care Requirements</h3>

            <div class="requirements-grid">
                <div class="req-card">
                    <div class="req-card-label">Watering Schedule</div>
                    <div class="req-card-value"><asp:Label ID="lblWatering" runat="server" /></div>
                </div>
                <div class="req-card">
                    <div class="req-card-label">Sunlight Needs</div>
                    <div class="req-card-value"><asp:Label ID="lblSunlight" runat="server" /></div>
                </div>
                <div class="req-card">
                    <div class="req-card-label">Fertilizer Schedule</div>
                    <div class="req-card-value"><asp:Label ID="lblFertilizer" runat="server" /></div>
                </div>
                <div class="req-card">
                    <div class="req-card-label">Ideal Temperature</div>
                    <div class="req-card-value"><asp:Label ID="lblOptimalTemp" runat="server" /></div>
                </div>
            </div>

            <div style="margin-bottom: 24px;">
                <h4 style="font-size: 0.95rem; font-weight: 700; color: #111827; margin-bottom: 8px;">Plant Description</h4>
                <p style="color: var(--text-secondary); font-size: 0.9rem; line-height: 1.6;">
                    <asp:Label ID="lblDescription" runat="server" />
                </p>
            </div>

            <div style="display: flex; gap: 12px; flex-wrap: wrap;">
                <asp:Button ID="btnWaterNow" runat="server" Text="Log Watered Today" CssClass="btn-primary" style="flex: 1 1 160px;" OnClick="btnWaterNow_Click" CausesValidation="false" />
                <asp:HyperLink ID="lnkEdit" runat="server" NavigateUrl="EditPlant.aspx" CssClass="btn-outline" style="flex: 1 1 140px;">Edit Details</asp:HyperLink>
                <asp:Button ID="btnDeletePlant" runat="server" Text="Delete Plant" CssClass="btn-danger" style="flex: 1 1 140px;" OnClientClick="return confirm('Are you sure you want to delete this plant from your collection?');" OnClick="btnDeletePlant_Click" CausesValidation="false" />
            </div>
        </div>
    </div>
</asp:Content>
