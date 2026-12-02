using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace Plant_care
{
    public partial class SearchPlants : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                string initialQuery = (Request.QueryString["q"] ?? "").Trim();
                txtSearch.Text = initialQuery;
                BindSearch(initialQuery);
            }
        }

        private void BindSearch(string keyword)
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();

                DataTable dtUser = new DataTable();
                using (SqlCommand cmd = new SqlCommand(
                    "SELECT PlantId, PlantName, ImagePath, ISNULL(Description,'') AS Description FROM UserPlants " +
                    "WHERE UserId = @UserId AND (PlantName LIKE @Search OR BotanicalName LIKE @Search OR Category LIKE @Search OR Description LIKE @Search) " +
                    "ORDER BY PlantId DESC", con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.Parameters.AddWithValue("@Search", "%" + keyword + "%");
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        da.Fill(dtUser);
                    }
                }
                dtUser.Columns.Add("ResolvedImage", typeof(string));
                foreach (DataRow r in dtUser.Rows) r["ResolvedImage"] = DbHelper.ResolvePlantImage(r["ImagePath"]);

                rptSearch.DataSource = dtUser;
                rptSearch.DataBind();
                lblNoUserPlants.Visible = (dtUser.Rows.Count == 0);

                DataTable dtCat = new DataTable();
                using (SqlCommand catCmd = new SqlCommand(
                    "SELECT SystemPlantId, CommonName, Category, ISNULL(SunlightNeeds,'Indirect Light') AS SunlightNeeds, ImagePath FROM SystemPlants " +
                    "WHERE CommonName LIKE @Search OR BotanicalName LIKE @Search OR Category LIKE @Search OR Description LIKE @Search " +
                    "ORDER BY CommonName ASC", con))
                {
                    catCmd.Parameters.AddWithValue("@Search", "%" + keyword + "%");
                    using (SqlDataAdapter daCat = new SqlDataAdapter(catCmd))
                    {
                        daCat.Fill(dtCat);
                    }
                }
                dtCat.Columns.Add("ResolvedImage", typeof(string));
                foreach (DataRow r in dtCat.Rows) r["ResolvedImage"] = DbHelper.ResolvePlantImage(r["ImagePath"]);

                rptCatalogMatches.DataSource = dtCat;
                rptCatalogMatches.DataBind();
                lblNoCatalog.Visible = (dtCat.Rows.Count == 0);

                int total = dtUser.Rows.Count + dtCat.Rows.Count;
                if (string.IsNullOrWhiteSpace(keyword))
                {
                    lblResultCount.Text = "Showing " + dtUser.Rows.Count + " of your plant(s) and " + dtCat.Rows.Count + " catalog species";
                }
                else
                {
                    lblResultCount.Text = "Found " + total + " result(s) matching \"" + Server.HtmlEncode(keyword) + "\"";
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindSearch(txtSearch.Text.Trim());
        }
    }
}
