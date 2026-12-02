using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace Plant_care
{
    public partial class Contact : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string supportEmail = DbHelper.GetSetting("SupportEmail", "support@plantcare.org");
                lblSupportEmail.Text = Server.HtmlEncode(supportEmail);
            }
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand(
                    "INSERT INTO ContactMessages (SenderName, SenderEmail, Subject, MessageText, IsRead) VALUES (@Name, @Email, @Subject, @Message, 0)", con))
                {
                    cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Subject", txtSubject.Text.Trim());
                    cmd.Parameters.AddWithValue("@Message", txtMessage.Text.Trim());
                    cmd.ExecuteNonQuery();
                }
            }

            txtName.Text = "";
            txtEmail.Text = "";
            txtSubject.Text = "";
            txtMessage.Text = "";

            DbHelper.ShowAlert(lblMsg, "Thank you! Your message has been sent successfully.");
        }
    }
}
