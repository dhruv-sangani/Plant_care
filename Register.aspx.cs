using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace Plant_care
{
    public partial class Register : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && !DbHelper.IsRegistrationOpen())
            {
                pnlRegForm.Visible = false;
                DbHelper.ShowAlert(lblMsg, "New user registrations are currently closed by the administrator.", true);
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!DbHelper.IsRegistrationOpen())
            {
                pnlRegForm.Visible = false;
                DbHelper.ShowAlert(lblMsg, "New user registrations are currently closed by the administrator.", true);
                return;
            }

            if (!Page.IsValid) return;

            string fullName = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string mobile = txtMobile.Text.Trim();
            string password = txtPassword.Text.Trim();

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();

                using (SqlCommand checkCmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Email = @Email", con))
                {
                    checkCmd.Parameters.AddWithValue("@Email", email);
                    if (Convert.ToInt32(checkCmd.ExecuteScalar()) > 0)
                    {
                        DbHelper.ShowAlert(lblMsg, "An account with this email already exists. Please log in.", true);
                        return;
                    }
                }

                int newUserId;
                using (SqlCommand cmd = new SqlCommand(
                    "INSERT INTO Users (FullName, Email, Mobile, Password, Role, Status) VALUES (@FullName, @Email, @Mobile, @Password, @Role, @Status); SELECT SCOPE_IDENTITY();", con))
                {
                    cmd.Parameters.AddWithValue("@FullName", fullName);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Mobile", mobile);
                    cmd.Parameters.AddWithValue("@Password", password);
                    cmd.Parameters.AddWithValue("@Role", "User");
                    cmd.Parameters.AddWithValue("@Status", "Active");
                    newUserId = Convert.ToInt32(cmd.ExecuteScalar());
                }

                DbHelper.AddNotification(
                    newUserId,
                    "Welcome to Plant Care!",
                    "Your account has been created. Start by adding your first plant.",
                    "System");
            }

            Response.Redirect("Login.aspx?msg=registered");
        }
    }
}
