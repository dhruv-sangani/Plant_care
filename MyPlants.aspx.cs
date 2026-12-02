using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Plant_care
{
    public partial class MyPlants : Page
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
                string msg = Request.QueryString["msg"];
                if (msg == "added")
                    DbHelper.ShowAlert(lblMsg, "New plant added to your collection and watering reminder created!");
                else if (msg == "deleted")
                    DbHelper.ShowAlert(lblMsg, "Plant removed from your collection.");

                ViewState["ActiveCategory"] = "All";
                BindPlants("All");
            }
        }

        private void BindPlants(string category)
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            string health = ddlHealthFilter.SelectedValue;
            string sun = ddlSunlightFilter.SelectedValue;

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();

                lblAllCount.Text = CountByCategory(con, userId, null).ToString();
                lblIndoorCount.Text = CountByCategory(con, userId, "Indoor").ToString();
                lblOutdoorCount.Text = CountByCategory(con, userId, "Outdoor").ToString();
                lblSucculentCount.Text = CountByCategory(con, userId, "Succulent").ToString();
                lblHangingCount.Text = CountByCategory(con, userId, "Hanging").ToString();

                string query = "SELECT PlantId, PlantName, ISNULL(BotanicalName,'') AS BotanicalName, Category, HealthStatus, ImagePath FROM UserPlants WHERE UserId = @UserId";
                if (!string.Equals(category, "All", StringComparison.OrdinalIgnoreCase))
                    query += " AND Category = @Category";
                if (!string.Equals(health, "All", StringComparison.OrdinalIgnoreCase))
                    query += " AND HealthStatus = @HealthStatus";
                if (!string.Equals(sun, "All", StringComparison.OrdinalIgnoreCase))
                    query += " AND SunlightNeeds = @SunlightNeeds";
                query += " ORDER BY PlantId DESC";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    if (!string.Equals(category, "All", StringComparison.OrdinalIgnoreCase))
                        cmd.Parameters.AddWithValue("@Category", category);
                    if (!string.Equals(health, "All", StringComparison.OrdinalIgnoreCase))
                        cmd.Parameters.AddWithValue("@HealthStatus", health);
                    if (!string.Equals(sun, "All", StringComparison.OrdinalIgnoreCase))
                        cmd.Parameters.AddWithValue("@SunlightNeeds", sun);

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        dt.Columns.Add("ResolvedImage", typeof(string));
                        foreach (DataRow row in dt.Rows)
                        {
                            row["ResolvedImage"] = DbHelper.ResolvePlantImage(row["ImagePath"]);
                        }

                        rptMyPlants.DataSource = dt;
                        rptMyPlants.DataBind();
                        lblEmpty.Visible = (dt.Rows.Count == 0);
                    }
                }
            }
        }

        private int CountByCategory(SqlConnection con, int userId, string category)
        {
            string sql = string.IsNullOrEmpty(category)
                ? "SELECT COUNT(*) FROM UserPlants WHERE UserId = @UserId"
                : "SELECT COUNT(*) FROM UserPlants WHERE UserId = @UserId AND Category = @Category";
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@UserId", userId);
                if (!string.IsNullOrEmpty(category))
                    cmd.Parameters.AddWithValue("@Category", category);
                return Convert.ToInt32(cmd.ExecuteScalar());
            }
        }

        protected void FilterTab_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            string cat = btn.CommandArgument;
            ViewState["ActiveCategory"] = cat;

            lnkAll.CssClass = cat == "All" ? "plant-tab active" : "plant-tab";
            lnkIndoor.CssClass = cat == "Indoor" ? "plant-tab active" : "plant-tab";
            lnkOutdoor.CssClass = cat == "Outdoor" ? "plant-tab active" : "plant-tab";
            lnkSucculent.CssClass = cat == "Succulent" ? "plant-tab active" : "plant-tab";
            lnkHanging.CssClass = cat == "Hanging" ? "plant-tab active" : "plant-tab";

            BindPlants(cat);
        }

        protected void btnToggleFilter_Click(object sender, EventArgs e)
        {
            pnlFilters.Visible = !pnlFilters.Visible;
        }

        protected void btnApplyFilter_Click(object sender, EventArgs e)
        {
            string cat = ViewState["ActiveCategory"] != null ? ViewState["ActiveCategory"].ToString() : "All";
            BindPlants(cat);
        }

        protected void btnResetFilter_Click(object sender, EventArgs e)
        {
            ddlHealthFilter.SelectedValue = "All";
            ddlSunlightFilter.SelectedValue = "All";
            string cat = ViewState["ActiveCategory"] != null ? ViewState["ActiveCategory"].ToString() : "All";
            BindPlants(cat);
        }

        public string GetStatusClass(string status)
        {
            if (status.Equals("Needs Water", StringComparison.OrdinalIgnoreCase)) return "status-badge status-warning";
            if (status.Equals("Critical", StringComparison.OrdinalIgnoreCase)) return "status-badge status-danger";
            return "status-badge status-active";
        }
    }
}
