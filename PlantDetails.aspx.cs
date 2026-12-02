using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace Plant_care
{
    public partial class PlantDetails : Page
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
                if (Request.QueryString["msg"] == "updated")
                {
                    DbHelper.ShowAlert(lblMsg, "Plant details updated successfully!");
                }
                LoadPlantDetails();
            }
        }

        private void LoadPlantDetails()
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            int plantId;
            if (!int.TryParse(Request.QueryString["id"], out plantId))
            {
                Response.Redirect("MyPlants.aspx");
                return;
            }

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand(
                    "SELECT PlantId, PlantName, ISNULL(BotanicalName,'') AS BotanicalName, Category, WateringDays, SunlightNeeds, ImagePath, Description, HealthStatus, " +
                    "ISNULL(FertilizerSchedule,'Once a Month') AS FertilizerSchedule, ISNULL(OptimalTemp,'18°C - 24°C') AS OptimalTemp, LastWateredDate, AddedDate " +
                    "FROM UserPlants WHERE PlantId = @PlantId AND UserId = @UserId", con))
                {
                    cmd.Parameters.AddWithValue("@PlantId", plantId);
                    cmd.Parameters.AddWithValue("@UserId", userId);

                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            string status = dr["HealthStatus"].ToString();
                            lblPlantName.Text = Server.HtmlEncode(dr["PlantName"].ToString());
                            lblBotanical.Text = string.IsNullOrWhiteSpace(dr["BotanicalName"].ToString()) ? Server.HtmlEncode(dr["Category"].ToString()) + " Plant" : Server.HtmlEncode(dr["BotanicalName"].ToString());
                            lblCategory.Text = Server.HtmlEncode(dr["Category"].ToString());
                            lblStatus.Text = Server.HtmlEncode(status);
                            if (status.Equals("Needs Water", StringComparison.OrdinalIgnoreCase))
                                lblStatus.CssClass = "status-badge status-warning";
                            else if (status.Equals("Critical", StringComparison.OrdinalIgnoreCase))
                                lblStatus.CssClass = "status-badge status-danger";
                            else
                                lblStatus.CssClass = "status-badge status-active";

                            lblAddedDate.Text = Convert.ToDateTime(dr["AddedDate"]).ToString("MMM dd, yyyy");
                            lblLastWatered.Text = dr["LastWateredDate"] == DBNull.Value ? "Not logged yet" : Convert.ToDateTime(dr["LastWateredDate"]).ToString("MMM dd, yyyy");
                            lblWatering.Text = "Every " + dr["WateringDays"] + " Day(s)";
                            lblSunlight.Text = Server.HtmlEncode(dr["SunlightNeeds"].ToString()) + " Light";
                            lblFertilizer.Text = Server.HtmlEncode(dr["FertilizerSchedule"].ToString());
                            lblOptimalTemp.Text = Server.HtmlEncode(dr["OptimalTemp"].ToString());
                            lblDescription.Text = Server.HtmlEncode(dr["Description"].ToString());
                            imgPlant.ImageUrl = DbHelper.ResolvePlantImage(dr["ImagePath"]);
                            lnkEdit.NavigateUrl = "EditPlant.aspx?id=" + plantId;
                        }
                        else
                        {
                            Response.Redirect("MyPlants.aspx");
                        }
                    }
                }
            }
        }

        protected void btnWaterNow_Click(object sender, EventArgs e)
        {
            if (Session["UserId"] == null) return;
            int userId = Convert.ToInt32(Session["UserId"]);
            int plantId;
            if (!int.TryParse(Request.QueryString["id"], out plantId)) return;

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand(
                    "UPDATE UserPlants SET LastWateredDate = CAST(GETDATE() AS DATE), HealthStatus = 'Healthy' WHERE PlantId = @PlantId AND UserId = @UserId", con))
                {
                    cmd.Parameters.AddWithValue("@PlantId", plantId);
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.ExecuteNonQuery();
                }

                DbHelper.AddNotification(userId, "Watering Logged: " + lblPlantName.Text, "Plant marked watered today and status set to Healthy.", "Water");
            }

            DbHelper.ShowAlert(lblMsg, "Watering logged for today! Plant status updated to Healthy.");
            LoadPlantDetails();
        }

        protected void btnDeletePlant_Click(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }
            int userId = Convert.ToInt32(Session["UserId"]);
            int plantId;
            if (!int.TryParse(Request.QueryString["id"], out plantId))
            {
                Response.Redirect("MyPlants.aspx");
                return;
            }

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand remCmd = new SqlCommand("DELETE FROM Reminders WHERE PlantId = @PlantId AND UserId = @UserId", con))
                {
                    remCmd.Parameters.AddWithValue("@PlantId", plantId);
                    remCmd.Parameters.AddWithValue("@UserId", userId);
                    remCmd.ExecuteNonQuery();
                }

                using (SqlCommand cmd = new SqlCommand("DELETE FROM UserPlants WHERE PlantId = @PlantId AND UserId = @UserId", con))
                {
                    cmd.Parameters.AddWithValue("@PlantId", plantId);
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.ExecuteNonQuery();
                }

                DbHelper.AddNotification(userId, "Plant Removed", "A plant and its scheduled reminders were deleted.", "System");
            }

            Response.Redirect("MyPlants.aspx?msg=deleted");
        }
    }
}
