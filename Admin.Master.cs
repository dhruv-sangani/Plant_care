using System;
using System.IO;
using System.Web.UI;

namespace Plant_care
{
    public partial class AdminMaster : MasterPage
    {
        protected void Page_Init(object sender, EventArgs e)
        {
            if (Session["AdminId"] == null || Session["UserRole"] == null || !Session["UserRole"].ToString().Equals("Admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("AdminLogin.aspx");
                return;
            }
            if (Page != null && !string.IsNullOrEmpty(Session.SessionID))
            {
                Page.ViewStateUserKey = Session.SessionID;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminUser"] != null)
            {
                string name = Session["AdminUser"].ToString().Trim();
                lblAdminName.Text = Server.HtmlEncode(name);
                lblAdminAvatar.Text = name.Length > 0 ? name.Substring(0, 1).ToUpper() : "A";
            }

            pnlAdminNotifDot.Visible = DbHelper.GetUnreadAdminNotificationCount() > 0;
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
