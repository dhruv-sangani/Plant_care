using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Plant_care
{
    public partial class ManageUsers : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string msg = Request.QueryString["msg"];
                if (msg == "added")
                    DbHelper.ShowAlert(lblMsg, "New user account created and added to the directory!");
                else if (msg == "updated")
                    DbHelper.ShowAlert(lblMsg, "User account updated successfully!");

                string q = (Request.QueryString["q"] ?? "").Trim();
                txtSearchUser.Text = q;
                BindUsers(q);
            }
        }

        private void BindUsers(string keyword)
        {
            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                string sql = "SELECT UserId, FullName, Email, Role, CreatedAt, Status FROM Users";
                if (!string.IsNullOrWhiteSpace(keyword))
                {
                    sql += " WHERE FullName LIKE @Search OR Email LIKE @Search OR Role LIKE @Search";
                }
                sql += " ORDER BY UserId DESC";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    if (!string.IsNullOrWhiteSpace(keyword))
                    {
                        cmd.Parameters.AddWithValue("@Search", "%" + keyword + "%");
                    }
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        rptUsers.DataSource = dt;
                        rptUsers.DataBind();
                        lblEmpty.Visible = (dt.Rows.Count == 0);
                    }
                }
            }
        }

        protected void btnSearchUser_Click(object sender, EventArgs e)
        {
            BindUsers(txtSearchUser.Text.Trim());
        }

        protected void rptUsers_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int userId = Convert.ToInt32(e.CommandArgument);

            // Prevent deleting or suspending the currently logged-in Admin account if logged in via Users table
            bool isCurrentSelf = Session["AdminSource"] != null
                && Session["AdminSource"].ToString().Equals("Users", StringComparison.OrdinalIgnoreCase)
                && Session["AdminId"] != null
                && Session["AdminId"].ToString() == userId.ToString();

            if (isCurrentSelf)
            {
                DbHelper.ShowAlert(lblMsg, "You cannot delete or suspend your own currently signed-in admin account.", true);
                return;
            }

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();

                if (e.CommandName == "DeleteUser")
                {
                    using (SqlCommand remCmd = new SqlCommand("DELETE FROM Reminders WHERE UserId = @UserId", con))
                    {
                        remCmd.Parameters.AddWithValue("@UserId", userId);
                        remCmd.ExecuteNonQuery();
                    }
                    using (SqlCommand plantCmd = new SqlCommand("DELETE FROM UserPlants WHERE UserId = @UserId", con))
                    {
                        plantCmd.Parameters.AddWithValue("@UserId", userId);
                        plantCmd.ExecuteNonQuery();
                    }
                    using (SqlCommand notifCmd = new SqlCommand("DELETE FROM Notifications WHERE UserId = @UserId", con))
                    {
                        notifCmd.Parameters.AddWithValue("@UserId", userId);
                        notifCmd.ExecuteNonQuery();
                    }
                    using (SqlCommand cmd = new SqlCommand("DELETE FROM Users WHERE UserId = @UserId", con))
                    {
                        cmd.Parameters.AddWithValue("@UserId", userId);
                        cmd.ExecuteNonQuery();
                    }
                    DbHelper.ShowAlert(lblMsg, "User removed successfully from the directory.");
                }
                else if (e.CommandName == "ToggleStatus")
                {
                    using (SqlCommand cmd = new SqlCommand(
                        "UPDATE Users SET Status = CASE WHEN Status = 'Active' THEN 'Suspended' ELSE 'Active' END WHERE UserId = @UserId", con))
                    {
                        cmd.Parameters.AddWithValue("@UserId", userId);
                        cmd.ExecuteNonQuery();
                    }
                    DbHelper.ShowAlert(lblMsg, "User status updated.");
                }
            }

            BindUsers(txtSearchUser.Text.Trim());
        }

        public string GetStatusClass(string status)
        {
            if (status.Equals("Active", StringComparison.OrdinalIgnoreCase)) return "status-badge status-active";
            if (status.Equals("Pending", StringComparison.OrdinalIgnoreCase)) return "status-badge status-warning";
            return "status-badge status-danger";
        }
    }
}
