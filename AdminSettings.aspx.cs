using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Web.UI;

namespace Plant_care
{
    public partial class AdminSettings : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserRole"] == null || !Session["UserRole"].ToString().Equals("Admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("AdminLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadSettings();
            }
        }

        private void LoadSettings()
        {
            Dictionary<string, string> settings = DbHelper.GetAllSettings();

            txtAppName.Text = settings.ContainsKey("AppName") ? settings["AppName"] : "Plant Care Portal";
            txtSupportEmail.Text = settings.ContainsKey("SupportEmail") ? settings["SupportEmail"] : "support@plantcare.org";

            string lang = settings.ContainsKey("Language") ? settings["Language"] : "en";
            if (ddlLanguage.Items.FindByValue(lang) != null) ddlLanguage.SelectedValue = lang;

            string tz = settings.ContainsKey("Timezone") ? settings["Timezone"] : "IST";
            if (ddlTimezone.Items.FindByValue(tz) != null) ddlTimezone.SelectedValue = tz;

            chkRegOpen.Checked = !settings.ContainsKey("RegistrationOpen") || settings["RegistrationOpen"].Equals("True", StringComparison.OrdinalIgnoreCase);
            chkWaterAlerts.Checked = !settings.ContainsKey("WaterAlerts") || settings["WaterAlerts"].Equals("True", StringComparison.OrdinalIgnoreCase);
            chkWeatherTips.Checked = !settings.ContainsKey("WeatherTips") || settings["WeatherTips"].Equals("True", StringComparison.OrdinalIgnoreCase);
            chkMaintenanceMode.Checked = settings.ContainsKey("MaintenanceMode") && settings["MaintenanceMode"].Equals("True", StringComparison.OrdinalIgnoreCase);
        }

        protected void btnSaveSettings_Click(object sender, EventArgs e)
        {
            string appName = string.IsNullOrWhiteSpace(txtAppName.Text) ? "Plant Care Portal" : txtAppName.Text.Trim();
            string supportEmail = string.IsNullOrWhiteSpace(txtSupportEmail.Text) ? "support@plantcare.org" : txtSupportEmail.Text.Trim();

            DbHelper.SetSetting("AppName", appName);
            DbHelper.SetSetting("SupportEmail", supportEmail);
            DbHelper.SetSetting("Language", ddlLanguage.SelectedValue);
            DbHelper.SetSetting("Timezone", ddlTimezone.SelectedValue);
            DbHelper.SetSetting("RegistrationOpen", chkRegOpen.Checked ? "True" : "False");
            DbHelper.SetSetting("WaterAlerts", chkWaterAlerts.Checked ? "True" : "False");
            DbHelper.SetSetting("WeatherTips", chkWeatherTips.Checked ? "True" : "False");
            DbHelper.SetSetting("MaintenanceMode", chkMaintenanceMode.Checked ? "True" : "False");

            DbHelper.ShowAlert(lblMsg, "System settings saved successfully!");
        }

        protected void btnChangeAdminPwd_Click(object sender, EventArgs e)
        {
            if (Session["AdminId"] == null) return;

            string cur = txtCurAdminPwd.Text.Trim();
            string newPwd = txtNewAdminPwd.Text.Trim();
            string confirm = txtConfirmAdminPwd.Text.Trim();

            if (string.IsNullOrEmpty(cur) || string.IsNullOrEmpty(newPwd))
            {
                DbHelper.ShowAlert(lblMsg, "Please enter current and new passwords.", true);
                return;
            }
            if (newPwd != confirm)
            {
                DbHelper.ShowAlert(lblMsg, "New password and confirmation do not match.", true);
                return;
            }

            int adminId = Convert.ToInt32(Session["AdminId"]);
            bool isUsersAdmin = Session["AdminSource"] != null && Session["AdminSource"].ToString().Equals("Users", StringComparison.OrdinalIgnoreCase);

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                string checkSql = isUsersAdmin
                    ? "SELECT COUNT(*) FROM Users WHERE UserId = @Id AND Role = 'Admin' AND Password = @Pwd"
                    : "SELECT COUNT(*) FROM Admins WHERE AdminId = @Id AND Password = @Pwd";

                using (SqlCommand checkCmd = new SqlCommand(checkSql, con))
                {
                    checkCmd.Parameters.AddWithValue("@Id", adminId);
                    checkCmd.Parameters.AddWithValue("@Pwd", cur);
                    if (Convert.ToInt32(checkCmd.ExecuteScalar()) == 0)
                    {
                        DbHelper.ShowAlert(lblMsg, "Current admin password is incorrect.", true);
                        return;
                    }
                }

                string updSql = isUsersAdmin
                    ? "UPDATE Users SET Password = @Pwd WHERE UserId = @Id AND Role = 'Admin'"
                    : "UPDATE Admins SET Password = @Pwd WHERE AdminId = @Id";
                using (SqlCommand updCmd = new SqlCommand(updSql, con))
                {
                    updCmd.Parameters.AddWithValue("@Pwd", newPwd);
                    updCmd.Parameters.AddWithValue("@Id", adminId);
                    updCmd.ExecuteNonQuery();
                }
            }

            txtCurAdminPwd.Text = "";
            txtNewAdminPwd.Text = "";
            txtConfirmAdminPwd.Text = "";
            DbHelper.ShowAlert(lblMsg, "Admin password updated successfully!");
        }
    }
}
