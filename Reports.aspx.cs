using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace Plant_care
{
    public partial class Reports : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadReports();
            }
        }

        private void LoadReports()
        {
            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();

                lblActiveUsers.Text = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Status = 'Active'", con).ExecuteScalar().ToString();
                lblUserPlants.Text = new SqlCommand("SELECT COUNT(*) FROM UserPlants", con).ExecuteScalar().ToString();
                lblCompletedTasks.Text = new SqlCommand("SELECT COUNT(*) FROM Reminders WHERE IsCompleted = 1", con).ExecuteScalar().ToString();
                lblContactCount.Text = new SqlCommand("SELECT COUNT(*) FROM ContactMessages", con).ExecuteScalar().ToString();

                // Task type breakdown
                var taskTotals = new Dictionary<string, int>(StringComparer.OrdinalIgnoreCase)
                {
                    { "Water", 0 },
                    { "Fertilize", 0 },
                    { "Prune", 0 },
                    { "Repot", 0 }
                };

                using (SqlCommand cmdTask = new SqlCommand("SELECT TaskType, COUNT(*) AS Cnt FROM Reminders GROUP BY TaskType", con))
                using (SqlDataReader dr = cmdTask.ExecuteReader())
                {
                    while (dr.Read())
                    {
                        string t = dr["TaskType"].ToString();
                        int cnt = Convert.ToInt32(dr["Cnt"]);
                        taskTotals[t] = cnt;
                    }
                }

                int maxCnt = 1;
                foreach (var kv in taskTotals)
                {
                    if (kv.Value > maxCnt) maxCnt = kv.Value;
                }

                DataTable dtBars = new DataTable();
                dtBars.Columns.Add("TaskType", typeof(string));
                dtBars.Columns.Add("TotalCount", typeof(int));
                dtBars.Columns.Add("BarHeightPx", typeof(int));

                foreach (var kv in taskTotals)
                {
                    int h = kv.Value == 0 ? 12 : Math.Max(24, (int)Math.Round((double)kv.Value / maxCnt * 150));
                    dtBars.Rows.Add(kv.Key, kv.Value, h);
                }

                rptTaskBars.DataSource = dtBars;
                rptTaskBars.DataBind();

                // User plants by category
                using (SqlCommand cmdCat = new SqlCommand("SELECT Category, COUNT(*) AS PlantCount FROM UserPlants GROUP BY Category ORDER BY PlantCount DESC", con))
                using (SqlDataAdapter daCat = new SqlDataAdapter(cmdCat))
                {
                    DataTable dtCat = new DataTable();
                    daCat.Fill(dtCat);
                    rptCategoryReport.DataSource = dtCat;
                    rptCategoryReport.DataBind();
                    lblNoPlantData.Visible = (dtCat.Rows.Count == 0);
                }
            }
        }
    }
}
