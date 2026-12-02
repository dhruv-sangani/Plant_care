using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace Plant_care
{
    public partial class CareTips : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
                {
                    con.Open();
                    using (SqlCommand cmd = new SqlCommand("SELECT TipId, Title, Summary, ISNULL(DetailedGuide, Summary) AS DetailedGuide, Category, IconType FROM CareTips ORDER BY TipId ASC", con))
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        rptCareTips.DataSource = dt;
                        rptCareTips.DataBind();
                    }
                }
            }
        }

        public string GetIconSvg(string iconType)
        {
            switch (iconType)
            {
                case "Sun":
                    return "<svg viewBox=\"0 0 24 24\" width=\"20\" height=\"20\" fill=\"currentColor\"><path d=\"M12 7c-2.76 0-5 2.24-5 5s2.24 5 5 5 5-2.24 5-5-2.24-5-5-5zM2 13h2c.55 0 1-.45 1-1s-.45-1-1-1H2c-.55 0-1 .45-1 1s.45 1 1 1zm18 0h2c.55 0 1-.45 1-1s-.45-1-1-1h-2c-.55 0-1 .45-1 1s.45 1 1 1zM11 2v2c0 .55.45 1 1 1s1-.45 1-1V2c0-.55-.45-1-1-1s-1 .45-1 1zm0 18v2c0 .55.45 1 1 1s1-.45 1-1v-2c0-.55-.45-1-1-1s-1 .45-1 1z\"/></svg>";
                case "Cloud":
                    return "<svg viewBox=\"0 0 24 24\" width=\"20\" height=\"20\" fill=\"currentColor\"><path d=\"M19.35 10.04C18.67 6.59 15.64 4 12 4 9.11 4 6.6 5.64 5.35 8.04 2.34 8.36 0 10.91 0 14c0 3.31 2.69 6 6 6h13c2.76 0 5-2.24 5-5 0-2.64-2.05-4.78-4.65-4.96z\"/></svg>";
                case "Repot":
                    return "<svg viewBox=\"0 0 24 24\" width=\"20\" height=\"20\" fill=\"currentColor\"><path d=\"M19 3H5c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm-2 10h-4v4h-2v-4H7v-2h4V7h2v4h4v2z\"/></svg>";
                case "Pest":
                    return "<svg viewBox=\"0 0 24 24\" width=\"20\" height=\"20\" fill=\"currentColor\"><path d=\"M19 8l-1.8 1.8C16.5 9.3 15.8 9 15 9V7h1V5h-1.2C14.4 3.8 13.3 3 12 3s-2.4.8-2.8 2H8v2h1v2c-.8 0-1.5.3-2.2.8L5 8 3.6 9.4 5.2 11C5.1 11.3 5 11.7 5 12s.1.7.2 1L3.6 14.6 5 16l1.8-1.8c.4.3.9.6 1.4.8l-1.2 2.4 1.8.9 1.1-2.2c.4.1.7.1 1.1.1s.7 0 1.1-.1l1.1 2.2 1.8-.9-1.2-2.4c.5-.2 1-.5 1.4-.8l1.8 1.8 1.4-1.4-1.6-1.6c.1-.3.2-.7.2-1s-.1-.7-.2-1l1.6-1.6L19 8z\"/></svg>";
                case "Leaf":
                    return "<svg viewBox=\"0 0 24 24\" width=\"20\" height=\"20\" fill=\"currentColor\"><path d=\"M12 2C8 6 4 10 4 15a8 8 0 0 0 16 0c0-5-4-9-8-13z\"/></svg>";
                default:
                    return "<svg viewBox=\"0 0 24 24\" width=\"20\" height=\"20\" fill=\"currentColor\"><path d=\"M12 2.69l5.66 5.66a8 8 0 1 1-11.31 0z\"/></svg>";
            }
        }
    }
}
