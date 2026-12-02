using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace Plant_care
{
    public partial class AddUser : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            int editId;
            if (int.TryParse(Request.QueryString["id"], out editId))
            {
                rfvPassword.Enabled = false;
                rfvConfirmPassword.Enabled = false;
                lblPwdOptionalNote.Visible = true;
                lblPageTitle.Text = "Edit User";
                lblFormHeading.Text = "Edit User Account";
                btnSaveUser.Text = "Save User Changes";

                if (!IsPostBack)
                {
                    LoadUserForEdit(editId);
                }
            }
        }

        private void LoadUserForEdit(int userId)
        {
            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand(
                    "SELECT FullName, Email, Mobile, ISNULL(Location,'') AS Location, Role, Status FROM Users WHERE UserId = @Id", con))
                {
                    cmd.Parameters.AddWithValue("@Id", userId);
                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            txtFullName.Text = dr["FullName"].ToString();
                            txtEmail.Text = dr["Email"].ToString();
                            txtPhone.Text = dr["Mobile"].ToString();
                            txtLocation.Text = dr["Location"].ToString();
                            if (ddlRole.Items.FindByValue(dr["Role"].ToString()) != null)
                                ddlRole.SelectedValue = dr["Role"].ToString();
                            if (ddlStatus.Items.FindByValue(dr["Status"].ToString()) != null)
                                ddlStatus.SelectedValue = dr["Status"].ToString();
                        }
                        else
                        {
                            Response.Redirect("ManageUsers.aspx");
                        }
                    }
                }
            }
        }

        protected void btnSaveUser_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            int editId;
            bool isEdit = int.TryParse(Request.QueryString["id"], out editId);
            string email = txtEmail.Text.Trim();

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();

                string dupSql = isEdit
                    ? "SELECT COUNT(*) FROM Users WHERE Email = @Email AND UserId <> @Id"
                    : "SELECT COUNT(*) FROM Users WHERE Email = @Email";
                using (SqlCommand checkCmd = new SqlCommand(dupSql, con))
                {
                    checkCmd.Parameters.AddWithValue("@Email", email);
                    if (isEdit) checkCmd.Parameters.AddWithValue("@Id", editId);

                    if (Convert.ToInt32(checkCmd.ExecuteScalar()) > 0)
                    {
                        DbHelper.ShowAlert(lblMsg, "Another account with this email already exists.", true);
                        return;
                    }
                }

                if (isEdit)
                {
                    bool changePwd = !string.IsNullOrWhiteSpace(txtPassword.Text);
                    string updSql = changePwd
                        ? "UPDATE Users SET FullName = @FullName, Email = @Email, Mobile = @Mobile, Location = @Location, Role = @Role, Status = @Status, Password = @Password WHERE UserId = @Id"
                        : "UPDATE Users SET FullName = @FullName, Email = @Email, Mobile = @Mobile, Location = @Location, Role = @Role, Status = @Status WHERE UserId = @Id";

                    using (SqlCommand cmd = new SqlCommand(updSql, con))
                    {
                        cmd.Parameters.AddWithValue("@FullName", txtFullName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@Mobile", txtPhone.Text.Trim());
                        cmd.Parameters.AddWithValue("@Location", txtLocation.Text.Trim());
                        cmd.Parameters.AddWithValue("@Role", ddlRole.SelectedValue);
                        cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);
                        if (changePwd) cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());
                        cmd.Parameters.AddWithValue("@Id", editId);
                        cmd.ExecuteNonQuery();
                    }
                    Response.Redirect("ManageUsers.aspx?msg=updated");
                }
                else
                {
                    int newUserId;
                    using (SqlCommand cmd = new SqlCommand(
                        "INSERT INTO Users (FullName, Email, Mobile, Password, Location, Role, Status) " +
                        "VALUES (@FullName, @Email, @Mobile, @Password, @Location, @Role, @Status); SELECT SCOPE_IDENTITY();", con))
                    {
                        cmd.Parameters.AddWithValue("@FullName", txtFullName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@Mobile", txtPhone.Text.Trim());
                        cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());
                        cmd.Parameters.AddWithValue("@Location", txtLocation.Text.Trim());
                        cmd.Parameters.AddWithValue("@Role", ddlRole.SelectedValue);
                        cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);
                        newUserId = Convert.ToInt32(cmd.ExecuteScalar());
                    }

                    DbHelper.AddNotification(newUserId, "Welcome to Plant Care!", "Your account was created by an administrator.", "System");
                    Response.Redirect("ManageUsers.aspx?msg=added");
                }
            }
        }
    }
}
