using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace Plant_care
{
    public partial class Plants : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCatalogPlants();
            }
        }

        private void BindCatalogPlants()
        {
            DataTable dt = new DataTable();
            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand(
                    "SELECT SystemPlantId, CommonName, ISNULL(BotanicalName, '') AS BotanicalName, Category, WateringSchedule, " +
                    "ISNULL(SunlightNeeds, 'Indirect Light') AS SunlightNeeds, ISNULL(OptimalTemp, '18°C - 27°C') AS OptimalTemp, " +
                    "ISNULL(ImagePath, 'image/Money_Plant.png') AS ImagePath, ISNULL(Description, '') AS Description, " +
                    "ISNULL(IsPetFriendly, 0) AS IsPetFriendly, ISNULL(IsAirPurifying, 1) AS IsAirPurifying, ISNULL(CareDifficulty, 'Easy') AS CareDifficulty " +
                    "FROM SystemPlants ORDER BY SystemPlantId ASC", con))
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    da.Fill(dt);
                }
            }

            dt.Columns.Add("FilterTags", typeof(string));
            dt.Columns.Add("WateringDaysNumeric", typeof(int));
            dt.Columns.Add("WateringLabel", typeof(string));

            foreach (DataRow row in dt.Rows)
            {
                row["ImagePath"] = DbHelper.ResolvePlantImage(row["ImagePath"]);

                var tags = new List<string>();
                string sun = row["SunlightNeeds"].ToString().ToLowerInvariant();
                if (sun.Contains("low")) tags.Add("low-light");
                if (sun.Contains("bright") || sun.Contains("direct")) tags.Add("bright-light");
                if (Convert.ToBoolean(row["IsAirPurifying"])) tags.Add("air-purifying");
                if (row["CareDifficulty"].ToString().Equals("Easy", StringComparison.OrdinalIgnoreCase)) tags.Add("easy-to-care");
                if (Convert.ToBoolean(row["IsPetFriendly"])) tags.Add("pet-friendly");
                row["FilterTags"] = string.Join(" ", tags);

                string sched = row["WateringSchedule"].ToString();
                int days = 7;
                string label = "Weekly";
                if (sched.Equals("Daily", StringComparison.OrdinalIgnoreCase)) { days = 1; label = "Every 1-2 Days"; }
                else if (sched.Equals("TwiceWeek", StringComparison.OrdinalIgnoreCase)) { days = 3; label = "Every 3-4 Days"; }
                else if (sched.Equals("Weekly", StringComparison.OrdinalIgnoreCase)) { days = 7; label = "Weekly"; }
                else if (sched.Equals("Biweekly", StringComparison.OrdinalIgnoreCase)) { days = 14; label = "Every 14 Days"; }
                else if (sched.Equals("Monthly", StringComparison.OrdinalIgnoreCase)) { days = 30; label = "Monthly"; }

                row["WateringDaysNumeric"] = days;
                row["WateringLabel"] = label;
            }

            rptCatalogPlants.DataSource = dt;
            rptCatalogPlants.DataBind();
        }
    }
}
