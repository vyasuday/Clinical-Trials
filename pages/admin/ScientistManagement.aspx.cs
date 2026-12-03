using System;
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
    public partial class ScientistManagement : Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadScientists();
            }
        }

        private void LoadScientists(string search = null)
        {
            // Active Researchers
            object sciCountObj = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.Scientists WHERE Status = 'Active'");
            int totalActiveSci = sciCountObj != null && sciCountObj != DBNull.Value ? Convert.ToInt32(sciCountObj) : 0;
            if (litActiveResearchers != null)
            {
                litActiveResearchers.Text = totalActiveSci.ToString("N0");
            }

            string query = "SELECT ScientistId, FullName, ResearchFocus, LaboratoryCode, Status, AvatarInitials, ImageUrl FROM dbo.Scientists WHERE 1=1";
            var parameters = new System.Collections.Generic.List<SqlParameter>();

            if (!string.IsNullOrEmpty(search))
            {
                query += " AND (FullName LIKE @Search OR ResearchFocus LIKE @Search OR LaboratoryCode LIKE @Search)";
                parameters.Add(new SqlParameter("@Search", "%" + search.Trim() + "%"));
            }

            query += " ORDER BY ScientistId ASC";

            DataTable dt = DBHelper.ExecuteQuery(query, parameters.ToArray());

            if (rptScientistsTable != null)
            {
                rptScientistsTable.DataSource = dt;
                rptScientistsTable.DataBind();
            }
        }

        protected void txtSearchSci_TextChanged(object sender, EventArgs e)
        {
            LoadScientists(txtSearchSci != null ? txtSearchSci.Text.Trim() : "");
        }

        protected void btnToggleAddSci_Click(object sender, EventArgs e)
        {
            if (pnlAddScientist != null) pnlAddScientist.Visible = !pnlAddScientist.Visible;
            if (lblSciNameError != null) lblSciNameError.Visible = false;
            if (lblFocusError != null) lblFocusError.Visible = false;
            if (lblLabCodeError != null) lblLabCodeError.Visible = false;
            if (lblSciImageError != null) lblSciImageError.Visible = false;
            if (lblAddSciGeneralError != null) lblAddSciGeneralError.Visible = false;
        }

        protected void btnSaveNewScientist_Click(object sender, EventArgs e)
        {
            if (lblSciNameError != null) lblSciNameError.Visible = false;
            if (lblFocusError != null) lblFocusError.Visible = false;
            if (lblLabCodeError != null) lblLabCodeError.Visible = false;
            if (lblSciImageError != null) lblSciImageError.Visible = false;
            if (lblAddSciGeneralError != null) lblAddSciGeneralError.Visible = false;

            bool isValid = true;
            string name = txtNewSciName != null ? txtNewSciName.Text.Trim() : "";
            string focus = txtNewFocus != null ? txtNewFocus.Text.Trim() : "";
            string labCode = txtNewLabCode != null ? txtNewLabCode.Text.Trim() : "";
            string savedImageUrl = null;

            // Pure C# Validations
            if (string.IsNullOrWhiteSpace(name))
            {
                if (lblSciNameError != null)
                {
                    lblSciNameError.Text = "Scientist full name is required.";
                    lblSciNameError.Visible = true;
                }
                isValid = false;
            }

            if (string.IsNullOrWhiteSpace(focus))
            {
                if (lblFocusError != null)
                {
                    lblFocusError.Text = "Research focus field is required.";
                    lblFocusError.Visible = true;
                }
                isValid = false;
            }

            if (string.IsNullOrWhiteSpace(labCode))
            {
                if (lblLabCodeError != null)
                {
                    lblLabCodeError.Text = "Laboratory code is required.";
                    lblLabCodeError.Visible = true;
                }
                isValid = false;
            }

            // Image upload handling
            if (fuScientistImage != null && fuScientistImage.HasFile)
            {
                try
                {
                    string fileExtension = Path.GetExtension(fuScientistImage.FileName).ToLower();
                    string[] allowedExtensions = { ".jpg", ".jpeg", ".png", ".webp" };

                    if (Array.IndexOf(allowedExtensions, fileExtension) < 0)
                    {
                        if (lblSciImageError != null)
                        {
                            lblSciImageError.Text = "Please select a valid image file (.jpg, .jpeg, .png, .webp).";
                            lblSciImageError.Visible = true;
                        }
                        isValid = false;
                    }
                    else if (fuScientistImage.PostedFile.ContentLength > 5 * 1024 * 1024)
                    {
                        if (lblSciImageError != null)
                        {
                            lblSciImageError.Text = "Image file must be less than 5MB.";
                            lblSciImageError.Visible = true;
                        }
                        isValid = false;
                    }
                    else
                    {
                        string slug = Regex.Replace(name.Replace("Dr.", "").Trim(), @"[^a-zA-Z0-9]+", "-").Trim('-').ToLower();
                        if (string.IsNullOrEmpty(slug)) slug = "scientist";

                        string uniqueFileName = string.Format("scientist-{0}-{1}-{2}{3}", slug, DateTime.UtcNow.ToString("yyyyMMddHHmmss"), Guid.NewGuid().ToString("N").Substring(0, 6), fileExtension);

                        string targetFolder = Server.MapPath("~/images/scientists/");
                        if (!Directory.Exists(targetFolder))
                        {
                            Directory.CreateDirectory(targetFolder);
                        }

                        string targetFilePath = Path.Combine(targetFolder, uniqueFileName);
                        fuScientistImage.SaveAs(targetFilePath);
                        savedImageUrl = "~/images/scientists/" + uniqueFileName;
                    }
                }
                catch (Exception ex)
                {
                    if (lblSciImageError != null)
                    {
                        lblSciImageError.Text = "Error uploading image: " + ex.Message;
                        lblSciImageError.Visible = true;
                    }
                    isValid = false;
                }
            }

            if (!isValid) return;

            try
            {
                string initials = "SC";
                string[] parts = name.Replace("Dr.", "").Trim().Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
                if (parts.Length > 1) initials = (parts[0][0].ToString() + parts[parts.Length - 1][0].ToString()).ToUpper();
                else if (parts.Length == 1 && parts[0].Length > 0) initials = parts[0].Substring(0, Math.Min(2, parts[0].Length)).ToUpper();

                string insertQuery = @"INSERT INTO dbo.Scientists (FullName, Title, Institution, Location, ResearchFocus, LaboratoryCode, Status, AvatarInitials, ImageUrl)
                                       VALUES (@Name, 'Principal Investigator', 'Apex Research Consortium', 'Cambridge, MA', @Focus, @LabCode, 'Active', @Initials, @ImageUrl)";

                SqlParameter[] parameters = {
                    new SqlParameter("@Name", name),
                    new SqlParameter("@Focus", focus),
                    new SqlParameter("@LabCode", labCode),
                    new SqlParameter("@Initials", initials),
                    new SqlParameter("@ImageUrl", string.IsNullOrEmpty(savedImageUrl) ? (object)DBNull.Value : savedImageUrl)
                };

                DBHelper.ExecuteNonQuery(insertQuery, parameters);

                if (txtNewSciName != null) txtNewSciName.Text = "";
                if (txtNewFocus != null) txtNewFocus.Text = "";
                if (txtNewLabCode != null) txtNewLabCode.Text = "";

                if (pnlAddScientist != null) pnlAddScientist.Visible = false;
                LoadScientists();
            }
            catch (Exception ex)
            {
                if (lblAddSciGeneralError != null)
                {
                    lblAddSciGeneralError.Text = "Error adding scientist: " + ex.Message;
                    lblAddSciGeneralError.Visible = true;
                }
            }
        }

        public string GetScientistAvatarMarkup(object imageUrlObj, object initialsObj, object fullNameObj)
        {
            string url = imageUrlObj != null && imageUrlObj != DBNull.Value ? imageUrlObj.ToString().Trim() : "";
            string initials = initialsObj != null && initialsObj != DBNull.Value ? HttpUtility.HtmlEncode(initialsObj.ToString()) : "SC";
            string name = fullNameObj != null && fullNameObj != DBNull.Value ? HttpUtility.HtmlAttributeEncode(fullNameObj.ToString()) : "Scientist";

            if (!string.IsNullOrEmpty(url))
            {
                string resolved = ResolveUrl(url);
                return string.Format("<div class=\"sci-init-avatar\" style=\"overflow:hidden; padding:0;\"><img src=\"{0}\" alt=\"{1}\" style=\"width:100%; height:100%; object-fit:cover;\" onerror=\"this.style.display='none';this.parentElement.innerHTML='{2}';\" /></div>",
                    resolved, name, initials);
            }
            return string.Format("<div class=\"sci-init-avatar\">{0}</div>", initials);
        }

        protected void btnCloseScientistDetails_Click(object sender, EventArgs e)
        {
            if (pnlScientistDetails != null)
            {
                pnlScientistDetails.Visible = false;
            }
        }

        protected void btnCloseDetailsModal_Click(object sender, EventArgs e)
        {
            if (pnlScientistDetails != null)
            {
                pnlScientistDetails.Visible = false;
            }
        }

        protected void rptScientistsTable_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "ViewProfile")
            {
                int sciId = Convert.ToInt32(e.CommandArgument);
                string query = "SELECT ScientistId, FullName, Title, Institution, Location, ResearchFocus, LaboratoryCode, ExperienceYears, PublicationsCount, CitationsCount, AvailabilityStatus, Status, Bio, AvatarInitials, ImageUrl FROM dbo.Scientists WHERE ScientistId = @Id";
                DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter[] { new SqlParameter("@Id", sciId) });

                if (dt != null && dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];
                    if (litDetailSciName != null) litDetailSciName.Text = row["FullName"] != DBNull.Value ? row["FullName"].ToString() : "";
                    if (litDetailLabCode != null) litDetailLabCode.Text = row["LaboratoryCode"] != DBNull.Value ? row["LaboratoryCode"].ToString() : "";
                    if (litDetailFocus != null) litDetailFocus.Text = row["ResearchFocus"] != DBNull.Value ? row["ResearchFocus"].ToString() : "";
                    
                    string avatarHtml = "SC";
                    string imgUrl = row["ImageUrl"] != DBNull.Value ? row["ImageUrl"].ToString().Trim() : "";
                    string initials = row["AvatarInitials"] != DBNull.Value ? row["AvatarInitials"].ToString() : "SC";
                    if (!string.IsNullOrEmpty(imgUrl))
                    {
                        avatarHtml = string.Format("<img src=\"{0}\" alt=\"{1}\" style=\"width:100%; height:100%; object-fit:cover; border-radius:50%;\" onerror=\"this.style.display='none';this.parentElement.innerHTML='{2}';\" />",
                            ResolveUrl(imgUrl), HttpUtility.HtmlAttributeEncode(row["FullName"]?.ToString() ?? "Scientist"), HttpUtility.HtmlEncode(initials));
                    }
                    else
                    {
                        avatarHtml = HttpUtility.HtmlEncode(initials);
                    }
                    if (litDetailAvatar != null) litDetailAvatar.Text = avatarHtml;
                    if (litDetailTitle != null) litDetailTitle.Text = row["Title"] != DBNull.Value ? row["Title"].ToString() : "Principal Researcher";
                    if (litDetailInstitution != null) litDetailInstitution.Text = row["Institution"] != DBNull.Value ? row["Institution"].ToString() : "PharmaLink Research Institute";
                    if (litDetailLocation != null) litDetailLocation.Text = row["Location"] != DBNull.Value ? row["Location"].ToString() : "Cambridge, MA";
                    if (litDetailExperience != null) litDetailExperience.Text = row["ExperienceYears"] != DBNull.Value ? row["ExperienceYears"].ToString() : "10+ Yrs";
                    
                    string status = row["Status"] != DBNull.Value ? row["Status"].ToString() : "Active";
                    if (litDetailStatus != null)
                    {
                        litDetailStatus.Text = status == "Active"
                            ? "<span style='color:#059669; font-weight:700;'>● Active</span>"
                            : "<span style='color:#6B7280; font-weight:700;'>● " + status + "</span>";
                    }

                    if (litDetailBio != null)
                    {
                        litDetailBio.Text = row["Bio"] != DBNull.Value && !string.IsNullOrWhiteSpace(row["Bio"].ToString())
                            ? row["Bio"].ToString()
                            : "Principal investigator specialized in translational clinical research, biomolecular testing, and innovative drug discovery methodologies.";
                    }

                    if (pnlScientistDetails != null)
                    {
                        pnlScientistDetails.Visible = true;
                    }
                }
            }
        }
    }
}