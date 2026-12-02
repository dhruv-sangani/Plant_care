using System;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;

namespace Plant_care
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserId"] != null && Session["UserRole"] != null && Session["UserRole"].ToString().Equals("User", StringComparison.OrdinalIgnoreCase))
                {
                    Response.Redirect("Dashboard.aspx");
                    return;
                }

                HttpCookie rememberCookie = Request.Cookies["PlantCareRememberEmail"];
                if (rememberCookie != null && !string.IsNullOrEmpty(rememberCookie.Value))
                {
                    txtEmail.Text = rememberCookie.Value;
                    chkRemember.Checked = true;
                }

                string msg = Request.QueryString["msg"];
                if (msg == "registered")
                {
                    DbHelper.ShowAlert(lblMsg, "Registration successful! Please log in with your email and password.");
                }
                else if (msg == "reset")
                {
                    DbHelper.ShowAlert(lblMsg, "Password updated successfully! Please log in with your new password.");
                }
                else if (msg == "deleted")
                {
                    DbHelper.ShowAlert(lblMsg, "Your account has been permanently removed.");
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand(
                    "SELECT UserId, FullName, Email, Role, Status FROM Users WHERE Email = @Email AND Password = @Password", con))
                {
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Password", password);

                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            string status = dr["Status"].ToString();
                            if (!status.Equals("Active", StringComparison.OrdinalIgnoreCase))
                            {
                                DbHelper.ShowAlert(lblMsg, "Your account is currently " + status + ". Please contact administrator.", true);
                                return;
                            }

                            if (chkRemember.Checked)
                            {
                                HttpCookie cookie = new HttpCookie("PlantCareRememberEmail", email);
                                cookie.HttpOnly = true;
                                cookie.Expires = DateTime.Now.AddDays(30);
                                Response.Cookies.Add(cookie);
                            }
                            else if (Request.Cookies["PlantCareRememberEmail"] != null)
                            {
                                HttpCookie expiredCookie = new HttpCookie("PlantCareRememberEmail");
                                expiredCookie.Expires = DateTime.Now.AddDays(-1);
                                Response.Cookies.Add(expiredCookie);
                            }

                            Session.Remove("AdminId");
                            Session.Remove("AdminUser");
                            Session.Remove("AdminSource");
                            Session["UserId"] = dr["UserId"].ToString();
                            Session["UserName"] = dr["FullName"].ToString();
                            Session["UserEmail"] = dr["Email"].ToString();
                            Session["AccountRole"] = dr["Role"].ToString();
                            Session["UserRole"] = "User";

                            string returnUrl = (Request.QueryString["returnUrl"] ?? "").Trim();
                            Uri parsedUri;
                            if (!string.IsNullOrEmpty(returnUrl)
                                && !returnUrl.StartsWith("/", StringComparison.Ordinal)
                                && !returnUrl.StartsWith("\\", StringComparison.Ordinal)
                                && returnUrl.IndexOf("://", StringComparison.Ordinal) == -1
                                && !returnUrl.StartsWith("javascript:", StringComparison.OrdinalIgnoreCase)
                                && Uri.TryCreate(returnUrl, UriKind.Relative, out parsedUri))
                            {
                                Response.Redirect(returnUrl);
                                return;
                            }

                            Response.Redirect("Dashboard.aspx");
                            return;
                        }
                    }
                }
            }

            DbHelper.ShowAlert(lblMsg, "Invalid email or password. If you are new, please register first.", true);
        }
    }
}
