using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace Plant_care
{
    public partial class AdminProfile : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminId"] == null || Session["UserRole"] == null || !Session["UserRole"].ToString().Equals("Admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("AdminLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadAdminProfile();
            }
        }

        private bool IsUsersTableAdmin()
        {
            return Session["AdminSource"] != null && Session["AdminSource"].ToString().Equals("Users", StringComparison.OrdinalIgnoreCase);
        }

        private void LoadAdminProfile()
        {
            int adminId = Convert.ToInt32(Session["AdminId"]);
            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();

                if (!IsUsersTableAdmin())
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT AdminId, FullName, Username, ISNULL(Email,'') AS Email FROM Admins WHERE AdminId = @AdminId", con))
                    {
                        cmd.Parameters.AddWithValue("@AdminId", adminId);
                        using (SqlDataReader dr = cmd.ExecuteReader())
                        {
                            if (dr.Read())
                            {
                                string name = dr["FullName"].ToString();
                                lblProfileHeading.Text = Server.HtmlEncode(name);
                                lblProfileRole.Text = "Administrator Account";
                                txtFullName.Text = name;
                                txtUsername.Text = dr["Username"].ToString();
                                txtAdminEmail.Text = dr["Email"].ToString();
                                txtRole.Text = "Administrator";
                                colAdminEmail.Visible = true;
                                rowExtraUserFields.Visible = false;
                                colOrganization.Visible = false;
                                return;
                            }
                        }
                    }
                }

                using (SqlCommand userCmd = new SqlCommand(
                    "SELECT FullName, Email, Mobile, ISNULL(Location,'') AS Location, Role, ISNULL(Organization,'') AS Organization FROM Users WHERE UserId = @UserId AND Role = 'Admin'", con))
                {
                    userCmd.Parameters.AddWithValue("@UserId", adminId);
                    using (SqlDataReader udr = userCmd.ExecuteReader())
                    {
                        if (udr.Read())
                        {
                            Session["AdminSource"] = "Users";
                            string name = udr["FullName"].ToString();
                            lblProfileHeading.Text = Server.HtmlEncode(name);
                            lblProfileRole.Text = Server.HtmlEncode(udr["Role"].ToString()) + " Account";
                            txtFullName.Text = name;
                            txtUsername.Text = udr["Email"].ToString();
                            txtContact.Text = udr["Mobile"].ToString();
                            txtLocation.Text = udr["Location"].ToString();
                            txtRole.Text = udr["Role"].ToString();
                            txtOrg.Text = udr["Organization"].ToString();
                            colAdminEmail.Visible = false;
                            rowExtraUserFields.Visible = true;
                            colOrganization.Visible = true;
                        }
                    }
                }
            }
        }

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid || Session["AdminId"] == null) return;

            int adminId = Convert.ToInt32(Session["AdminId"]);
            string fullName = txtFullName.Text.Trim();
            string username = txtUsername.Text.Trim();

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();

                if (IsUsersTableAdmin())
                {
                    using (SqlCommand dup = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Email = @Email AND UserId <> @Id", con))
                    {
                        dup.Parameters.AddWithValue("@Email", username);
                        dup.Parameters.AddWithValue("@Id", adminId);
                        if (Convert.ToInt32(dup.ExecuteScalar()) > 0)
                        {
                            DbHelper.ShowAlert(lblMsg, "Another user already uses that email.", true);
                            return;
                        }
                    }

                    using (SqlCommand cmd = new SqlCommand(
                        "UPDATE Users SET FullName = @FullName, Email = @Email, Mobile = @Mobile, Location = @Location, Organization = @Organization WHERE UserId = @UserId AND Role = 'Admin'", con))
                    {
                        cmd.Parameters.AddWithValue("@FullName", fullName);
                        cmd.Parameters.AddWithValue("@Email", username);
                        cmd.Parameters.AddWithValue("@Mobile", txtContact.Text.Trim());
                        cmd.Parameters.AddWithValue("@Location", txtLocation.Text.Trim());
                        cmd.Parameters.AddWithValue("@Organization", txtOrg.Text.Trim());
                        cmd.Parameters.AddWithValue("@UserId", adminId);
                        cmd.ExecuteNonQuery();
                    }
                }
                else
                {
                    using (SqlCommand dup = new SqlCommand("SELECT COUNT(*) FROM Admins WHERE Username = @Username AND AdminId <> @Id", con))
                    {
                        dup.Parameters.AddWithValue("@Username", username);
                        dup.Parameters.AddWithValue("@Id", adminId);
                        if (Convert.ToInt32(dup.ExecuteScalar()) > 0)
                        {
                            DbHelper.ShowAlert(lblMsg, "Another admin already uses that username.", true);
                            return;
                        }
                    }

                    using (SqlCommand cmd = new SqlCommand(
                        "UPDATE Admins SET FullName = @FullName, Username = @Username, Email = @Email WHERE AdminId = @AdminId", con))
                    {
                        cmd.Parameters.AddWithValue("@FullName", fullName);
                        cmd.Parameters.AddWithValue("@Username", username);
                        cmd.Parameters.AddWithValue("@Email", txtAdminEmail.Text.Trim());
                        cmd.Parameters.AddWithValue("@AdminId", adminId);
                        cmd.ExecuteNonQuery();
                    }
                }
            }

            Session["AdminUser"] = fullName;
            lblProfileHeading.Text = Server.HtmlEncode(fullName);
            DbHelper.ShowAlert(lblMsg, "Admin profile changes saved successfully!");
        }
    }
}
