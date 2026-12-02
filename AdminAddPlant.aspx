<%@ Page Title="Add / Edit System Plant" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AdminAddPlant.aspx.cs" Inherits="Plant_care.AdminAddPlant" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    <asp:Label ID="lblPageTitle" runat="server" Text="Add System Plant" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .form-grid-2col {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
        }
        @media (max-width: 850px) {
            .form-grid-2col {
                grid-template-columns: 1fr;
            }
        }
        .section-header {
            border-bottom: 1px solid var(--border-color);
            padding-bottom: 10px;
            margin-bottom: 20px;
            margin-top: 14px;
        }
        .section-title {
            font-size: 1.05rem;
            font-weight: 700;
            color: #111827;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .back-nav-link {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-size: 0.88rem;
            font-weight: 500;
            color: var(--text-secondary);
            text-decoration: none;
            margin-bottom: 18px;
            transition: color 0.15s;
        }
        .back-nav-link:hover {
            color: var(--primary-green);
        }
        .img-preview-box {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 16px;
            padding: 14px;
            background: #F9FAFB;
            border: 1px dashed var(--border-color);
            border-radius: 10px;
            margin-top: 8px;
        }
        .checkbox-group-inline {
            display: flex;
            gap: 24px;
            align-items: center;
            flex-wrap: wrap;
            padding-top: 24px;
        }
        @media (max-width: 850px) {
            .checkbox-group-inline {
                padding-top: 4px;
            }
        }
        .img-preview-box img {
            width: 68px;
            height: 68px;
            border-radius: 8px;
            object-fit: contain;
            border: 1px solid #E5E7EB;
            background: #FFFFFF;
            padding: 4px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div style="max-width: 980px;">
        <a href="ManagePlants.aspx" class="back-nav-link">
            <svg viewBox="0 0 24 24" width="18" height="18" fill="currentColor"><path d="M20 11H7.83l5.59-5.59L12 4l-8 8 8 8 1.41-1.41L7.83 13H20v-2z"/></svg>
            Back to System Plants Directory
        </a>

        <div class="card">
            <div class="card-header" style="border-bottom: 1px solid var(--border-color); padding-bottom: 16px; margin-bottom: 24px;">
                <div>
                    <h2 class="card-title" style="font-size: 1.3rem;"><asp:Label ID="lblFormHeading" runat="server" Text="Add New Catalog Plant" /></h2>
                    <p style="font-size: 0.85rem; color: var(--text-secondary); margin-top: 4px;">
                        Configure species taxonomy, environmental schedules, image, and care guides for the public directory.
                    </p>
                </div>
            </div>

            <asp:Label ID="lblMsg" runat="server" Visible="false" />

            <!-- Section 1: Taxonomy & Identification -->
            <div class="section-header">
                <span class="section-title">
                    <svg viewBox="0 0 24 24" width="20" height="20" fill="var(--primary-green)"><path d="M12 2C8 6 4 10 4 15a8 8 0 0 0 16 0c0-5-4-9-8-13zm0 18c-3.3 0-6-2.7-6-6 0-3.1 2.5-6.3 6-9.7 3.5 3.4 6 6.6 6 9.7 0 3.3-2.7 6-6 6z"/></svg>
                    Botanical Identification
                </span>
            </div>

            <div class="form-grid-2col">
                <div class="form-group">
                    <label class="form-label" for="txtCommonName">Common Plant Name <span style="color:var(--danger);">*</span></label>
                    <asp:TextBox ID="txtCommonName" runat="server" CssClass="form-control" placeholder="e.g. Monstera Deliciosa" />
                    <asp:RequiredFieldValidator ID="rfvCommonName" runat="server"
                        ControlToValidate="txtCommonName"
                        ErrorMessage="Common plant name is required."
                        Display="Dynamic"
                        CssClass="validation-error" />
                </div>

                <div class="form-group">
                    <label class="form-label" for="txtBotanicalName">Botanical Name</label>
                    <asp:TextBox ID="txtBotanicalName" runat="server" CssClass="form-control" placeholder="e.g. Monstera deliciosa" />
                </div>
            </div>

            <div class="form-grid-2col">
                <div class="form-group">
                    <label class="form-label" for="ddlCategory">Catalog Category <span style="color:var(--danger);">*</span></label>
                    <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control">
                        <asp:ListItem Text="-- Select Category --" Value="" />
                        <asp:ListItem Text="Indoor Plants" Value="Indoor" Selected="True" />
                        <asp:ListItem Text="Outdoor Plants" Value="Outdoor" />
                        <asp:ListItem Text="Succulents &amp; Cacti" Value="Succulents" />
                        <asp:ListItem Text="Hanging Plants" Value="Hanging" />
                        <asp:ListItem Text="Flowering Species" Value="Flowering" />
                        <asp:ListItem Text="Herbs &amp; Edibles" Value="Herbs" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvCategory" runat="server"
                        ControlToValidate="ddlCategory"
                        InitialValue=""
                        ErrorMessage="Please choose a category."
                        Display="Dynamic"
                        CssClass="validation-error" />
                </div>

                <div class="form-group">
                    <label class="form-label" for="ddlDifficulty">Care Difficulty</label>
                    <asp:DropDownList ID="ddlDifficulty" runat="server" CssClass="form-control">
                        <asp:ListItem Text="Easy" Value="Easy" Selected="True" />
                        <asp:ListItem Text="Moderate" Value="Moderate" />
                        <asp:ListItem Text="Expert" Value="Expert" />
                    </asp:DropDownList>
                </div>
            </div>

            <!-- Section 2: Care Schedules & Environment -->
            <div class="section-header" style="margin-top: 16px;">
                <span class="section-title">
                    <svg viewBox="0 0 24 24" width="20" height="20" fill="var(--primary-green)"><path d="M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z"/></svg>
                    Care &amp; Environmental Requirements
                </span>
            </div>

            <div class="form-grid-2col">
                <div class="form-group">
                    <label class="form-label" for="ddlWaterSchedule">Watering Frequency <span style="color:var(--danger);">*</span></label>
                    <asp:DropDownList ID="ddlWaterSchedule" runat="server" CssClass="form-control">
                        <asp:ListItem Text="-- Select Watering Schedule --" Value="" />
                        <asp:ListItem Text="Daily (Every 1-2 days)" Value="Daily" />
                        <asp:ListItem Text="Twice a week (Every 3-4 days)" Value="TwiceWeek" Selected="True" />
                        <asp:ListItem Text="Weekly (Every 7 days)" Value="Weekly" />
                        <asp:ListItem Text="Biweekly (Every 10-14 days)" Value="Biweekly" />
                        <asp:ListItem Text="Monthly / When soil is dry" Value="Monthly" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvWaterSchedule" runat="server"
                        ControlToValidate="ddlWaterSchedule"
                        InitialValue=""
                        ErrorMessage="Please select a watering schedule."
                        Display="Dynamic"
                        CssClass="validation-error" />
                </div>

                <div class="form-group">
                    <label class="form-label" for="ddlSunlight">Sunlight Needs</label>
                    <asp:DropDownList ID="ddlSunlight" runat="server" CssClass="form-control">
                        <asp:ListItem Text="Indirect Light" Value="Indirect Light" Selected="True" />
                        <asp:ListItem Text="Low Light" Value="Low Light" />
                        <asp:ListItem Text="Bright Light" Value="Bright Light" />
                        <asp:ListItem Text="Direct Sunlight" Value="Direct Sunlight" />
                    </asp:DropDownList>
                </div>
            </div>

            <div class="form-grid-2col">
                <div class="form-group">
                    <label class="form-label" for="txtTemperature">Optimal Temperature Range <span style="color:var(--danger);">*</span></label>
                    <asp:TextBox ID="txtTemperature" runat="server" CssClass="form-control" Text="18°C - 27°C" placeholder="e.g. 18°C - 27°C" />
                    <asp:RequiredFieldValidator ID="rfvTemperature" runat="server"
                        ControlToValidate="txtTemperature"
                        ErrorMessage="Optimal temperature is required."
                        Display="Dynamic"
                        CssClass="validation-error" />
                </div>

                <div class="form-group checkbox-group-inline">
                    <label class="checkbox-label">
                        <asp:CheckBox ID="chkPetFriendly" runat="server" />
                        <span>Pet Friendly</span>
                    </label>
                    <label class="checkbox-label">
                        <asp:CheckBox ID="chkAirPurifying" runat="server" Checked="true" />
                        <span>Air Purifying</span>
                    </label>
                </div>
            </div>

            <!-- Section 3: Image & Description -->
            <div class="section-header" style="margin-top: 16px;">
                <span class="section-title">
                    <svg viewBox="0 0 24 24" width="20" height="20" fill="var(--primary-green)"><path d="M21 19V5c0-1.1-.9-2-2-2H5c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h14c1.1 0 2-.9 2-2zM8.5 13.5l2.5 3.01L14.5 12l4.5 6H5l3.5-4.5z"/></svg>
                    Catalog Image &amp; Description
                </span>
            </div>

            <div class="form-grid-2col">
                <div class="form-group">
                    <label class="form-label" for="ddlExistingImage">Select Catalog Image</label>
                    <asp:DropDownList ID="ddlExistingImage" runat="server" CssClass="form-control" onchange="updatePreview(this.value)">
                        <asp:ListItem Text="Money Plant" Value="image/Money_Plant.png" />
                        <asp:ListItem Text="Snake Plant" Value="image/Snake_Plant.jpeg" />
                        <asp:ListItem Text="Aloe Vera" Value="image/Aloe_Vera.jpeg" />
                        <asp:ListItem Text="Areca Palm" Value="image/Areca_Palm.jpeg" />
                        <asp:ListItem Text="Bamboo Plant" Value="image/Bamboo_Plant.jpeg" />
                        <asp:ListItem Text="Calathea" Value="image/Calathea.jpeg" />
                        <asp:ListItem Text="Fiddle Leaf Fig" Value="image/Fiddle_Leaf_Fig.jpeg" />
                        <asp:ListItem Text="Peace Lily" Value="image/Peace_Lily.jpeg" />
                        <asp:ListItem Text="Golden Pothos" Value="image/Pothos.png" />
                        <asp:ListItem Text="Rubber Plant" Value="image/Rubber_Plant.jpeg" />
                        <asp:ListItem Text="Spider Plant" Value="image/Spider_Plant.jpeg" />
                        <asp:ListItem Text="Succulent Mix" Value="image/Succulent_Mix.jpeg" />
                        <asp:ListItem Text="Zebra Cactus" Value="image/Zebra_Cactus.jpeg" />
                        <asp:ListItem Text="ZZ Plant" Value="image/ZZ_Plant.jpeg" />
                    </asp:DropDownList>

                    <div class="img-preview-box">
                        <asp:Image ID="imgPreview" runat="server" ImageUrl="image/Money_Plant.png" AlternateText="Preview" />
                        <div style="flex:1 1 180px; min-width:0;">
                            <div style="font-size:0.82rem; font-weight:600; color:#374151; margin-bottom:6px;">Or upload custom image (JPG/PNG)</div>
                            <asp:FileUpload ID="fuPlantImage" runat="server" CssClass="form-control" style="padding:6px; height:auto;" accept=".jpg,.jpeg,.png" onchange="previewUploadedAdminImg(this)" />
                        </div>
                    </div>
                </div>

                <div class="form-group">
                    <label class="form-label" for="txtDescription">Care Description</label>
                    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="6" CssClass="form-control" placeholder="Describe foliage, light preferences, watering tips..." />
                </div>
            </div>

            <!-- Form Action Buttons -->
            <div style="display: flex; justify-content: flex-end; flex-wrap: wrap; gap: 12px; margin-top: 24px; padding-top: 20px; border-top: 1px solid var(--border-color);">
                <a href="ManagePlants.aspx" class="btn-outline" style="min-width: 120px; flex: 0 1 auto; text-align: center; text-decoration: none;">Cancel</a>
                <asp:Button ID="btnSavePlant" runat="server" Text="Save System Plant" CssClass="btn-primary" style="min-width: 180px; flex: 0 1 auto;" OnClick="btnSavePlant_Click" />
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function updatePreview(val) {
            var img = document.getElementById('<%= imgPreview.ClientID %>');
            if (img && val) {
                img.src = val;
            }
        }
        function previewUploadedAdminImg(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    var img = document.getElementById('<%= imgPreview.ClientID %>');
                    if (img) img.src = e.target.result;
                };
                reader.readAsDataURL(input.files[0]);
            }
        }
    </script>
</asp:Content>
