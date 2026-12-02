using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Plant_care
{
    public partial class AdminNotifications : Page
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
                LoadAll();
            }
        }

        private void LoadAll()
        {
            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();

                using (SqlCommand msgCmd = new SqlCommand(
                    "SELECT TOP 30 MessageId, SenderName, SenderEmail, ISNULL(Subject,'(No Subject)') AS Subject, MessageText, ISNULL(IsRead,0) AS IsRead, SentAt " +
                    "FROM ContactMessages ORDER BY MessageId DESC", con))
                using (SqlDataAdapter daMsg = new SqlDataAdapter(msgCmd))
                {
                    DataTable dtMsg = new DataTable();
                    daMsg.Fill(dtMsg);
                    rptMessages.DataSource = dtMsg;
                    rptMessages.DataBind();
                    lblNoMessages.Visible = (dtMsg.Rows.Count == 0);
                }

                using (SqlCommand cmd = new SqlCommand(
                    "SELECT TOP 30 n.NotificationId, n.Title, n.Description, n.NotifType, ISNULL(n.IsRead,0) AS IsRead, n.CreatedAt, ISNULL(u.FullName, '') AS UserName " +
                    "FROM Notifications n LEFT JOIN Users u ON n.UserId = u.UserId " +
                    "ORDER BY n.NotificationId DESC", con))
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    rptNotifications.DataSource = dt;
                    rptNotifications.DataBind();
                    lblNoNotif.Visible = (dt.Rows.Count == 0);
                }
            }
        }

        protected void rptMessages_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int msgId = Convert.ToInt32(e.CommandArgument);
            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                if (e.CommandName == "MarkReadMsg")
                {
                    using (SqlCommand cmd = new SqlCommand("UPDATE ContactMessages SET IsRead = 1 WHERE MessageId = @Id", con))
                    {
                        cmd.Parameters.AddWithValue("@Id", msgId);
                        cmd.ExecuteNonQuery();
                    }
                    DbHelper.ShowAlert(lblMsg, "Message marked as read.");
                }
                else if (e.CommandName == "DeleteMsg")
                {
                    using (SqlCommand cmd = new SqlCommand("DELETE FROM ContactMessages WHERE MessageId = @Id", con))
                    {
                        cmd.Parameters.AddWithValue("@Id", msgId);
                        cmd.ExecuteNonQuery();
                    }
                    DbHelper.ShowAlert(lblMsg, "Contact inquiry deleted.");
                }
            }
            LoadAll();
        }

        protected void btnMarkAllNotifsRead_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                new SqlCommand("UPDATE Notifications SET IsRead = 1", con).ExecuteNonQuery();
                new SqlCommand("UPDATE ContactMessages SET IsRead = 1", con).ExecuteNonQuery();
            }
            DbHelper.ShowAlert(lblMsg, "All notifications and inquiries marked as read.");
            LoadAll();
        }

        protected void rptNotifications_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteNotif")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
                {
                    con.Open();
                    using (SqlCommand cmd = new SqlCommand("DELETE FROM Notifications WHERE NotificationId = @Id", con))
                    {
                        cmd.Parameters.AddWithValue("@Id", id);
                        cmd.ExecuteNonQuery();
                    }
                }
                DbHelper.ShowAlert(lblMsg, "Notification log deleted.");
                LoadAll();
            }
        }
    }
}
