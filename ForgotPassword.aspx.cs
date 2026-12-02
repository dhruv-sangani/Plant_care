using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace Plant_care
{
    public partial class ForgotPassword : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnVerify_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string email = txtEmail.Text.Trim();
            string mobile = txtMobile.Text.Trim();
            string cleanMob = mobile.Replace(" ", "").Replace("-", "").Replace("+", "").Replace("(", "").Replace(")", "");
            if (cleanMob.Length < 8)
            {
                DbHelper.ShowAlert(lblMsg, "Please enter your valid registered mobile number (at least 8 digits).", true);
                return;
            }

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand(
                    "SELECT UserId, FullName FROM Users WHERE Email = @Email AND REPLACE(REPLACE(REPLACE(Mobile, ' ', ''), '-', ''), '+', '') LIKE '%' + @MobileTail", con))
                {
                    string tail = cleanMob.Substring(cleanMob.Length - 8);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@MobileTail", tail);

                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            ViewState["ResetUserId"] = dr["UserId"].ToString();
                            pnlVerify.Visible = false;
                            pnlNewPassword.Visible = true;
                            DbHelper.ShowAlert(lblMsg, "Account verified for " + dr["FullName"] + ". Please enter your new password.");
                            return;
                        }
                    }
                }
            }

            DbHelper.ShowAlert(lblMsg, "No account matched that email and registered mobile number.", true);
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid || ViewState["ResetUserId"] == null) return;

            int userId = Convert.ToInt32(ViewState["ResetUserId"]);
            string newPassword = txtNewPassword.Text.Trim();

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand("UPDATE Users SET Password = @Password WHERE UserId = @UserId", con))
                {
                    cmd.Parameters.AddWithValue("@Password", newPassword);
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.ExecuteNonQuery();
                }

                DbHelper.AddNotification(userId, "Password Reset", "Your account password was reset via Forgot Password.", "Security");
            }

            Response.Redirect("Login.aspx?msg=reset");
        }
    }
}
