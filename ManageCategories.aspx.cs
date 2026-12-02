using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Plant_care
{
    public partial class ManageCategories : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCategories();
            }
        }

        private void BindCategories()
        {
            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand("SELECT CategoryId, CategoryName, ISNULL(Description,'') AS Description, ListedBreeds FROM Categories ORDER BY CategoryId ASC", con))
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    rptCategories.DataSource = dt;
                    rptCategories.DataBind();
                }
            }
        }

        protected void btnShowAddCat_Click(object sender, EventArgs e)
        {
            hfEditCatId.Value = "";
            txtCatName.Text = "";
            txtCatDesc.Text = "";
            txtCatBreeds.Text = "10";
            lblCatPanelTitle.Text = "Add New Category";
            btnSaveCategory.Text = "Save Category";
            pnlAddCategory.Visible = true;
        }

        protected void btnCancelCategory_Click(object sender, EventArgs e)
        {
            hfEditCatId.Value = "";
            pnlAddCategory.Visible = false;
        }

        protected void btnSaveCategory_Click(object sender, EventArgs e)
        {
            string catName = txtCatName.Text.Trim();
            if (string.IsNullOrWhiteSpace(catName))
            {
                DbHelper.ShowAlert(lblMsg, "Category name is required.", true);
                return;
            }

            int breeds;
            if (!int.TryParse(txtCatBreeds.Text.Trim(), out breeds) || breeds < 0)
            {
                DbHelper.ShowAlert(lblMsg, "Listed Breeds must be a valid non-negative number.", true);
                return;
            }

            int editId;
            bool isEdit = int.TryParse(hfEditCatId.Value, out editId);

            using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
            {
                con.Open();

                string dupSql = isEdit
                    ? "SELECT COUNT(*) FROM Categories WHERE CategoryName = @Name AND CategoryId <> @Id"
                    : "SELECT COUNT(*) FROM Categories WHERE CategoryName = @Name";
                using (SqlCommand dupCmd = new SqlCommand(dupSql, con))
                {
                    dupCmd.Parameters.AddWithValue("@Name", catName);
                    if (isEdit) dupCmd.Parameters.AddWithValue("@Id", editId);
                    if (Convert.ToInt32(dupCmd.ExecuteScalar()) > 0)
                    {
                        DbHelper.ShowAlert(lblMsg, "A category with this name already exists.", true);
                        return;
                    }
                }

                if (isEdit)
                {
                    using (SqlCommand cmd = new SqlCommand(
                        "UPDATE Categories SET CategoryName = @Name, Description = @Desc, ListedBreeds = @Breeds WHERE CategoryId = @Id", con))
                    {
                        cmd.Parameters.AddWithValue("@Name", catName);
                        cmd.Parameters.AddWithValue("@Desc", txtCatDesc.Text.Trim());
                        cmd.Parameters.AddWithValue("@Breeds", breeds);
                        cmd.Parameters.AddWithValue("@Id", editId);
                        cmd.ExecuteNonQuery();
                    }
                    DbHelper.ShowAlert(lblMsg, "Category updated successfully!");
                }
                else
                {
                    using (SqlCommand cmd = new SqlCommand(
                        "INSERT INTO Categories (CategoryName, Description, ListedBreeds) VALUES (@Name, @Desc, @Breeds)", con))
                    {
                        cmd.Parameters.AddWithValue("@Name", catName);
                        cmd.Parameters.AddWithValue("@Desc", txtCatDesc.Text.Trim());
                        cmd.Parameters.AddWithValue("@Breeds", breeds);
                        cmd.ExecuteNonQuery();
                    }
                    DbHelper.ShowAlert(lblMsg, "New category added successfully!");
                }
            }

            hfEditCatId.Value = "";
            txtCatName.Text = "";
            txtCatDesc.Text = "";
            pnlAddCategory.Visible = false;
            BindCategories();
        }

        protected void rptCategories_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int catId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditCategory")
            {
                using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
                {
                    con.Open();
                    using (SqlCommand cmd = new SqlCommand("SELECT CategoryName, ISNULL(Description,'') AS Description, ListedBreeds FROM Categories WHERE CategoryId = @Id", con))
                    {
                        cmd.Parameters.AddWithValue("@Id", catId);
                        using (SqlDataReader dr = cmd.ExecuteReader())
                        {
                            if (dr.Read())
                            {
                                hfEditCatId.Value = catId.ToString();
                                txtCatName.Text = dr["CategoryName"].ToString();
                                txtCatDesc.Text = dr["Description"].ToString();
                                txtCatBreeds.Text = dr["ListedBreeds"].ToString();
                                lblCatPanelTitle.Text = "Edit Category";
                                btnSaveCategory.Text = "Update Category";
                                pnlAddCategory.Visible = true;
                            }
                        }
                    }
                }
            }
            else if (e.CommandName == "DeleteCategory")
            {
                using (SqlConnection con = new SqlConnection(DbHelper.ConnectionString))
                {
                    con.Open();
                    using (SqlCommand cmd = new SqlCommand("DELETE FROM Categories WHERE CategoryId = @Id", con))
                    {
                        cmd.Parameters.AddWithValue("@Id", catId);
                        cmd.ExecuteNonQuery();
                    }
                }

                DbHelper.ShowAlert(lblMsg, "Category removed successfully from directory.");
                BindCategories();
            }
        }
    }
}
