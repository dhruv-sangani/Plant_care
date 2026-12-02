using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Plant_care
{
    public partial class Dashboard : Page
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
                LoadDashboard();
            }
        }

        private void LoadDashboard()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();

                using (SqlCommand cmdPlantsCount = new SqlCommand("SELECT COUNT(*) FROM UserPlants WHERE UserId = @UserId", con))
                {
                    cmdPlantsCount.Parameters.AddWithValue("@UserId", userId);
                    lblTotalPlants.Text = cmdPlantsCount.ExecuteScalar().ToString();
                }

                using (SqlCommand cmdRemCount = new SqlCommand("SELECT COUNT(*) FROM Reminders WHERE UserId = @UserId AND IsCompleted = 0", con))
                {
                    cmdRemCount.Parameters.AddWithValue("@UserId", userId);
                    lblRemindersCount.Text = cmdRemCount.ExecuteScalar().ToString();
                }

                using (SqlCommand cmdTipsCount = new SqlCommand("SELECT COUNT(*) FROM CareTips", con))
                {
                    lblCareTipsCount.Text = cmdTipsCount.ExecuteScalar().ToString();
                }

                using (SqlCommand cmdDoneCount = new SqlCommand("SELECT COUNT(*) FROM Reminders WHERE UserId = @UserId AND IsCompleted = 1", con))
                {
                    cmdDoneCount.Parameters.AddWithValue("@UserId", userId);
                    lblTasksDone.Text = cmdDoneCount.ExecuteScalar().ToString();
                }

                using (SqlCommand cmdRem = new SqlCommand(
                    "SELECT TOP 4 ReminderId, Title, TaskType, ReminderDate, ReminderTime FROM Reminders WHERE UserId = @UserId AND IsCompleted = 0 ORDER BY ReminderDate ASC, ReminderId DESC", con))
                {
                    cmdRem.Parameters.AddWithValue("@UserId", userId);
                    using (SqlDataAdapter daRem = new SqlDataAdapter(cmdRem))
                    {
                        DataTable dtRem = new DataTable();
                        daRem.Fill(dtRem);
                        rptReminders.DataSource = dtRem;
                        rptReminders.DataBind();
                        lblNoReminders.Visible = (dtRem.Rows.Count == 0);
                    }
                }

                using (SqlCommand cmdPlants = new SqlCommand(
                    "SELECT TOP 4 PlantId, PlantName, Category, HealthStatus, ImagePath FROM UserPlants WHERE UserId = @UserId ORDER BY PlantId DESC", con))
                {
                    cmdPlants.Parameters.AddWithValue("@UserId", userId);
                    using (SqlDataAdapter daPlants = new SqlDataAdapter(cmdPlants))
                    {
                        DataTable dtPlants = new DataTable();
                        daPlants.Fill(dtPlants);
                        dtPlants.Columns.Add("ResolvedImage", typeof(string));
                        foreach (DataRow r in dtPlants.Rows)
                        {
                            r["ResolvedImage"] = DbHelper.ResolvePlantImage(r["ImagePath"]);
                        }
                        rptPlants.DataSource = dtPlants;
                        rptPlants.DataBind();
                        lblNoPlants.Visible = (dtPlants.Rows.Count == 0);
                    }
                }
            }
        }

        protected void rptReminders_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Complete" && Session["UserId"] != null)
            {
                int reminderId = Convert.ToInt32(e.CommandArgument);
                int userId = Convert.ToInt32(Session["UserId"]);

                using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
                {
                    con.Open();

                    int? plantId = null;
                    string taskType = "";
                    string title = "";
                    using (SqlCommand getCmd = new SqlCommand("SELECT PlantId, TaskType, Title FROM Reminders WHERE ReminderId = @Id AND UserId = @UserId", con))
                    {
                        getCmd.Parameters.AddWithValue("@Id", reminderId);
                        getCmd.Parameters.AddWithValue("@UserId", userId);
                        using (SqlDataReader dr = getCmd.ExecuteReader())
                        {
                            if (dr.Read())
                            {
                                if (dr["PlantId"] != DBNull.Value) plantId = Convert.ToInt32(dr["PlantId"]);
                                taskType = dr["TaskType"].ToString();
                                title = dr["Title"].ToString();
                            }
                        }
                    }

                    using (SqlCommand cmd = new SqlCommand(
                        "UPDATE Reminders SET IsCompleted = 1, CompletedAt = @Time WHERE ReminderId = @ReminderId AND UserId = @UserId", con))
                    {
                        cmd.Parameters.AddWithValue("@Time", DateTime.Now.ToString("hh:mm tt"));
                        cmd.Parameters.AddWithValue("@ReminderId", reminderId);
                        cmd.Parameters.AddWithValue("@UserId", userId);
                        cmd.ExecuteNonQuery();
                    }

                    if (plantId.HasValue && taskType.Equals("Water", StringComparison.OrdinalIgnoreCase))
                    {
                        using (SqlCommand updPlant = new SqlCommand(
                            "UPDATE UserPlants SET LastWateredDate = CAST(GETDATE() AS DATE), HealthStatus = 'Healthy' WHERE PlantId = @PlantId AND UserId = @UserId", con))
                        {
                            updPlant.Parameters.AddWithValue("@PlantId", plantId.Value);
                            updPlant.Parameters.AddWithValue("@UserId", userId);
                            updPlant.ExecuteNonQuery();
                        }
                    }

                    DbHelper.AddNotification(userId, "Task Completed: " + title, "Marked completed at " + DateTime.Now.ToString("hh:mm tt") + ".", "Care");
                }

                DbHelper.ShowAlert(lblMsg, "Reminder marked as completed!");
                LoadDashboard();
            }
        }
    }
}
