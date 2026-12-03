<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="Plant_care.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .contact-container {
            max-width: 1100px;
            margin: 40px auto;
            padding: 0 30px;
            display: grid;
            grid-template-columns: 1fr 1.2fr;
            gap: 50px;
        }
        @media (max-width: 900px) {
            .contact-container {
                grid-template-columns: 1fr;
                margin: 24px auto;
                padding: 0 16px;
                gap: 24px;
            }
        }
        .contact-info-card {
            background: #FFFFFF;
            border: 1px solid var(--border-color);
            border-radius: 12px;
            padding: 18px 20px;
            display: flex;
            align-items: center;
            gap: 16px;
            margin-bottom: 16px;
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }
        .contact-info-card:hover {
            border-color: var(--primary-green);
            box-shadow: 0 6px 14px rgba(0, 0, 0, 0.05);
        }
        .contact-info-card > div:last-child {
            min-width: 0;
            overflow-wrap: anywhere;
        }
        .contact-icon-box {
            width: 44px;
            height: 44px;
            background: #E8F5E9;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary-green);
            flex-shrink: 0;
        }
        .contact-form-card {
            background: #FFFFFF;
            border: 1px solid var(--border-color);
            border-radius: 16px;
            padding: 32px;
        }
        @media (max-width: 600px) {
            .contact-form-card {
                padding: 20px 16px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="contact-container">
        <!-- Left Contact Info -->
        <div>
            <h1 class="hero-title" style="color: #2E7D32; font-size: 2.2rem; margin-bottom: 12px;">Get in Touch</h1>
            <p style="color: var(--text-secondary); line-height: 1.6; margin-bottom: 30px; font-size: 0.95rem;">
                We are here to help and answer any questions you might have. We look forward to hearing from you.
            </p>

            <div class="contact-info-card">
                <div class="contact-icon-box">
                    <svg viewBox="0 0 24 24" width="22" height="22" fill="currentColor"><path d="M20 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 4l-8 5-8-5V6l8 5 8-5v2z"/></svg>
                </div>
                <div>
                    <div style="font-size: 0.8rem; font-weight: 600; color: var(--text-secondary);">Email Us</div>
                    <div style="font-weight: 600; color: #111827; font-size: 0.95rem;"><asp:Label ID="lblSupportEmail" runat="server" Text="support@plantcare.org" /></div>
                </div>
            </div>

            <div class="contact-info-card">
                <div class="contact-icon-box">
                    <svg viewBox="0 0 24 24" width="22" height="22" fill="currentColor"><path d="M20.01 15.38c-1.23 0-2.42-.2-3.53-.56a.977.977 0 0 0-1.01.24l-2.2 2.2a15.053 15.053 0 0 1-6.59-6.59l2.2-2.21a.96.96 0 0 0 .25-1A11.36 11.36 0 0 1 8.5 3.99c0-.55-.45-1-1-1H4c-.55 0-1 .45-1 1 0 9.39 7.61 17 17 17 .55 0 1-.45 1-1v-3.5c0-.55-.45-1-1-1z"/></svg>
                </div>
                <div>
                    <div style="font-size: 0.8rem; font-weight: 600; color: var(--text-secondary);">Call Us</div>
                    <div style="font-weight: 600; color: #111827; font-size: 0.95rem;">+91 8760332409</div>
                </div>
            </div>

            <div class="contact-info-card">
                <div class="contact-icon-box">
                    <svg viewBox="0 0 24 24" width="22" height="22" fill="currentColor"><path d="M12 2C8.13 2 5 5.13 5 9c0 5.25 7 13 7 13s7-7.75 7-13c0-3.87-3.13-7-7-7zm0 9.5c-1.38 0-2.5-1.12-2.5-2.5s1.12-2.5 2.5-2.5 2.5 1.12 2.5 2.5-1.12 2.5-2.5 2.5z"/></svg>
                </div>
                <div>
                    <div style="font-size: 0.8rem; font-weight: 600; color: var(--text-secondary);">Our Studio</div>
                    <div style="font-weight: 600; color: #111827; font-size: 0.95rem;">Rajkot, Gujarat</div>
                </div>
            </div>
        </div>

        <!-- Right Send Message Form -->
        <div class="contact-form-card">
            <h2 style="font-size: 1.25rem; font-weight: 700; margin-bottom: 20px; color: #111827;">Send Message</h2>
            <asp:Label ID="lblMsg" runat="server" Visible="false" />

            <div class="form-group">
                <label class="form-label" for="txtName">Your Name</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter your name" />
                <asp:RequiredFieldValidator ID="rfvName" runat="server"
                    ControlToValidate="txtName"
                    ErrorMessage="Your name is required."
                    Display="Dynamic"
                    CssClass="validation-error" />
            </div>

            <div class="form-group">
                <label class="form-label" for="txtEmail">Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter your email" />
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                    ControlToValidate="txtEmail"
                    ErrorMessage="Email address is required."
                    Display="Dynamic"
                    CssClass="validation-error" />
                <asp:RegularExpressionValidator ID="revEmail" runat="server"
                    ControlToValidate="txtEmail"
                    ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                    ErrorMessage="Please enter a valid email address."
                    Display="Dynamic"
                    CssClass="validation-error" />
            </div>

            <div class="form-group">
                <label class="form-label" for="txtSubject">Subject</label>
                <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" placeholder="Enter subject" />
                <asp:RequiredFieldValidator ID="rfvSubject" runat="server"
                    ControlToValidate="txtSubject"
                    ErrorMessage="Subject is required."
                    Display="Dynamic"
                    CssClass="validation-error" />
            </div>

            <div class="form-group">
                <label class="form-label" for="txtMessage">Message</label>
                <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" placeholder="Tell us how we can help..." />
                <asp:RequiredFieldValidator ID="rfvMessage" runat="server"
                    ControlToValidate="txtMessage"
                    ErrorMessage="Message cannot be empty."
                    Display="Dynamic"
                    CssClass="validation-error" />
            </div>

            <asp:Button ID="btnSend" runat="server" Text="Send Message" CssClass="btn-primary" style="width: 100%; height: 44px; margin-top: 10px;" OnClick="btnSend_Click" />
        </div>
    </div>
</asp:Content>
