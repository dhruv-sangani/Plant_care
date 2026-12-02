using System;
using System.IO;
using System.Web.UI;

namespace Plant_care
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string appName = DbHelper.GetSetting("AppName", "Plant Care");
            if (!string.IsNullOrWhiteSpace(appName))
            {
                lblBrandName.Text = Server.HtmlEncode(appName.Replace(" Portal", ""));
            }

            pnlMaintenanceBanner.Visible = DbHelper.IsMaintenanceMode();

            string currentPage = Path.GetFileName(Request.Path);
            if (string.Equals(currentPage, "Default.aspx", StringComparison.OrdinalIgnoreCase) || string.IsNullOrEmpty(currentPage))
                navHome.Attributes["class"] = "active";
            else if (string.Equals(currentPage, "Plants.aspx", StringComparison.OrdinalIgnoreCase))
                navPlants.Attributes["class"] = "active";
            else if (string.Equals(currentPage, "CareTypes.aspx", StringComparison.OrdinalIgnoreCase))
                navCareTips.Attributes["class"] = "active";
            else if (string.Equals(currentPage, "About.aspx", StringComparison.OrdinalIgnoreCase))
                navAbout.Attributes["class"] = "active";
            else if (string.Equals(currentPage, "Contact.aspx", StringComparison.OrdinalIgnoreCase))
                navContact.Attributes["class"] = "active";

            bool isAdmin = Session["UserRole"] != null && Session["UserRole"].ToString().Equals("Admin", StringComparison.OrdinalIgnoreCase);
            bool isUser = Session["UserId"] != null;

            if (isAdmin)
            {
                phGuestActions.Visible = false;
                phUserActions.Visible = true;
                lnkPortalDashboard.NavigateUrl = "AdminDashboard.aspx";
                lnkPortalDashboard.Text = "Admin Panel";
            }
            else if (isUser)
            {
                phGuestActions.Visible = false;
                phUserActions.Visible = true;
                lnkPortalDashboard.NavigateUrl = "Dashboard.aspx";
                lnkPortalDashboard.Text = "My Dashboard";
            }
            else
            {
                phGuestActions.Visible = true;
                phUserActions.Visible = false;
            }
        }
    }
}
