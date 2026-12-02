using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace Plant_care
{
    public partial class UserProfile : Page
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
                LoadProfile();
            }
        }

        private void LoadProfile()
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand(
                    "SELECT FullName, Email, Mobile, ISNULL(Location,'') AS Location, Role, ISNULL(Organization,'') AS Organization FROM Users WHERE UserId = @UserId", con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            string name = dr["FullName"].ToString();
                            lblProfileHeading.Text = Server.HtmlEncode(name);
                            lblProfileRole.Text = Server.HtmlEncode(dr["Role"].ToString()) + " Account";
                            txtFullName.Text = name;
                            txtEmail.Text = dr["Email"].ToString();
                            txtContact.Text = dr["Mobile"].ToString();
                            txtLocation.Text = dr["Location"].ToString();
                            txtRole.Text = dr["Role"].ToString();
                            txtOrg.Text = dr["Organization"].ToString();
                        }
                    }
                }
            }
        }

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid || Session["UserId"] == null) return;

            int userId = Convert.ToInt32(Session["UserId"]);
            string fullName = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();

                using (SqlCommand checkEmail = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Email = @Email AND UserId <> @UserId", con))
                {
                    checkEmail.Parameters.AddWithValue("@Email", email);
                    checkEmail.Parameters.AddWithValue("@UserId", userId);
                    if (Convert.ToInt32(checkEmail.ExecuteScalar()) > 0)
                    {
                        DbHelper.ShowAlert(lblMsg, "Another account already uses that email address.", true);
                        return;
                    }
                }

                using (SqlCommand cmd = new SqlCommand(
                    "UPDATE Users SET FullName = @FullName, Email = @Email, Mobile = @Mobile, Location = @Location, Organization = @Organization WHERE UserId = @UserId", con))
                {
                    cmd.Parameters.AddWithValue("@FullName", fullName);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Mobile", txtContact.Text.Trim());
                    cmd.Parameters.AddWithValue("@Location", txtLocation.Text.Trim());
                    cmd.Parameters.AddWithValue("@Organization", txtOrg.Text.Trim());
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.ExecuteNonQuery();
                }

                DbHelper.AddNotification(userId, "Profile Updated Successfully", "Your account profile details were updated.", "Profile");
            }

            Session["UserName"] = fullName;
            Session["UserEmail"] = email;
            lblProfileHeading.Text = Server.HtmlEncode(fullName);
            DbHelper.ShowAlert(lblMsg, "Profile changes saved successfully!");
        }
    }
}
