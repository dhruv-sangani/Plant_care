<%@ Page Title="Add New Plant" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="AddPlant.aspx.cs" Inherits="Plant_care.AddPlant" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Add New Plant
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
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <asp:Label ID="lblMsg" runat="server" Visible="false" />
        <asp:HiddenField ID="hfDefaultImage" runat="server" Value="image/Money_Plant.png" />

        <div class="form-layout-grid">
            <!-- Left: Plant Information -->
            <div>
                <h3 style="font-size: 1.1rem; font-weight: 700; color: #111827; margin-bottom: 20px;">Plant Information</h3>

                <div class="form-group">
                    <label class="form-label" for="txtPlantName">Plant Name</label>
                    <asp:TextBox ID="txtPlantName" runat="server" CssClass="form-control" placeholder="e.g., Boston Fern" />
                    <asp:RequiredFieldValidator ID="rfvPlantName" runat="server"
                        ControlToValidate="txtPlantName"
                        ErrorMessage="Plant name is required."
                        Display="Dynamic"
                        CssClass="validation-error" />
                </div>

                <div class="form-group">
                    <label class="form-label" for="txtBotanicalName">Botanical Name (Optional)</label>
                    <asp:TextBox ID="txtBotanicalName" runat="server" CssClass="form-control" placeholder="e.g., Nephrolepis exaltata" />
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label" for="ddlCategory">Category</label>
                        <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control">
                            <asp:ListItem Text="Select category" Value="" />
                            <asp:ListItem Text="Indoor Plant" Value="Indoor" Selected="True" />
                            <asp:ListItem Text="Outdoor Plant" Value="Outdoor" />
                            <asp:ListItem Text="Succulent &amp; Cacti" Value="Succulent" />
                            <asp:ListItem Text="Hanging" Value="Hanging" />
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvCategory" runat="server"
                            ControlToValidate="ddlCategory"
                            InitialValue=""
                            ErrorMessage="Please select a category."
                            Display="Dynamic"
                            CssClass="validation-error" />
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="ddlHealthStatus">Health Status</label>
                        <asp:DropDownList ID="ddlHealthStatus" runat="server" CssClass="form-control">
                            <asp:ListItem Text="Healthy" Value="Healthy" Selected="True" />
                            <asp:ListItem Text="Needs Water" Value="Needs Water" />
                            <asp:ListItem Text="Critical" Value="Critical" />
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label" for="ddlWateringSchedule">Watering Schedule</label>
                        <asp:DropDownList ID="ddlWateringSchedule" runat="server" CssClass="form-control">
                            <asp:ListItem Text="Select schedule" Value="" />
                            <asp:ListItem Text="Every Day" Value="1" />
                            <asp:ListItem Text="Every 3 Days" Value="3" Selected="True" />
                            <asp:ListItem Text="Every 7 Days" Value="7" />
                            <asp:ListItem Text="Every 14 Days" Value="14" />
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvWatering" runat="server"
                            ControlToValidate="ddlWateringSchedule"
                            InitialValue=""
                            ErrorMessage="Please select a watering schedule."
                            Display="Dynamic"
                            CssClass="validation-error" />
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="ddlSunlight">Sunlight Needs</label>
                        <asp:DropDownList ID="ddlSunlight" runat="server" CssClass="form-control">
                            <asp:ListItem Text="Select sunlight intensity" Value="" />
                            <asp:ListItem Text="Low Light" Value="Low" />
                            <asp:ListItem Text="Indirect Light" Value="Indirect" Selected="True" />
                            <asp:ListItem Text="Direct Sunlight" Value="Direct" />
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvSunlight" runat="server"
                            ControlToValidate="ddlSunlight"
                            InitialValue=""
                            ErrorMessage="Please select sunlight intensity."
                            Display="Dynamic"
                            CssClass="validation-error" />
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label" for="txtFertilizer">Fertilizer Schedule</label>
                        <asp:TextBox ID="txtFertilizer" runat="server" CssClass="form-control" Text="Once a Month" />
                    </div>
                    <div class="form-group">
                        <label class="form-label" for="txtOptimalTemp">Ideal Temperature</label>
                        <asp:TextBox ID="txtOptimalTemp" runat="server" CssClass="form-control" Text="18°C - 24°C" />
                    </div>
                </div>
            </div>

            <!-- Right: Upload Plant Image & Notes -->
            <div>
                <h3 style="font-size: 1.1rem; font-weight: 700; color: #111827; margin-bottom: 20px;">Upload Plant Image</h3>

                <div class="upload-dropzone" id="uploadDropzone">
                    <img id="previewImg" src='<%= ResolveUrl("~/" + hfDefaultImage.Value) %>' alt="Preview" style="width:90px; height:90px; object-fit:contain; border-radius:8px; margin-bottom:10px; background:#fff; padding:4px; border:1px solid #E5E7EB;" />
                    <div style="font-weight: 600; font-size: 0.95rem; color: #111827; margin-bottom: 4px;">Choose a plant photo</div>
                    <div style="font-size: 0.8rem; color: var(--text-muted);">Supports JPG, JPEG, PNG (Max 5MB)</div>
                    <div style="margin-top: 14px;">
                        <asp:FileUpload ID="fuPlantImage" runat="server" CssClass="form-control" style="max-width: 260px; margin: 0 auto; padding: 6px;" accept=".jpg,.jpeg,.png" onchange="previewUpload(this)" />
                    </div>
                </div>

                <div class="form-group">
                    <label class="form-label" for="txtDescription">Plant Description / Notes</label>
                    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="5" CssClass="form-control" placeholder="Add general notes or specific habits of the plant..." />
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
            <asp:Button ID="btnSavePlant" runat="server" Text="Save Plant" CssClass="btn-primary" OnClick="btnSavePlant_Click" />
            <a href="MyPlants.aspx" class="btn-outline">Cancel</a>
        </div>
    </div>

    <script type="text/javascript">
        function previewUpload(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    document.getElementById('previewImg').src = e.target.result;
                };
                reader.readAsDataURL(input.files[0]);
            }
        }
    </script>
</asp:Content>
