using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace Plant_care
{
    public partial class AdminLogin : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Session["UserRole"] != null && Session["UserRole"].ToString().Equals("Admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("AdminDashboard.aspx");
            }
        }

        protected void btnAdminLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string username = txtAdminUser.Text.Trim();
            string password = txtPassword.Text.Trim();

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();

                using (SqlCommand cmd = new SqlCommand(
                    "SELECT AdminId, FullName, Username FROM Admins WHERE (Username = @Username OR Email = @Username) AND Password = @Password", con))
                {
                    cmd.Parameters.AddWithValue("@Username", username);
                    cmd.Parameters.AddWithValue("@Password", password);

                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            Session.Remove("UserId");
                            Session.Remove("UserName");
                            Session.Remove("UserEmail");
                            Session.Remove("AccountRole");
                            Session["UserRole"] = "Admin";
                            Session["AdminId"] = dr["AdminId"].ToString();
                            Session["AdminUser"] = dr["FullName"].ToString();
                            Session["AdminSource"] = "Admins";
                            Response.Redirect("AdminDashboard.aspx");
                            return;
                        }
                    }
                }

                using (SqlCommand userCmd = new SqlCommand(
                    "SELECT UserId, FullName FROM Users WHERE Email = @Email AND Password = @Password AND Role = 'Admin' AND Status = 'Active'", con))
                {
                    userCmd.Parameters.AddWithValue("@Email", username);
                    userCmd.Parameters.AddWithValue("@Password", password);

                    using (SqlDataReader udr = userCmd.ExecuteReader())
                    {
                        if (udr.Read())
                        {
                            Session.Remove("UserId");
                            Session.Remove("UserName");
                            Session.Remove("UserEmail");
                            Session.Remove("AccountRole");
                            Session["UserRole"] = "Admin";
                            Session["AdminId"] = udr["UserId"].ToString();
                            Session["AdminUser"] = udr["FullName"].ToString();
                            Session["AdminSource"] = "Users";
                            Response.Redirect("AdminDashboard.aspx");
                            return;
                        }
                    }
                }
            }

            DbHelper.ShowAlert(lblMsg, "Invalid admin username or password.", true);
        }
    }
}
