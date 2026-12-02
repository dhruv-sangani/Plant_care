<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Plant_care.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .hero-cta-row {
            display: flex;
            gap: 16px;
            flex-wrap: wrap;
        }
        @media (max-width: 992px) {
            .hero-cta-row {
                justify-content: center;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Hero Section -->
    <section class="hero-section">
        <div class="hero-content">
            <h1 class="hero-title">Grow Healthy<br />Plants with Love</h1>
            <p class="hero-subtitle">
                Manage your plants, get care reminders, setup smart schedules, and keep your green friends happy and thriving.
            </p>
            <div class="hero-cta-row">
                <a href="Register.aspx" class="btn-primary" style="padding: 12px 28px; font-size: 1rem;">Get Started</a>
                <a href="Plants.aspx" class="btn-outline" style="padding: 12px 28px; font-size: 1rem;">Explore Plants</a>
            </div>
        </div>

        <div class="hero-image-wrap">
            <img src="image/home.png" alt="Grow Healthy Plants" style="max-width: 440px; width: 100%; height: auto; object-fit: contain;" />
        </div>
    </section>

    <!-- Three Features Section -->
    <section class="features-grid">
        <a href="MyPlants.aspx" class="feature-box" style="text-decoration:none; color:inherit;">
            <div class="feature-icon">
                <svg viewBox="0 0 24 24" width="22" height="22" fill="currentColor"><path d="M12 2C8 6 4 10 4 15a8 8 0 0 0 16 0c0-5-4-9-8-13z"/></svg>
            </div>
            <h3 style="font-size: 1.1rem; font-weight: 700; margin-bottom: 8px;">Manage Plants</h3>
            <p style="color: var(--text-secondary); font-size: 0.9rem;">Add and organize your plants collection.</p>
        </a>

        <a href="Reminders.aspx" class="feature-box" style="text-decoration:none; color:inherit;">
            <div class="feature-icon">
                <svg viewBox="0 0 24 24" width="22" height="22" fill="currentColor"><path d="M19 3h-1V1h-2v2H8V1H6v2H5c-1.11 0-1.99.9-1.99 2L3 19c0 1.1.89 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm0 16H5V8h14v11z"/></svg>
            </div>
            <h3 style="font-size: 1.1rem; font-weight: 700; margin-bottom: 8px;">Water Reminders</h3>
            <p style="color: var(--text-secondary); font-size: 0.9rem;">Get timely alerts to water your plants.</p>
        </a>

        <a href="CareTypes.aspx" class="feature-box" style="text-decoration:none; color:inherit;">
            <div class="feature-icon">
                <svg viewBox="0 0 24 24" width="22" height="22" fill="currentColor"><path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm1 15h-2v-6h2v6zm0-8h-2V7h2v2z"/></svg>
            </div>
            <h3 style="font-size: 1.1rem; font-weight: 700; margin-bottom: 8px;">Care Guides</h3>
            <p style="color: var(--text-secondary); font-size: 0.9rem;">Tips and tricks for healthy plant growth.</p>
        </a>
    </section>
</asp:Content>
