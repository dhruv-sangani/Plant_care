using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Plant_care
{
    public partial class Reminders : Page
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
                int year = DateTime.Today.Year;
                int month = DateTime.Today.Month;
                DateTime? selectedDate = null;

                int qY, qM, qD;
                if (int.TryParse(Request.QueryString["y"], out qY) && qY >= 2000 && qY <= 2100) year = qY;
                if (int.TryParse(Request.QueryString["m"], out qM) && qM >= 1 && qM <= 12) month = qM;
                if (int.TryParse(Request.QueryString["d"], out qD) && qD >= 1 && qD <= DateTime.DaysInMonth(year, month))
                {
                    selectedDate = new DateTime(year, month, qD);
                }

                ViewState["CalYear"] = year;
                ViewState["CalMonth"] = month;
                ViewState["SelectedDate"] = selectedDate;

                txtRemDate.Text = (selectedDate ?? DateTime.Today).ToString("yyyy-MM-dd");
                BindPlantDropdown();
                RenderAll();
            }
        }

        private void BindPlantDropdown()
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            ddlPlant.Items.Clear();
            ddlPlant.Items.Add(new ListItem("-- General Reminder --", ""));

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand("SELECT PlantId, PlantName FROM UserPlants WHERE UserId = @UserId ORDER BY PlantName", con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        while (dr.Read())
                        {
                            ddlPlant.Items.Add(new ListItem(dr["PlantName"].ToString(), dr["PlantId"].ToString()));
                        }
                    }
                }
            }
        }

        private void RenderAll()
        {
            int year = Convert.ToInt32(ViewState["CalYear"]);
            int month = Convert.ToInt32(ViewState["CalMonth"]);
            DateTime? selectedDate = ViewState["SelectedDate"] as DateTime?;

            lblMonthYear.Text = new DateTime(year, month, 1).ToString("MMMM yyyy", CultureInfo.InvariantCulture);
            RenderCalendar(year, month, selectedDate);
            BindReminders(selectedDate);
        }

        private void RenderCalendar(int year, int month, DateTime? selectedDate)
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            var eventDays = new HashSet<int>();

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand(
                    "SELECT DISTINCT DAY(ReminderDate) AS D FROM Reminders WHERE UserId = @UserId AND YEAR(ReminderDate) = @Y AND MONTH(ReminderDate) = @M", con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.Parameters.AddWithValue("@Y", year);
                    cmd.Parameters.AddWithValue("@M", month);
                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        while (dr.Read())
                        {
                            eventDays.Add(Convert.ToInt32(dr["D"]));
                        }
                    }
                }
            }

            DateTime firstDay = new DateTime(year, month, 1);
            int startOffset = (int)firstDay.DayOfWeek;
            int daysInMonth = DateTime.DaysInMonth(year, month);
            DateTime today = DateTime.Today;

            StringBuilder sb = new StringBuilder();
            int cell = 0;
            sb.Append("<tr>");

            for (int i = 0; i < startOffset; i++)
            {
                sb.Append("<td></td>");
                cell++;
            }

            for (int day = 1; day <= daysInMonth; day++)
            {
                if (cell > 0 && cell % 7 == 0)
                {
                    sb.Append("</tr><tr>");
                }

                string classes = "calendar-day";
                if (eventDays.Contains(day)) classes += " has-event";
                if (today.Year == year && today.Month == month && today.Day == day) classes += " today";
                if (selectedDate.HasValue && selectedDate.Value.Year == year && selectedDate.Value.Month == month && selectedDate.Value.Day == day)
                    classes += " active";

                string url = string.Format("Reminders.aspx?y={0}&m={1}&d={2}", year, month, day);
                sb.AppendFormat("<td><a href=\"{0}\" class=\"{1}\">{2}</a></td>", url, classes, day);
                cell++;
            }

            while (cell % 7 != 0)
            {
                sb.Append("<td></td>");
                cell++;
            }

            sb.Append("</tr>");
            litCalendarBody.Text = sb.ToString();
        }

        private void BindReminders(DateTime? selectedDate)
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            if (selectedDate.HasValue)
            {
                lblListHeading.Text = "Reminders for " + selectedDate.Value.ToString("MMM dd, yyyy");
                lnkShowAll.Visible = true;
            }
            else
            {
                lblListHeading.Text = "All Reminders";
                lnkShowAll.Visible = false;
            }

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                string sql = "SELECT ReminderId, Title, TaskType, ReminderDate, ReminderTime, IsCompleted, ISNULL(CompletedAt, '') AS CompletedAt " +
                             "FROM Reminders WHERE UserId = @UserId";
                if (selectedDate.HasValue)
                {
                    sql += " AND ReminderDate = @RemDate";
                }
                sql += " ORDER BY IsCompleted ASC, ReminderDate ASC, ReminderId DESC";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    if (selectedDate.HasValue)
                    {
                        cmd.Parameters.AddWithValue("@RemDate", selectedDate.Value.Date);
                    }

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        rptReminders.DataSource = dt;
                        rptReminders.DataBind();
                        lblNoReminders.Visible = (dt.Rows.Count == 0);
                    }
                }
            }
        }

        protected void lnkPrevMonth_Click(object sender, EventArgs e)
        {
            DateTime current = new DateTime(Convert.ToInt32(ViewState["CalYear"]), Convert.ToInt32(ViewState["CalMonth"]), 1).AddMonths(-1);
            ViewState["CalYear"] = current.Year;
            ViewState["CalMonth"] = current.Month;
            ViewState["SelectedDate"] = null;
            RenderAll();
        }

        protected void lnkNextMonth_Click(object sender, EventArgs e)
        {
            DateTime current = new DateTime(Convert.ToInt32(ViewState["CalYear"]), Convert.ToInt32(ViewState["CalMonth"]), 1).AddMonths(1);
            ViewState["CalYear"] = current.Year;
            ViewState["CalMonth"] = current.Month;
            ViewState["SelectedDate"] = null;
            RenderAll();
        }

        protected void lnkTodayMonth_Click(object sender, EventArgs e)
        {
            ViewState["CalYear"] = DateTime.Today.Year;
            ViewState["CalMonth"] = DateTime.Today.Month;
            ViewState["SelectedDate"] = null;
            RenderAll();
        }

        protected void lnkShowAll_Click(object sender, EventArgs e)
        {
            ViewState["SelectedDate"] = null;
            RenderAll();
        }

        protected void rptReminders_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (Session["UserId"] == null) return;
            int reminderId = Convert.ToInt32(e.CommandArgument);
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                if (e.CommandName == "Complete")
                {
                    using (SqlCommand cmd = new SqlCommand(
                        "UPDATE Reminders SET IsCompleted = 1, CompletedAt = @Time WHERE ReminderId = @ReminderId AND UserId = @UserId", con))
                    {
                        cmd.Parameters.AddWithValue("@Time", DateTime.Now.ToString("hh:mm tt"));
                        cmd.Parameters.AddWithValue("@ReminderId", reminderId);
                        cmd.Parameters.AddWithValue("@UserId", userId);
                        cmd.ExecuteNonQuery();
                    }
                    DbHelper.ShowAlert(lblMsg, "Reminder marked as completed!");
                }
                else if (e.CommandName == "Reopen")
                {
                    using (SqlCommand cmd = new SqlCommand(
                        "UPDATE Reminders SET IsCompleted = 0, CompletedAt = NULL WHERE ReminderId = @ReminderId AND UserId = @UserId", con))
                    {
                        cmd.Parameters.AddWithValue("@ReminderId", reminderId);
                        cmd.Parameters.AddWithValue("@UserId", userId);
                        cmd.ExecuteNonQuery();
                    }
                    DbHelper.ShowAlert(lblMsg, "Reminder reopened.");
                }
                else if (e.CommandName == "DeleteReminder")
                {
                    using (SqlCommand cmd = new SqlCommand("DELETE FROM Reminders WHERE ReminderId = @ReminderId AND UserId = @UserId", con))
                    {
                        cmd.Parameters.AddWithValue("@ReminderId", reminderId);
                        cmd.Parameters.AddWithValue("@UserId", userId);
                        cmd.ExecuteNonQuery();
                    }
                    DbHelper.ShowAlert(lblMsg, "Reminder deleted.");
                }
            }

            RenderAll();
        }

        protected void btnShowAddReminder_Click(object sender, EventArgs e)
        {
            pnlAddReminder.Visible = true;
            btnShowAddReminder.Visible = false;
        }

        protected void btnCancelReminder_Click(object sender, EventArgs e)
        {
            pnlAddReminder.Visible = false;
            btnShowAddReminder.Visible = true;
        }

        protected void btnSaveReminder_Click(object sender, EventArgs e)
        {
            if (Session["UserId"] == null) return;
            if (string.IsNullOrWhiteSpace(txtRemTitle.Text))
            {
                DbHelper.ShowAlert(lblMsg, "Please enter a reminder title.", true);
                return;
            }

            DateTime remDate;
            if (!DateTime.TryParse(txtRemDate.Text, out remDate))
            {
                remDate = DateTime.Today;
            }

            int userId = Convert.ToInt32(Session["UserId"]);
            object plantIdParam = DBNull.Value;
            int pId;
            if (int.TryParse(ddlPlant.SelectedValue, out pId))
            {
                plantIdParam = pId;
            }

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand(
                    "INSERT INTO Reminders (UserId, PlantId, Title, TaskType, ReminderDate, ReminderTime, IsCompleted) " +
                    "VALUES (@UserId, @PlantId, @Title, @TaskType, @RemDate, @ReminderTime, 0)", con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.Parameters.AddWithValue("@PlantId", plantIdParam);
                    cmd.Parameters.AddWithValue("@Title", txtRemTitle.Text.Trim());
                    cmd.Parameters.AddWithValue("@TaskType", ddlTaskType.SelectedValue);
                    cmd.Parameters.AddWithValue("@RemDate", remDate.Date);
                    cmd.Parameters.AddWithValue("@ReminderTime", string.IsNullOrWhiteSpace(txtRemTime.Text) ? "09:00 AM" : txtRemTime.Text.Trim());
                    cmd.ExecuteNonQuery();
                }

                DbHelper.AddNotification(userId, "Reminder Scheduled: " + txtRemTitle.Text.Trim(), "Scheduled for " + remDate.ToString("MMM dd, yyyy") + ".", "Water");
            }

            txtRemTitle.Text = "";
            pnlAddReminder.Visible = false;
            btnShowAddReminder.Visible = true;
            ViewState["CalYear"] = remDate.Year;
            ViewState["CalMonth"] = remDate.Month;
            ViewState["SelectedDate"] = null;

            DbHelper.ShowAlert(lblMsg, "Reminder scheduled successfully!");
            RenderAll();
        }
    }
}
