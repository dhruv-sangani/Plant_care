using System;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace Plant_care
{
    public partial class AddPlant : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack && !string.IsNullOrEmpty(Request.QueryString["sysId"]))
            {
                int sysId;
                if (int.TryParse(Request.QueryString["sysId"], out sysId))
                {
                    PrefillFromCatalog(sysId);
                }
            }
        }

        private void PrefillFromCatalog(int sysId)
        {
            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand(
                    "SELECT CommonName, BotanicalName, Category, WateringSchedule, SunlightNeeds, OptimalTemp, ImagePath, Description FROM SystemPlants WHERE SystemPlantId = @Id", con))
                {
                    cmd.Parameters.AddWithValue("@Id", sysId);
                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            txtPlantName.Text = dr["CommonName"].ToString();
                            txtBotanicalName.Text = dr["BotanicalName"] == DBNull.Value ? "" : dr["BotanicalName"].ToString();
                            txtDescription.Text = dr["Description"] == DBNull.Value ? "" : dr["Description"].ToString();
                            txtOptimalTemp.Text = dr["OptimalTemp"] == DBNull.Value ? "18°C - 24°C" : dr["OptimalTemp"].ToString();

                            string cat = dr["Category"].ToString();
                            if (cat.StartsWith("Succulent", StringComparison.OrdinalIgnoreCase)) cat = "Succulent";
                            else if (ddlCategory.Items.FindByValue(cat) == null) cat = "Indoor";
                            ddlCategory.SelectedValue = cat;

                            string sched = dr["WateringSchedule"].ToString();
                            if (sched.Equals("Daily", StringComparison.OrdinalIgnoreCase)) ddlWateringSchedule.SelectedValue = "1";
                            else if (sched.Equals("TwiceWeek", StringComparison.OrdinalIgnoreCase)) ddlWateringSchedule.SelectedValue = "3";
                            else if (sched.Equals("Weekly", StringComparison.OrdinalIgnoreCase)) ddlWateringSchedule.SelectedValue = "7";
                            else ddlWateringSchedule.SelectedValue = "14";

                            string sun = dr["SunlightNeeds"].ToString().ToLowerInvariant();
                            if (sun.Contains("low")) ddlSunlight.SelectedValue = "Low";
                            else if (sun.Contains("direct")) ddlSunlight.SelectedValue = "Direct";
                            else ddlSunlight.SelectedValue = "Indirect";

                            hfDefaultImage.Value = DbHelper.ResolvePlantImage(dr["ImagePath"]);
                        }
                    }
                }
            }
        }

        protected void btnSavePlant_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid || Session["UserId"] == null) return;

            int userId = Convert.ToInt32(Session["UserId"]);
            string plantName = txtPlantName.Text.Trim();
            string botanicalName = txtBotanicalName.Text.Trim();
            string category = ddlCategory.SelectedValue;
            int wateringDays = Convert.ToInt32(ddlWateringSchedule.SelectedValue);
            string sunlight = ddlSunlight.SelectedValue;
            string healthStatus = ddlHealthStatus.SelectedValue;
            string fertilizer = string.IsNullOrWhiteSpace(txtFertilizer.Text) ? "Once a Month" : txtFertilizer.Text.Trim();
            string optimalTemp = string.IsNullOrWhiteSpace(txtOptimalTemp.Text) ? "18°C - 24°C" : txtOptimalTemp.Text.Trim();
            string description = txtDescription.Text.Trim();
            string imagePath = DbHelper.ResolvePlantImage(hfDefaultImage.Value);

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

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();

                int plantId;
                using (SqlCommand cmd = new SqlCommand(
                    "INSERT INTO UserPlants (UserId, PlantName, BotanicalName, Category, WateringDays, SunlightNeeds, ImagePath, Description, HealthStatus, FertilizerSchedule, OptimalTemp, LastWateredDate) " +
                    "VALUES (@UserId, @PlantName, @BotanicalName, @Category, @WateringDays, @SunlightNeeds, @ImagePath, @Description, @HealthStatus, @Fertilizer, @Temp, CAST(GETDATE() AS DATE)); SELECT SCOPE_IDENTITY();", con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.Parameters.AddWithValue("@PlantName", plantName);
                    cmd.Parameters.AddWithValue("@BotanicalName", botanicalName);
                    cmd.Parameters.AddWithValue("@Category", category);
                    cmd.Parameters.AddWithValue("@WateringDays", wateringDays);
                    cmd.Parameters.AddWithValue("@SunlightNeeds", sunlight);
                    cmd.Parameters.AddWithValue("@ImagePath", imagePath);
                    cmd.Parameters.AddWithValue("@Description", description);
                    cmd.Parameters.AddWithValue("@HealthStatus", healthStatus);
                    cmd.Parameters.AddWithValue("@Fertilizer", fertilizer);
                    cmd.Parameters.AddWithValue("@Temp", optimalTemp);

                    plantId = Convert.ToInt32(cmd.ExecuteScalar());
                }

                using (SqlCommand remCmd = new SqlCommand(
                    "INSERT INTO Reminders (UserId, PlantId, Title, TaskType, ReminderDate, ReminderTime, IsCompleted) " +
                    "VALUES (@UserId, @PlantId, @Title, @TaskType, DATEADD(DAY, @Days, CAST(GETDATE() AS DATE)), @ReminderTime, 0)", con))
                {
                    remCmd.Parameters.AddWithValue("@UserId", userId);
                    remCmd.Parameters.AddWithValue("@PlantId", plantId);
                    remCmd.Parameters.AddWithValue("@Days", wateringDays);
                    remCmd.Parameters.AddWithValue("@Title", "Water " + plantName);
                    remCmd.Parameters.AddWithValue("@TaskType", "Water");
                    remCmd.Parameters.AddWithValue("@ReminderTime", "09:00 AM");
                    remCmd.ExecuteNonQuery();
                }

                DbHelper.AddNotification(
                    userId,
                    "New Plant Added: " + plantName,
                    "Watering schedule set to every " + wateringDays + " day(s).",
                    "Water");
            }

            Response.Redirect("MyPlants.aspx?msg=added");
        }
    }
}
