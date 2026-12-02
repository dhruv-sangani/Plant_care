<%@ Page Title="Edit Plant Info" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="EditPlant.aspx.cs" Inherits="Plant_care.EditPlant" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Edit Plant Info
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .form-layout-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 32px;
        }
        @media (max-width: 900px) {
            .form-layout-grid {
                grid-template-columns: 1fr;
            }
        }
        .image-preview-box {
            border: 1px solid var(--border-color);
            border-radius: 12px;
            padding: 20px;
            text-align: center;
            background: #F9FAFB;
            margin-bottom: 16px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <asp:Label ID="lblMsg" runat="server" Visible="false" />
        <asp:HiddenField ID="hfCurrentImage" runat="server" />

        <div class="form-layout-grid">
            <!-- Left: Edit Plant Information -->
            <div>
                <h3 style="font-size: 1.1rem; font-weight: 700; color: #111827; margin-bottom: 20px;">Edit Plant Information</h3>

                <div class="form-group">
                    <label class="form-label" for="txtPlantName">Plant Name</label>
                    <asp:TextBox ID="txtPlantName" runat="server" CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="rfvPlantName" runat="server"
                        ControlToValidate="txtPlantName"
                        ErrorMessage="Plant name is required."
                        Display="Dynamic"
                        CssClass="validation-error" />
                </div>

                <div class="form-group">
                    <label class="form-label" for="txtBotanicalName">Botanical Name (Optional)</label>
                    <asp:TextBox ID="txtBotanicalName" runat="server" CssClass="form-control" />
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label" for="ddlCategory">Category</label>
                        <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control">
                            <asp:ListItem Text="Indoor Plant" Value="Indoor" />
                            <asp:ListItem Text="Outdoor Plant" Value="Outdoor" />
                            <asp:ListItem Text="Succulent &amp; Cacti" Value="Succulent" />
                            <asp:ListItem Text="Hanging" Value="Hanging" />
                        </asp:DropDownList>
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="ddlHealthStatus">Health Status</label>
                        <asp:DropDownList ID="ddlHealthStatus" runat="server" CssClass="form-control">
                            <asp:ListItem Text="Healthy" Value="Healthy" />
                            <asp:ListItem Text="Needs Water" Value="Needs Water" />
                            <asp:ListItem Text="Critical" Value="Critical" />
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label" for="ddlWateringSchedule">Watering Schedule</label>
                        <asp:DropDownList ID="ddlWateringSchedule" runat="server" CssClass="form-control">
                            <asp:ListItem Text="Every Day" Value="1" />
                            <asp:ListItem Text="Every 3 Days" Value="3" />
                            <asp:ListItem Text="Every 7 Days" Value="7" />
                            <asp:ListItem Text="Every 14 Days" Value="14" />
                        </asp:DropDownList>
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="ddlSunlight">Sunlight Needs</label>
                        <asp:DropDownList ID="ddlSunlight" runat="server" CssClass="form-control">
                            <asp:ListItem Text="Low Light" Value="Low" />
                            <asp:ListItem Text="Indirect Light" Value="Indirect" />
                            <asp:ListItem Text="Direct Sunlight" Value="Direct" />
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label" for="txtFertilizer">Fertilizer Schedule</label>
                        <asp:TextBox ID="txtFertilizer" runat="server" CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label class="form-label" for="txtOptimalTemp">Ideal Temperature</label>
                        <asp:TextBox ID="txtOptimalTemp" runat="server" CssClass="form-control" />
                    </div>
                </div>
            </div>

            <!-- Right: Plant Image Preview & Description -->
            <div>
                <h3 style="font-size: 1.1rem; font-weight: 700; color: #111827; margin-bottom: 20px;">Plant Image</h3>

                <div class="image-preview-box">
                    <asp:Image ID="imgPreview" runat="server" ImageUrl="image/Money_Plant.png" AlternateText="Plant Preview" style="width: 120px; height: 120px; object-fit: contain; display: block; margin: 0 auto 12px auto; border-radius: 8px;" />
                    <div style="font-size: 0.78rem; color: var(--text-muted); margin-bottom: 10px;">Upload a new JPG/PNG image (optional, max 5MB)</div>
                    <asp:FileUpload ID="fuPlantImage" runat="server" CssClass="form-control" style="max-width: 260px; margin: 0 auto; padding: 6px;" accept=".jpg,.jpeg,.png" onchange="previewEditImg(this)" />
                </div>

                <div class="form-group">
                    <label class="form-label" for="txtDescription">Plant Description / Notes</label>
                    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="rfvDescription" runat="server"
                        ControlToValidate="txtDescription"
                        ErrorMessage="Description is required."
                        Display="Dynamic"
                        CssClass="validation-error" />
                </div>
            </div>
        </div>

        <!-- Form Buttons -->
        <div style="display: flex; gap: 14px; margin-top: 24px; flex-wrap: wrap;">
            <asp:Button ID="btnUpdatePlant" runat="server" Text="Update Plant" CssClass="btn-primary" OnClick="btnUpdatePlant_Click" />
            <asp:HyperLink ID="lnkCancel" runat="server" NavigateUrl="MyPlants.aspx" CssClass="btn-outline">Cancel</asp:HyperLink>
        </div>
    </div>

    <script type="text/javascript">
        function previewEditImg(input) {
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
