using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Plant_care
{
    public partial class ManagePlants : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string msg = Request.QueryString["msg"];
                if (msg == "added")
                    DbHelper.ShowAlert(lblMsg, "New system plant successfully added to the catalog!");
                else if (msg == "updated")
                    DbHelper.ShowAlert(lblMsg, "System plant updated successfully!");

                string q = (Request.QueryString["q"] ?? "").Trim();
                txtSearchPlant.Text = q;
                BindSystemPlants(q);
            }
        }

        private void BindSystemPlants(string keyword)
        {
            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                string sql = "SELECT SystemPlantId, CommonName, ISNULL(BotanicalName,'') AS BotanicalName, Category, WateringSchedule, " +
                             "ISNULL(SunlightNeeds,'Indirect Light') AS SunlightNeeds, ISNULL(OptimalTemp,'18°C - 27°C') AS OptimalTemp, " +
                             "ISNULL(ImagePath,'image/Money_Plant.png') AS ImagePath FROM SystemPlants";
                if (!string.IsNullOrWhiteSpace(keyword))
                {
                    sql += " WHERE CommonName LIKE @Search OR BotanicalName LIKE @Search OR Category LIKE @Search";
                }
                sql += " ORDER BY SystemPlantId DESC";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    if (!string.IsNullOrWhiteSpace(keyword))
                    {
                        cmd.Parameters.AddWithValue("@Search", "%" + keyword + "%");
                    }
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        dt.Columns.Add("ResolvedImage", typeof(string));
                        foreach (DataRow row in dt.Rows)
                        {
                            row["ResolvedImage"] = DbHelper.ResolvePlantImage(row["ImagePath"]);
                        }

                        rptSystemPlants.DataSource = dt;
                        rptSystemPlants.DataBind();
                        lblEmpty.Visible = (dt.Rows.Count == 0);
                    }
                }
            }
        }

        protected void btnSearchPlant_Click(object sender, EventArgs e)
        {
            BindSystemPlants(txtSearchPlant.Text.Trim());
        }

        protected void rptSystemPlants_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeletePlant")
            {
                int plantId = Convert.ToInt32(e.CommandArgument);
                using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
                {
                    con.Open();
                    using (SqlCommand cmd = new SqlCommand("DELETE FROM SystemPlants WHERE SystemPlantId = @Id", con))
                    {
                        cmd.Parameters.AddWithValue("@Id", plantId);
                        cmd.ExecuteNonQuery();
                    }
                }

                DbHelper.ShowAlert(lblMsg, "Plant removed successfully from system directory.");
                BindSystemPlants(txtSearchPlant.Text.Trim());
            }
        }
    }
}
