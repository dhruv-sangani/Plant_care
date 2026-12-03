<%@ Page Title="About Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="Plant_care.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .about-stats {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 18px;
            margin-top: 32px;
        }
        .about-stat-card {
            background: #FFFFFF;
            border: 1px solid var(--border-color);
            border-radius: 12px;
            padding: 18px 16px;
            text-align: center;
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }
        .about-stat-card:hover {
            border-color: var(--primary-green);
            box-shadow: 0 6px 14px rgba(0, 0, 0, 0.05);
        }
        @media (max-width: 600px) {
            .about-stats {
                grid-template-columns: 1fr;
                gap: 12px;
                margin-top: 24px;
            }
        }
        .about-stat-number {
            font-size: 1.8rem;
            font-weight: 800;
            color: #111827;
            margin-bottom: 4px;
        }
        .about-stat-label {
            font-size: 0.85rem;
            color: var(--text-secondary);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="hero-section">
        <div class="hero-content">
            <h1 class="hero-title" style="color: #2E7D32; font-size: 2.5rem; margin-bottom: 24px;">About Us</h1>
            <h2 style="font-size: 1.35rem; font-weight: 700; color: #111827; margin-bottom: 16px;">We are passionate about plant parenting</h2>
            <p style="color: var(--text-secondary); line-height: 1.7; font-size: 0.95rem; margin-bottom: 16px;">
                Our mission is to make plant care simple, accessible, and delightful. We believe that surrounding yourself with greenery brings joy, reduces stress, and transforms any room into an oasis.
            </p>
            <p style="color: var(--text-secondary); line-height: 1.7; font-size: 0.95rem;">
                Our smart system keeps track of water schedules, sunlight, and custom care instructions tailored for every plant breed.
            </p>

            <div class="about-stats">
                <div class="about-stat-card">
                    <div class="about-stat-number"><asp:Label ID="lblUsersStat" runat="server" Text="3" /></div>
                    <div class="about-stat-label">Active Members</div>
                </div>
                <div class="about-stat-card">
                    <div class="about-stat-number"><asp:Label ID="lblPlantsStat" runat="server" Text="12" /></div>
                    <div class="about-stat-label">Catalog Breeds</div>
                </div>
                <div class="about-stat-card">
                    <div class="about-stat-number"><asp:Label ID="lblGuidesStat" runat="server" Text="6" /></div>
                    <div class="about-stat-label">Care Guides</div>
                </div>
            </div>
        </div>

        <div class="hero-image-wrap">
            <img src="image/about_plants.png" alt="About Plant Care" style="max-width: 440px; width: 100%; height: auto; object-fit: contain; filter: drop-shadow(0 15px 30px rgba(0,0,0,0.12));" />
        </div>
    </section>
</asp:Content>
