using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace Plant_care
{
    public partial class Settings : Page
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
                LoadPreferences();
            }
        }

        private void LoadPreferences()
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand(
                    "SELECT ISNULL(NotifyWaterAlerts, 1) AS NotifyWaterAlerts, ISNULL(NotifyEmailAlerts, 1) AS NotifyEmailAlerts, ISNULL(NotifyCareTips, 1) AS NotifyCareTips FROM Users WHERE UserId = @UserId", con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            chkWaterAlerts.Checked = Convert.ToBoolean(dr["NotifyWaterAlerts"]);
                            chkEmailAlerts.Checked = Convert.ToBoolean(dr["NotifyEmailAlerts"]);
                            chkCareTips.Checked = Convert.ToBoolean(dr["NotifyCareTips"]);
                        }
                    }
                }
            }
        }

        protected void lnkTogglePassword_Click(object sender, EventArgs e)
        {
            bool show = !pnlChangePassword.Visible;
            pnlChangePassword.Visible = show;
            pnlNotificationsPrefs.Visible = false;
            pnlDeleteAccount.Visible = false;
        }

        protected void lnkTogglePrefs_Click(object sender, EventArgs e)
        {
            bool show = !pnlNotificationsPrefs.Visible;
            pnlNotificationsPrefs.Visible = show;
            pnlChangePassword.Visible = false;
            pnlDeleteAccount.Visible = false;
        }

        protected void lnkToggleDelete_Click(object sender, EventArgs e)
        {
            bool show = !pnlDeleteAccount.Visible;
            pnlDeleteAccount.Visible = show;
            pnlChangePassword.Visible = false;
            pnlNotificationsPrefs.Visible = false;
        }

        protected void btnCancelPanels_Click(object sender, EventArgs e)
        {
            pnlChangePassword.Visible = false;
            pnlNotificationsPrefs.Visible = false;
            pnlDeleteAccount.Visible = false;
        }

        protected void btnUpdatePassword_Click(object sender, EventArgs e)
        {
            if (Session["UserId"] == null) return;
            string currentPwd = txtCurrentPwd.Text.Trim();
            string newPwd = txtNewPwd.Text.Trim();
            string confirmPwd = txtConfirmPwd.Text.Trim();

            if (string.IsNullOrEmpty(currentPwd) || string.IsNullOrEmpty(newPwd))
            {
                DbHelper.ShowAlert(lblMsg, "Please fill in current and new passwords.", true);
                return;
            }
            if (newPwd != confirmPwd)
            {
                DbHelper.ShowAlert(lblMsg, "New password and confirmation do not match.", true);
                return;
            }

            int userId = Convert.ToInt32(Session["UserId"]);
            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand check = new SqlCommand("SELECT COUNT(*) FROM Users WHERE UserId = @UserId AND Password = @Password", con))
                {
                    check.Parameters.AddWithValue("@UserId", userId);
                    check.Parameters.AddWithValue("@Password", currentPwd);
                    if (Convert.ToInt32(check.ExecuteScalar()) == 0)
                    {
                        DbHelper.ShowAlert(lblMsg, "Current password is incorrect.", true);
                        return;
                    }
                }

                using (SqlCommand upd = new SqlCommand("UPDATE Users SET Password = @Password WHERE UserId = @UserId", con))
                {
                    upd.Parameters.AddWithValue("@Password", newPwd);
                    upd.Parameters.AddWithValue("@UserId", userId);
                    upd.ExecuteNonQuery();
                }

                DbHelper.AddNotification(userId, "Password Changed", "Your account password was updated from Settings.", "Security");
            }

            txtCurrentPwd.Text = "";
            txtNewPwd.Text = "";
            txtConfirmPwd.Text = "";
            pnlChangePassword.Visible = false;
            DbHelper.ShowAlert(lblMsg, "Password updated successfully!");
        }

        protected void btnSavePrefs_Click(object sender, EventArgs e)
        {
            if (Session["UserId"] == null) return;
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand(
                    "UPDATE Users SET NotifyWaterAlerts = @Water, NotifyEmailAlerts = @Email, NotifyCareTips = @Tips WHERE UserId = @UserId", con))
                {
                    cmd.Parameters.AddWithValue("@Water", chkWaterAlerts.Checked);
                    cmd.Parameters.AddWithValue("@Email", chkEmailAlerts.Checked);
                    cmd.Parameters.AddWithValue("@Tips", chkCareTips.Checked);
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.ExecuteNonQuery();
                }
            }

            pnlNotificationsPrefs.Visible = false;
            DbHelper.ShowAlert(lblMsg, "Notification preferences saved!");
        }

        protected void btnConfirmDeleteAccount_Click(object sender, EventArgs e)
        {
            if (Session["UserId"] == null) return;
            string pwd = txtDeleteConfirmPwd.Text.Trim();
            if (string.IsNullOrEmpty(pwd))
            {
                DbHelper.ShowAlert(lblMsg, "Please enter your password to confirm account deletion.", true);
                return;
            }

            int userId = Convert.ToInt32(Session["UserId"]);
            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand check = new SqlCommand("SELECT COUNT(*) FROM Users WHERE UserId = @UserId AND Password = @Password", con))
                {
                    check.Parameters.AddWithValue("@UserId", userId);
                    check.Parameters.AddWithValue("@Password", pwd);
                    if (Convert.ToInt32(check.ExecuteScalar()) == 0)
                    {
                        DbHelper.ShowAlert(lblMsg, "Incorrect password. Account was not deleted.", true);
                        return;
                    }
                }

                using (SqlCommand delRem = new SqlCommand("DELETE FROM Reminders WHERE UserId = @UserId", con))
                {
                    delRem.Parameters.AddWithValue("@UserId", userId);
                    delRem.ExecuteNonQuery();
                }
                using (SqlCommand delPlants = new SqlCommand("DELETE FROM UserPlants WHERE UserId = @UserId", con))
                {
                    delPlants.Parameters.AddWithValue("@UserId", userId);
                    delPlants.ExecuteNonQuery();
                }
                using (SqlCommand delNotif = new SqlCommand("DELETE FROM Notifications WHERE UserId = @UserId", con))
                {
                    delNotif.Parameters.AddWithValue("@UserId", userId);
                    delNotif.ExecuteNonQuery();
                }
                using (SqlCommand delUser = new SqlCommand("DELETE FROM Users WHERE UserId = @UserId", con))
                {
                    delUser.Parameters.AddWithValue("@UserId", userId);
                    delUser.ExecuteNonQuery();
                }
            }

            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx?msg=deleted");
        }
    }
}
