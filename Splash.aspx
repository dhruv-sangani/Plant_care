<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Splash.aspx.cs" Inherits="Plant_care.Splash" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta http-equiv="refresh" content="2;url=Default.aspx" />
    <title>Plant Care Management System</title>
    <link href="~/css/style.css?v=20261202" rel="stylesheet" type="text/css" />
    <style>
        .splash-layout {
            display: flex;
            min-height: 100vh;
            background: #14422E;
            position: relative;
            overflow: hidden;
        }
        .splash-center {
            flex: 1;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: #FFFFFF;
            z-index: 10;
            padding: 20px;
        }
        .splash-leaves {
            position: absolute;
            right: 0;
            top: 0;
            bottom: 0;
            width: 50%;
            display: flex;
            align-items: center;
            justify-content: flex-end;
            pointer-events: none;
            opacity: 0.9;
        }
        .splash-leaves svg {
            height: 100%;
            max-height: 800px;
        }
        @media (max-width: 768px) {
            .splash-leaves {
                width: 85%;
                opacity: 0.25;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="splash-layout">
            <div class="splash-center">
                <div class="splash-logo-circle">
                    <svg viewBox="0 0 24 24" width="36" height="36" fill="#4ADE80"><path d="M12 2C8 6 4 10 4 15a8 8 0 0 0 16 0c0-5-4-9-8-13zm0 18c-3.3 0-6-2.7-6-6 0-3.1 2.5-6.3 6-9.7 3.5 3.4 6 6.6 6 9.7 0 3.3-2.7 6-6 6z"/></svg>
                </div>
                <h1 class="splash-title">Plant Care</h1>
                <div class="splash-subtitle">MANAGEMENT SYSTEM</div>

                <div class="splash-bar">
                    <div class="splash-bar-fill"></div>
                </div>
                <div style="margin-top: 10px; font-size: 0.75rem; opacity: 0.7;">Loading...</div>
                <div style="margin-top: 16px;">
                    <a href="Default.aspx" style="color:#A7F3D0; font-size:0.82rem; text-decoration:underline;">Continue to Home &rarr;</a>
                </div>
            </div>

            <!-- Right Decorative Eucalyptus -->
            <div class="splash-leaves">
                <svg viewBox="0 0 400 700" fill="none">
                    <path d="M40 700 Q150 500 240 320 Q320 180 380 40" stroke="#991B1B" stroke-width="4"/>
                    <path d="M120 580 C80 550 80 520 120 520 C160 520 160 550 120 580 Z" fill="#2D6A4F"/>
                    <path d="M160 480 C120 450 120 420 160 420 C200 420 200 450 160 480 Z" fill="#40916C"/>
                    <path d="M210 390 C250 360 250 330 210 330 C170 330 170 360 210 390 Z" fill="#52B788"/>
                    <path d="M250 280 C210 250 210 220 250 220 C290 220 290 250 250 280 Z" fill="#40916C"/>
                    <path d="M300 180 C340 150 340 120 300 120 C260 120 260 150 300 180 Z" fill="#74C69D"/>
                    <path d="M350 80 C310 50 310 30 350 30 C380 30 380 50 350 80 Z" fill="#95D5B2"/>
                </svg>
            </div>
        </div>
    </form>
</body>
</html>
