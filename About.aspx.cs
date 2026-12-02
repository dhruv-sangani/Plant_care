using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace Plant_care
{
    public partial class About : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
                    {
                        con.Open();
                        using (SqlCommand cmd1 = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Status = 'Active'", con))
                            lblUsersStat.Text = cmd1.ExecuteScalar().ToString();
                        using (SqlCommand cmd2 = new SqlCommand("SELECT COUNT(*) FROM SystemPlants", con))
                            lblPlantsStat.Text = cmd2.ExecuteScalar().ToString();
                        using (SqlCommand cmd3 = new SqlCommand("SELECT COUNT(*) FROM CareTips", con))
                            lblGuidesStat.Text = cmd3.ExecuteScalar().ToString();
                    }
                }
                catch
                {
                    // Keep fallback labels if DB unavailable
                }
            }
        }
    }
}
