using System;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace Plant_care
{
    public partial class AdminAddPlant : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            int editId;
            if (int.TryParse(Request.QueryString["id"], out editId))
            {
                lblPageTitle.Text = "Edit System Plant";
                lblFormHeading.Text = "Edit Catalog Plant";
                btnSavePlant.Text = "Update System Plant";

                if (!IsPostBack)
                {
                    LoadPlantForEdit(editId);
                }
            }
        }

        private void LoadPlantForEdit(int id)
        {
            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand(
                    "SELECT CommonName, ISNULL(BotanicalName,'') AS BotanicalName, Category, WateringSchedule, " +
                    "ISNULL(SunlightNeeds,'Indirect Light') AS SunlightNeeds, ISNULL(OptimalTemp,'18°C - 27°C') AS OptimalTemp, " +
                    "ISNULL(ImagePath,'image/Money_Plant.png') AS ImagePath, ISNULL(Description,'') AS Description, " +
                    "ISNULL(IsPetFriendly,0) AS IsPetFriendly, ISNULL(IsAirPurifying,1) AS IsAirPurifying, ISNULL(CareDifficulty,'Easy') AS CareDifficulty " +
                    "FROM SystemPlants WHERE SystemPlantId = @Id", con))
                {
                    cmd.Parameters.AddWithValue("@Id", id);
                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            txtCommonName.Text = dr["CommonName"].ToString();
                            txtBotanicalName.Text = dr["BotanicalName"].ToString();
                            if (ddlCategory.Items.FindByValue(dr["Category"].ToString()) != null)
                                ddlCategory.SelectedValue = dr["Category"].ToString();
                            if (ddlWaterSchedule.Items.FindByValue(dr["WateringSchedule"].ToString()) != null)
                                ddlWaterSchedule.SelectedValue = dr["WateringSchedule"].ToString();
                            if (ddlSunlight.Items.FindByValue(dr["SunlightNeeds"].ToString()) != null)
                                ddlSunlight.SelectedValue = dr["SunlightNeeds"].ToString();
                            if (ddlDifficulty.Items.FindByValue(dr["CareDifficulty"].ToString()) != null)
                                ddlDifficulty.SelectedValue = dr["CareDifficulty"].ToString();

                            txtTemperature.Text = dr["OptimalTemp"].ToString();
                            chkPetFriendly.Checked = Convert.ToBoolean(dr["IsPetFriendly"]);
                            chkAirPurifying.Checked = Convert.ToBoolean(dr["IsAirPurifying"]);
                            txtDescription.Text = dr["Description"].ToString();

                            string imgPath = DbHelper.ResolvePlantImage(dr["ImagePath"]);
                            if (ddlExistingImage.Items.FindByValue(imgPath) != null)
                                ddlExistingImage.SelectedValue = imgPath;
                            ViewState["ExistingImagePath"] = imgPath;
                            imgPreview.ImageUrl = imgPath;
                        }
                        else
                        {
                            Response.Redirect("ManagePlants.aspx");
                        }
                    }
                }
            }
        }

        protected void btnSavePlant_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            int editId;
            bool isEdit = int.TryParse(Request.QueryString["id"], out editId);
            string imagePath = ViewState["ExistingImagePath"] != null && ddlExistingImage.SelectedValue == "image/Money_Plant.png" && isEdit
                ? ViewState["ExistingImagePath"].ToString()
                : ddlExistingImage.SelectedValue;

            if (!isEdit)
            {
                imagePath = ddlExistingImage.SelectedValue;
            }
            else if (ddlExistingImage.SelectedValue != (ViewState["ExistingImagePath"] ?? "").ToString())
            {
                imagePath = ddlExistingImage.SelectedValue;
            }

            if (fuPlantImage.HasFile)
            {
                string ext = Path.GetExtension(fuPlantImage.FileName).ToLowerInvariant();
                if (ext != ".jpg" && ext != ".jpeg" && ext != ".png")
                {
                    DbHelper.ShowAlert(lblMsg, "Invalid image format. Please upload a .jpg, .jpeg, or .png file.", true);
                    return;
                }
                if (fuPlantImage.PostedFile.ContentLength > 5 * 1024 * 1024)
                {
                    DbHelper.ShowAlert(lblMsg, "Image file size must be 5MB or less.", true);
                    return;
                }
                string folder = Server.MapPath("~/image/uploads/");
                if (!Directory.Exists(folder))
                {
                    Directory.CreateDirectory(folder);
                }
                string fileName = "cat_" + Guid.NewGuid().ToString("N").Substring(0, 8) + ext;
                fuPlantImage.SaveAs(Path.Combine(folder, fileName));
                imagePath = "image/uploads/" + fileName;
            }

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();

                string sql = isEdit
                    ? "UPDATE SystemPlants SET CommonName = @CommonName, BotanicalName = @BotanicalName, Category = @Category, " +
                      "WateringSchedule = @WateringSchedule, SunlightNeeds = @Sunlight, OptimalTemp = @OptimalTemp, " +
                      "ImagePath = @ImagePath, Description = @Description, IsPetFriendly = @PetFriendly, " +
                      "IsAirPurifying = @AirPurifying, CareDifficulty = @Difficulty WHERE SystemPlantId = @Id"
                    : "INSERT INTO SystemPlants (CommonName, BotanicalName, Category, WateringSchedule, SunlightNeeds, OptimalTemp, ImagePath, Description, IsPetFriendly, IsAirPurifying, CareDifficulty) " +
                      "VALUES (@CommonName, @BotanicalName, @Category, @WateringSchedule, @Sunlight, @OptimalTemp, @ImagePath, @Description, @PetFriendly, @AirPurifying, @Difficulty)";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@CommonName", txtCommonName.Text.Trim());
                    cmd.Parameters.AddWithValue("@BotanicalName", txtBotanicalName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Category", ddlCategory.SelectedValue);
                    cmd.Parameters.AddWithValue("@WateringSchedule", ddlWaterSchedule.SelectedValue);
                    cmd.Parameters.AddWithValue("@Sunlight", ddlSunlight.SelectedValue);
                    cmd.Parameters.AddWithValue("@OptimalTemp", txtTemperature.Text.Trim());
                    cmd.Parameters.AddWithValue("@ImagePath", imagePath);
                    cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());
                    cmd.Parameters.AddWithValue("@PetFriendly", chkPetFriendly.Checked);
                    cmd.Parameters.AddWithValue("@AirPurifying", chkAirPurifying.Checked);
                    cmd.Parameters.AddWithValue("@Difficulty", ddlDifficulty.SelectedValue);
                    if (isEdit) cmd.Parameters.AddWithValue("@Id", editId);
                    cmd.ExecuteNonQuery();
                }
            }

            Response.Redirect("ManagePlants.aspx?msg=" + (isEdit ? "updated" : "added"));
        }
    }
}
