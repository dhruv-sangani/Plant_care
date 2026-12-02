<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Logout.aspx.cs" Inherits="Plant_care.Logout" EnableEventValidation="false" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Logout - Plant Care</title>
    <link href="~/css/style.css?v=20261202" rel="stylesheet" type="text/css" />
</head>
<body style="background: #9CA3AF;">
    <form id="form1" runat="server">
        <div class="modal-backdrop">
            <div class="modal-card">
                <div style="width: 52px; height: 52px; border-radius: 50%; background: #FEE2E2; color: #DC2626; display: flex; align-items: center; justify-content: center; margin: 0 auto 16px auto;">
                    <svg viewBox="0 0 24 24" width="28" height="28" fill="currentColor"><path d="M13 3h-2v10h2V3zm4.83 2.17l-1.42 1.42A6.92 6.92 0 0 1 19 12c0 3.87-3.13 7-7 7s-7-3.13-7-7c0-2.05.88-3.9 2.29-5.18L5.87 5.17A8.932 8.932 0 0 0 3 12a9 9 0 0 0 18 0c0-2.61-1.12-4.97-2.92-6.66z"/></svg>
                </div>

                <h2 style="font-size: 1.35rem; font-weight: 700; color: #111827; margin-bottom: 6px;">Logout</h2>
                <div style="font-size: 0.88rem; font-weight: 500; color: #4B5563; margin-bottom: 12px;">Are you sure you want to logout this account?</div>
                <p style="font-size: 0.8rem; color: #6B7280; line-height: 1.5; margin-bottom: 28px;">
                    This will end your current session. You will need to login to access the system again.
                </p>

                <div style="display: flex; gap: 12px; flex-wrap: wrap;">
                    <a href='<%= GetCancelUrl() %>' class="btn-outline" style="flex: 1; text-align: center; text-decoration: none;">Cancel</a>
                    <asp:Button ID="btnLogoutConfirm" runat="server" Text="Confirm Logout" CssClass="btn-danger" style="flex: 1;" OnClick="btnLogoutConfirm_Click" />
                </div>
            </div>
        </div>
    </form>
</body>
</html>
