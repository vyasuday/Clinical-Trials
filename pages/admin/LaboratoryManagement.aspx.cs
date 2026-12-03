using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Clinical_trials.Data;

namespace Clinical_trials.pages.admin
{
    public partial class LaboratoryManagement : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadLaboratories();
            }
        }

        private void LoadLaboratories(string search = null)
        {
            object labCountObj = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.Laboratories");
            int totalLabs = labCountObj != null && labCountObj != DBNull.Value ? Convert.ToInt32(labCountObj) : 0;
            if (litTotalLaboratories != null)
            {
                litTotalLaboratories.Text = totalLabs.ToString("N0");
            }

            string query = "SELECT LabId, Name, SafetyLevel, Location, Description, Affiliations, ImageUrl FROM dbo.Laboratories WHERE 1=1";
            var parameters = new List<SqlParameter>();

            if (!string.IsNullOrEmpty(search))
            {
                query += " AND (Name LIKE @Search OR Location LIKE @Search OR SafetyLevel LIKE @Search OR Affiliations LIKE @Search)";
                parameters.Add(new SqlParameter("@Search", "%" + search.Trim() + "%"));
            }

            query += " ORDER BY LabId ASC";

            DataTable dt = DBHelper.ExecuteQuery(query, parameters.ToArray());

            if (rptLaboratoriesTable != null)
            {
                rptLaboratoriesTable.DataSource = dt;
                rptLaboratoriesTable.DataBind();
            }
        }

        protected string GetLabThumbnailMarkup(object imageUrlObj, object nameObj)
        {
            string name = nameObj != null ? nameObj.ToString() : "Lab";
            string img = imageUrlObj != null ? imageUrlObj.ToString().Trim() : "";

            if (!string.IsNullOrEmpty(img))
            {
                return string.Format("<img src=\"{0}\" alt=\"{1}\" class=\"lab-thumb-img\" onerror=\"this.onerror=null;this.parentElement.innerHTML='<div class=\\'lab-thumb-avatar\\'>{2}</div>';\" />",
                    ResolveUrl(img),
                    HttpUtility.HtmlAttributeEncode(name),
                    HttpUtility.HtmlEncode(GetInitials(name)));
            }

            return string.Format("<div class=\"lab-thumb-avatar\">{0}</div>", HttpUtility.HtmlEncode(GetInitials(name)));
        }

        private string GetInitials(string text)
        {
            if (string.IsNullOrWhiteSpace(text)) return "LB";
            string[] words = text.Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            if (words.Length == 1) return words[0].Substring(0, Math.Min(2, words[0].Length)).ToUpper();
            return (words[0].Substring(0, 1) + words[1].Substring(0, 1)).ToUpper();
        }

        protected void txtSearchLab_TextChanged(object sender, EventArgs e)
        {
            LoadLaboratories(txtSearchLab.Text);
        }

        protected void btnToggleAddLab_Click(object sender, EventArgs e)
        {
            ResetAddModal();
            pnlAddLab.Visible = true;
        }

        protected void btnCloseAddLab_Click(object sender, EventArgs e)
        {
            pnlAddLab.Visible = false;
        }

        protected void btnSaveNewLab_Click(object sender, EventArgs e)
        {
            // Reset errors
            if (lblLabNameError != null) lblLabNameError.Visible = false;
            if (lblSafetyLevelError != null) lblSafetyLevelError.Visible = false;
            if (lblLocationError != null) lblLocationError.Visible = false;
            if (lblLabImageError != null) lblLabImageError.Visible = false;
            if (lblAddLabGeneralError != null) lblAddLabGeneralError.Visible = false;

            string name = txtNewLabName.Text.Trim();
            string safetyLevel = txtNewSafetyLevel.Text.Trim();
            string location = txtNewLocation.Text.Trim();
            string affiliations = txtNewAffiliations != null ? txtNewAffiliations.Text.Trim() : "";
            string description = txtNewDescription != null ? txtNewDescription.Text.Trim() : "";
            string savedImageUrl = null;

            bool isValid = true;

            if (string.IsNullOrWhiteSpace(name))
            {
                if (lblLabNameError != null)
                {
                    lblLabNameError.Text = "Laboratory name is required.";
                    lblLabNameError.Visible = true;
                }
                isValid = false;
            }

            if (string.IsNullOrWhiteSpace(safetyLevel))
            {
                if (lblSafetyLevelError != null)
                {
                    lblSafetyLevelError.Text = "Safety level is required.";
                    lblSafetyLevelError.Visible = true;
                }
                isValid = false;
            }

            if (string.IsNullOrWhiteSpace(location))
            {
                if (lblLocationError != null)
                {
                    lblLocationError.Text = "Location is required.";
                    lblLocationError.Visible = true;
                }
                isValid = false;
            }

            // Image upload handling
            if (fuLabImage != null && fuLabImage.HasFile)
            {
                try
                {
                    string fileExtension = Path.GetExtension(fuLabImage.FileName).ToLower();
                    string[] allowedExtensions = { ".jpg", ".jpeg", ".png", ".webp" };

                    if (Array.IndexOf(allowedExtensions, fileExtension) < 0)
                    {
                        if (lblLabImageError != null)
                        {
                            lblLabImageError.Text = "Please select a valid image file (.jpg, .jpeg, .png, .webp).";
                            lblLabImageError.Visible = true;
                        }
                        isValid = false;
                    }
                    else if (fuLabImage.PostedFile.ContentLength > 5 * 1024 * 1024)
                    {
                        if (lblLabImageError != null)
                        {
                            lblLabImageError.Text = "Image file must be less than 5MB.";
                            lblLabImageError.Visible = true;
                        }
                        isValid = false;
                    }
                    else
                    {
                        string slug = Regex.Replace(name.Trim(), @"[^a-zA-Z0-9]+", "-").Trim('-').ToLower();
                        if (string.IsNullOrEmpty(slug)) slug = "laboratory";

                        string uniqueFileName = string.Format("lab-{0}-{1}-{2}{3}", slug, DateTime.UtcNow.ToString("yyyyMMddHHmmss"), Guid.NewGuid().ToString("N").Substring(0, 6), fileExtension);

                        string targetFolder = Server.MapPath("~/images/laboratories/");
                        if (!Directory.Exists(targetFolder))
                        {
                            Directory.CreateDirectory(targetFolder);
                        }

                        string targetFilePath = Path.Combine(targetFolder, uniqueFileName);
                        fuLabImage.SaveAs(targetFilePath);
                        savedImageUrl = "~/images/laboratories/" + uniqueFileName;
                    }
                }
                catch (Exception ex)
                {
                    if (lblLabImageError != null)
                    {
                        lblLabImageError.Text = "Error uploading image: " + ex.Message;
                        lblLabImageError.Visible = true;
                    }
                    isValid = false;
                }
            }

            if (!isValid) return;

            try
            {
                string insertSql = @"INSERT INTO dbo.Laboratories (Name, SafetyLevel, Location, Description, ImageUrl, Affiliations) 
                                     VALUES (@Name, @SafetyLevel, @Location, @Description, @ImageUrl, @Affiliations)";

                SqlParameter[] prms = new SqlParameter[]
                {
                    new SqlParameter("@Name", name),
                    new SqlParameter("@SafetyLevel", safetyLevel),
                    new SqlParameter("@Location", location),
                    new SqlParameter("@Description", string.IsNullOrWhiteSpace(description) ? (object)DBNull.Value : description),
                    new SqlParameter("@ImageUrl", string.IsNullOrWhiteSpace(savedImageUrl) ? (object)DBNull.Value : savedImageUrl),
                    new SqlParameter("@Affiliations", string.IsNullOrWhiteSpace(affiliations) ? (object)DBNull.Value : affiliations)
                };

                int res = DBHelper.ExecuteNonQuery(insertSql, prms);
                if (res > 0)
                {
                    pnlAddLab.Visible = false;
                    ResetAddModal();
                    LoadLaboratories();
                }
                else
                {
                    if (lblAddLabGeneralError != null)
                    {
                        lblAddLabGeneralError.Text = "Failed to add laboratory. Please verify database connection.";
                        lblAddLabGeneralError.Visible = true;
                    }
                }
            }
            catch (Exception ex)
            {
                if (lblAddLabGeneralError != null)
                {
                    lblAddLabGeneralError.Text = "An error occurred: " + ex.Message;
                    lblAddLabGeneralError.Visible = true;
                }
            }
        }

        private void ResetAddModal()
        {
            txtNewLabName.Text = "";
            txtNewSafetyLevel.Text = "";
            txtNewLocation.Text = "";
            if (txtNewAffiliations != null) txtNewAffiliations.Text = "";
            if (txtNewDescription != null) txtNewDescription.Text = "";
            if (lblLabNameError != null) lblLabNameError.Visible = false;
            if (lblSafetyLevelError != null) lblSafetyLevelError.Visible = false;
            if (lblLocationError != null) lblLocationError.Visible = false;
            if (lblLabImageError != null) lblLabImageError.Visible = false;
            if (lblAddLabGeneralError != null) lblAddLabGeneralError.Visible = false;
        }

        protected void rptLaboratoriesTable_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "ViewDetails")
            {
                int labId = Convert.ToInt32(e.CommandArgument);
                ShowLabDetails(labId);
            }
        }

        private void ShowLabDetails(int labId)
        {
            string query = "SELECT TOP 1 * FROM dbo.Laboratories WHERE LabId = @LabId";
            SqlParameter[] prms = new SqlParameter[] { new SqlParameter("@LabId", labId) };
            DataTable dt = DBHelper.ExecuteQuery(query, prms);

            if (dt != null && dt.Rows.Count > 0)
            {
                DataRow r = dt.Rows[0];
                string name = r["Name"] != null ? r["Name"].ToString() : "";
                string safety = r["SafetyLevel"] != null ? r["SafetyLevel"].ToString() : "";
                string location = r["Location"] != null ? r["Location"].ToString() : "";
                string desc = r["Description"] != null ? r["Description"].ToString() : "No detailed description provided for this research laboratory.";
                string affiliations = r["Affiliations"] != null ? r["Affiliations"].ToString() : "PharmaLink Research Network";
                string imageUrl = dt.Columns.Contains("ImageUrl") && r["ImageUrl"] != DBNull.Value ? r["ImageUrl"].ToString() : "";

                if (litDetailLabName != null) litDetailLabName.Text = HttpUtility.HtmlEncode(name);
                if (litDetailSafetyLevel != null) litDetailSafetyLevel.Text = HttpUtility.HtmlEncode(safety);
                if (litDetailLocation != null) litDetailLocation.Text = HttpUtility.HtmlEncode(location);
                if (litDetailLocationGrid != null) litDetailLocationGrid.Text = HttpUtility.HtmlEncode(location);
                if (litDetailLabId != null) litDetailLabId.Text = labId.ToString();
                if (litDetailAffiliations != null) litDetailAffiliations.Text = HttpUtility.HtmlEncode(affiliations);
                if (litDetailDesc != null) litDetailDesc.Text = HttpUtility.HtmlEncode(desc).Replace("\n", "<br/>");

                if (litDetailAvatar != null)
                {
                    if (!string.IsNullOrEmpty(imageUrl))
                    {
                        litDetailAvatar.Text = string.Format("<img src=\"{0}\" alt=\"{1}\" />", ResolveUrl(imageUrl), HttpUtility.HtmlAttributeEncode(name));
                    }
                    else
                    {
                        litDetailAvatar.Text = HttpUtility.HtmlEncode(GetInitials(name));
                    }
                }

                pnlLabDetails.Visible = true;
            }
        }

        protected void btnCloseLabDetails_Click(object sender, EventArgs e)
        {
            pnlLabDetails.Visible = false;
        }

        protected void btnCloseDetailsModal_Click(object sender, EventArgs e)
        {
            pnlLabDetails.Visible = false;
        }
    }
}
