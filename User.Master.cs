using System;
using System.IO;
using System.Web.UI;

namespace Plant_care
{
    public partial class UserMaster : MasterPage
    {
        protected void Page_Init(object sender, EventArgs e)
        {
            if (Session["UserId"] == null || Session["UserRole"] == null || !Session["UserRole"].ToString().Equals("User", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("Login.aspx");
                return;
            }
            if (Page != null && !string.IsNullOrEmpty(Session.SessionID))
            {
                Page.ViewStateUserKey = Session.SessionID;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserName"] != null)
            {
                string name = Session["UserName"].ToString().Trim();
                lblUserName.Text = Server.HtmlEncode(name);
                lblAvatar.Text = name.Length > 0 ? name.Substring(0, 1).ToUpper() : "U";
            }

            if (Session["UserId"] != null)
            {
                int userId;
                if (int.TryParse(Session["UserId"].ToString(), out userId))
                {
                    pnlNotifDot.Visible = DbHelper.GetUnreadUserNotificationCount(userId) > 0;
                }
            }

            pnlUserMaintenance.Visible = DbHelper.IsMaintenanceMode();
        }

        public string GetActiveClass(params string[] pageNames)
        {
            string currentPage = Path.GetFileName(Request.Path);
            foreach (string pageName in pageNames)
            {
                if (string.Equals(currentPage, pageName, StringComparison.OrdinalIgnoreCase))
                {
                    return "active";
                }
            }
            return string.Empty;
        }
    }
}
