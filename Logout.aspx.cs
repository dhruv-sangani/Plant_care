using System;
using System.Web.UI;

namespace Plant_care
{
    public partial class Logout : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        public string GetCancelUrl()
        {
            if (Session["UserRole"] != null && Session["UserRole"].ToString().Equals("Admin", StringComparison.OrdinalIgnoreCase))
                return "AdminDashboard.aspx";
            if (Session["UserId"] != null)
                return "Dashboard.aspx";
            return "Default.aspx";
        }

        protected void btnLogoutConfirm_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Default.aspx");
        }
    }
}
