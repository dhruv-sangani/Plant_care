using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;

namespace Plant_care
{
    public partial class AdminDashboard : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardStats();
            }
        }

        private void LoadDashboardStats()
        {
            int usersCount = 0;
            int sysPlantsCount = 0;
            int userPlantsCount = 0;
            int categoriesCount = 0;
            int remindersCount = 0;
            int messagesCount = 0;

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();

                usersCount = Convert.ToInt32(new SqlCommand("SELECT COUNT(*) FROM Users", con).ExecuteScalar());
                sysPlantsCount = Convert.ToInt32(new SqlCommand("SELECT COUNT(*) FROM SystemPlants", con).ExecuteScalar());
                userPlantsCount = Convert.ToInt32(new SqlCommand("SELECT COUNT(*) FROM UserPlants", con).ExecuteScalar());
                categoriesCount = Convert.ToInt32(new SqlCommand("SELECT COUNT(*) FROM Categories", con).ExecuteScalar());
                remindersCount = Convert.ToInt32(new SqlCommand("SELECT COUNT(*) FROM Reminders", con).ExecuteScalar());
                messagesCount = Convert.ToInt32(new SqlCommand("SELECT COUNT(*) FROM ContactMessages", con).ExecuteScalar());

                lblTotalUsers.Text = usersCount.ToString();
                lblTotalPlants.Text = sysPlantsCount.ToString();
                lblDonutTotal.Text = sysPlantsCount.ToString();
                lblTotalCategories.Text = categoriesCount.ToString();
                lblTotalReminders.Text = remindersCount.ToString();

                // Bar chart from live table counts
                DataTable dtBars = new DataTable();
                dtBars.Columns.Add("MetricLabel", typeof(string));
                dtBars.Columns.Add("CountValue", typeof(int));
                dtBars.Columns.Add("BarHeightPx", typeof(int));

                var metrics = new[]
                {
                    new { Label = "Users", Val = usersCount },
                    new { Label = "Catalog", Val = sysPlantsCount },
                    new { Label = "MyPlants", Val = userPlantsCount },
                    new { Label = "Categories", Val = categoriesCount },
                    new { Label = "Reminders", Val = remindersCount },
                    new { Label = "Inquiries", Val = messagesCount }
                };

                int maxVal = 1;
                foreach (var m in metrics)
                {
                    if (m.Val > maxVal) maxVal = m.Val;
                }

                foreach (var m in metrics)
                {
                    int height = m.Val == 0 ? 12 : Math.Max(22, (int)Math.Round((double)m.Val / maxVal * 150));
                    dtBars.Rows.Add(m.Label, m.Val, height);
                }

                rptOverviewBars.DataSource = dtBars;
                rptOverviewBars.DataBind();

                // Donut chart from live SystemPlants breakdown
                var catCounts = new List<KeyValuePair<string, int>>();
                using (SqlCommand catCmd = new SqlCommand("SELECT Category, COUNT(*) AS Cnt FROM SystemPlants GROUP BY Category ORDER BY Cnt DESC", con))
                using (SqlDataReader dr = catCmd.ExecuteReader())
                {
                    while (dr.Read())
                    {
                        catCounts.Add(new KeyValuePair<string, int>(dr["Category"].ToString(), Convert.ToInt32(dr["Cnt"])));
                    }
                }

                string[] palette = { "#2E7D32", "#14422E", "#4ADE80", "#0284C7", "#D97706", "#8B5CF6" };
                if (catCounts.Count == 0 || sysPlantsCount == 0)
                {
                    donutBox.Attributes["style"] = "background: #E5E7EB;";
                    litCategoryLegend.Text = "<span>No plants in catalog yet</span>";
                }
                else
                {
                    StringBuilder grad = new StringBuilder("background: conic-gradient(");
                    StringBuilder legend = new StringBuilder();
                    double currentPct = 0;

                    for (int i = 0; i < catCounts.Count; i++)
                    {
                        string color = palette[i % palette.Length];
                        double pct = (double)catCounts[i].Value / sysPlantsCount * 100.0;
                        double endPct = (i == catCounts.Count - 1) ? 100.0 : currentPct + pct;

                        if (i > 0) grad.Append(", ");
                        grad.AppendFormat(System.Globalization.CultureInfo.InvariantCulture, "{0} {1:F1}% {2:F1}%", color, currentPct, endPct);

                        legend.AppendFormat(
                            "<span><span class=\"legend-indicator\" style=\"background:{0};\"></span>{1} ({2:F0}%)</span>",
                            color, Server.HtmlEncode(catCounts[i].Key), pct);

                        currentPct = endPct;
                    }
                    grad.Append(");");
                    donutBox.Attributes["style"] = grad.ToString();
                    litCategoryLegend.Text = legend.ToString();
                }
            }
        }
    }
}
