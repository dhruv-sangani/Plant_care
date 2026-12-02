using System;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace Plant_care
{
    public partial class EditPlant : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadPlant();
            }
        }

        private void LoadPlant()
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            int plantId;
            if (!int.TryParse(Request.QueryString["id"], out plantId))
            {
                Response.Redirect("MyPlants.aspx");
                return;
            }

            lnkCancel.NavigateUrl = "PlantDetails.aspx?id=" + plantId;

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand(
                    "SELECT PlantName, BotanicalName, Category, WateringDays, SunlightNeeds, ImagePath, Description, HealthStatus, ISNULL(FertilizerSchedule,'Once a Month') AS FertilizerSchedule, ISNULL(OptimalTemp,'18°C - 24°C') AS OptimalTemp " +
                    "FROM UserPlants WHERE PlantId = @PlantId AND UserId = @UserId", con))
                {
                    cmd.Parameters.AddWithValue("@PlantId", plantId);
                    cmd.Parameters.AddWithValue("@UserId", userId);

                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            txtPlantName.Text = dr["PlantName"].ToString();
                            txtBotanicalName.Text = dr["BotanicalName"] == DBNull.Value ? "" : dr["BotanicalName"].ToString();
                            if (ddlCategory.Items.FindByValue(dr["Category"].ToString()) != null)
                                ddlCategory.SelectedValue = dr["Category"].ToString();
                            if (ddlWateringSchedule.Items.FindByValue(dr["WateringDays"].ToString()) != null)
                                ddlWateringSchedule.SelectedValue = dr["WateringDays"].ToString();
                            if (ddlSunlight.Items.FindByValue(dr["SunlightNeeds"].ToString()) != null)
                                ddlSunlight.SelectedValue = dr["SunlightNeeds"].ToString();
                            if (ddlHealthStatus.Items.FindByValue(dr["HealthStatus"].ToString()) != null)
                                ddlHealthStatus.SelectedValue = dr["HealthStatus"].ToString();

                            txtFertilizer.Text = dr["FertilizerSchedule"].ToString();
                            txtOptimalTemp.Text = dr["OptimalTemp"].ToString();
                            string resolvedImg = DbHelper.ResolvePlantImage(dr["ImagePath"]);
                            hfCurrentImage.Value = resolvedImg;
                            imgPreview.ImageUrl = resolvedImg;
                            txtDescription.Text = dr["Description"] == DBNull.Value ? "" : dr["Description"].ToString();
                        }
                        else
                        {
                            Response.Redirect("MyPlants.aspx");
                        }
                    }
                }
            }
        }

        protected void btnUpdatePlant_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid || Session["UserId"] == null) return;

            int userId = Convert.ToInt32(Session["UserId"]);
            int plantId;
            if (!int.TryParse(Request.QueryString["id"], out plantId))
            {
                Response.Redirect("MyPlants.aspx");
                return;
            }

            string imagePath = DbHelper.ResolvePlantImage(hfCurrentImage.Value);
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
                string fileName = Guid.NewGuid().ToString("N").Substring(0, 8) + ext;
                fuPlantImage.SaveAs(Path.Combine(folder, fileName));
                imagePath = "image/uploads/" + fileName;
            }

            string plantName = txtPlantName.Text.Trim();
            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand(
                    "UPDATE UserPlants SET PlantName = @PlantName, BotanicalName = @BotanicalName, Category = @Category, " +
                    "WateringDays = @WateringDays, SunlightNeeds = @SunlightNeeds, HealthStatus = @HealthStatus, " +
                    "FertilizerSchedule = @Fertilizer, OptimalTemp = @Temp, ImagePath = @ImagePath, Description = @Description " +
                    "WHERE PlantId = @PlantId AND UserId = @UserId", con))
                {
                    cmd.Parameters.AddWithValue("@PlantName", plantName);
                    cmd.Parameters.AddWithValue("@BotanicalName", txtBotanicalName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Category", ddlCategory.SelectedValue);
                    cmd.Parameters.AddWithValue("@WateringDays", Convert.ToInt32(ddlWateringSchedule.SelectedValue));
                    cmd.Parameters.AddWithValue("@SunlightNeeds", ddlSunlight.SelectedValue);
                    cmd.Parameters.AddWithValue("@HealthStatus", ddlHealthStatus.SelectedValue);
                    cmd.Parameters.AddWithValue("@Fertilizer", string.IsNullOrWhiteSpace(txtFertilizer.Text) ? "Once a Month" : txtFertilizer.Text.Trim());
                    cmd.Parameters.AddWithValue("@Temp", string.IsNullOrWhiteSpace(txtOptimalTemp.Text) ? "18°C - 24°C" : txtOptimalTemp.Text.Trim());
                    cmd.Parameters.AddWithValue("@ImagePath", imagePath);
                    cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());
                    cmd.Parameters.AddWithValue("@PlantId", plantId);
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.ExecuteNonQuery();
                }

                DbHelper.AddNotification(userId, "Plant Updated: " + plantName, "Plant care details were updated.", "Care");
            }

            Response.Redirect("PlantDetails.aspx?id=" + plantId + "&msg=updated");
        }
    }
}
