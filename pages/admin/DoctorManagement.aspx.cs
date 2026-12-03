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
    public partial class DoctorManagement : Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDoctors();
            }
        }

        private void LoadDoctors(string search = null)
        {
            // Total Doctors
            object totalObj = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.Doctors");
            int totalDocs = totalObj != null && totalObj != DBNull.Value ? Convert.ToInt32(totalObj) : 0;
            if (litTotalDoctorsCount != null)
            {
                litTotalDoctorsCount.Text = totalDocs.ToString("N0");
            }

            // Available Doctors
            object availObj = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.Doctors WHERE IsAvailable = 1");
            int availDocs = availObj != null && availObj != DBNull.Value ? Convert.ToInt32(availObj) : 0;
            if (litAvailDoctorsCount != null)
            {
                litAvailDoctorsCount.Text = availDocs.ToString("N0");
            }

            string query = "SELECT DoctorId, DoctorCode, FullName, Specialization, ContactEmail, ContactPhone, IsAvailable, AvatarInitials, ImageUrl FROM dbo.Doctors WHERE 1=1";
            var parameters = new System.Collections.Generic.List<SqlParameter>();

            if (!string.IsNullOrEmpty(search))
            {
                query += " AND (FullName LIKE @Search OR Specialization LIKE @Search OR DoctorCode LIKE @Search OR ContactEmail LIKE @Search)";
                parameters.Add(new SqlParameter("@Search", "%" + search.Trim() + "%"));
            }

            query += " ORDER BY DoctorId ASC";

            DataTable dt = DBHelper.ExecuteQuery(query, parameters.ToArray());

            if (rptDoctorsTable != null)
            {
                rptDoctorsTable.DataSource = dt;
                rptDoctorsTable.DataBind();
            }
        }

        protected void txtSearchDoc_TextChanged(object sender, EventArgs e)
        {
            LoadDoctors(txtSearchDoc != null ? txtSearchDoc.Text.Trim() : "");
        }

        protected void btnToggleAddDoc_Click(object sender, EventArgs e)
        {
            if (pnlAddDoctor != null) pnlAddDoctor.Visible = !pnlAddDoctor.Visible;
            if (lblDocNameError != null) lblDocNameError.Visible = false;
            if (lblSpecError != null) lblSpecError.Visible = false;
            if (lblDocEmailError != null) lblDocEmailError.Visible = false;
            if (lblDocPhoneError != null) lblDocPhoneError.Visible = false;
            if (lblDocImageError != null) lblDocImageError.Visible = false;
            if (lblAddDocGeneralError != null) lblAddDocGeneralError.Visible = false;
        }

        protected void btnSaveNewDoctor_Click(object sender, EventArgs e)
        {
            if (lblDocNameError != null) lblDocNameError.Visible = false;
            if (lblSpecError != null) lblSpecError.Visible = false;
            if (lblDocEmailError != null) lblDocEmailError.Visible = false;
            if (lblDocPhoneError != null) lblDocPhoneError.Visible = false;
            if (lblDocImageError != null) lblDocImageError.Visible = false;
            if (lblAddDocGeneralError != null) lblAddDocGeneralError.Visible = false;

            bool isValid = true;
            string name = txtNewDocName != null ? txtNewDocName.Text.Trim() : "";
            string spec = txtNewSpecialization != null ? txtNewSpecialization.Text.Trim() : "";
            string email = txtNewDocEmail != null ? txtNewDocEmail.Text.Trim() : "";
            string phone = txtNewDocPhone != null ? txtNewDocPhone.Text.Trim() : "";
            string savedImageUrl = null;

            // Pure C# Validations
            if (string.IsNullOrWhiteSpace(name))
            {
                if (lblDocNameError != null)
                {
                    lblDocNameError.Text = "Doctor full name is required.";
                    lblDocNameError.Visible = true;
                }
                isValid = false;
            }

            if (string.IsNullOrWhiteSpace(spec))
            {
                if (lblSpecError != null)
                {
                    lblSpecError.Text = "Medical specialization is required.";
                    lblSpecError.Visible = true;
                }
                isValid = false;
            }

            if (string.IsNullOrWhiteSpace(email))
            {
                if (lblDocEmailError != null)
                {
                    lblDocEmailError.Text = "Contact email is required.";
                    lblDocEmailError.Visible = true;
                }
                isValid = false;
            }
            else if (!Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                if (lblDocEmailError != null)
                {
                    lblDocEmailError.Text = "Please enter a valid email address.";
                    lblDocEmailError.Visible = true;
                }
                isValid = false;
            }

            if (string.IsNullOrWhiteSpace(phone))
            {
                if (lblDocPhoneError != null)
                {
                    lblDocPhoneError.Text = "Contact phone is required.";
                    lblDocPhoneError.Visible = true;
                }
                isValid = false;
            }

            // Image file upload validation & saving
            if (fuDoctorImage != null && fuDoctorImage.HasFile)
            {
                try
                {
                    string fileExtension = Path.GetExtension(fuDoctorImage.FileName).ToLower();
                    string[] allowedExtensions = { ".jpg", ".jpeg", ".png", ".webp" };

                    if (Array.IndexOf(allowedExtensions, fileExtension) < 0)
                    {
                        if (lblDocImageError != null)
                        {
                            lblDocImageError.Text = "Please select a valid image file (.jpg, .jpeg, .png, .webp).";
                            lblDocImageError.Visible = true;
                        }
                        isValid = false;
                    }
                    else if (fuDoctorImage.PostedFile.ContentLength > 5 * 1024 * 1024) // 5MB limit
                    {
                        if (lblDocImageError != null)
                        {
                            lblDocImageError.Text = "Doctor image file must be less than 5MB.";
                            lblDocImageError.Visible = true;
                        }
                        isValid = false;
                    }
                    else
                    {
                        // Clean doctor name for filename slug
                        string slug = Regex.Replace(name.Replace("Dr.", "").Trim(), @"[^a-zA-Z0-9]+", "-").Trim('-').ToLower();
                        if (string.IsNullOrEmpty(slug)) slug = "doctor";

                        // Generate unique conflict-free filename: doctor-{slug}-{timestamp}-{guid}.ext
                        string uniqueFileName = string.Format("doctor-{0}-{1}-{2}{3}", slug, DateTime.UtcNow.ToString("yyyyMMddHHmmss"), Guid.NewGuid().ToString("N").Substring(0, 6), fileExtension);

                        string targetFolder = Server.MapPath("~/images/doctors/");
                        if (!Directory.Exists(targetFolder))
                        {
                            Directory.CreateDirectory(targetFolder);
                        }

                        string targetFilePath = Path.Combine(targetFolder, uniqueFileName);
                        fuDoctorImage.SaveAs(targetFilePath);

                        // Store virtual URL in database format: ~/images/doctors/{filename}
                        savedImageUrl = "~/images/doctors/" + uniqueFileName;
                    }
                }
                catch (Exception ex)
                {
                    if (lblDocImageError != null)
                    {
                        lblDocImageError.Text = "Error uploading image: " + ex.Message;
                        lblDocImageError.Visible = true;
                    }
                    isValid = false;
                }
            }

            if (!isValid) return;

            try
            {
                string initials = "DR";
                string[] parts = name.Replace("Dr.", "").Trim().Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
                if (parts.Length > 1) initials = (parts[0][0].ToString() + parts[parts.Length - 1][0].ToString()).ToUpper();
                else if (parts.Length == 1 && parts[0].Length > 0) initials = parts[0].Substring(0, Math.Min(2, parts[0].Length)).ToUpper();

                string doctorCode = "MD-" + new Random().Next(1000, 9999);

                string insertQuery = @"INSERT INTO dbo.Doctors (DoctorCode, FullName, Specialization, Title, HospitalAffiliation, Location, ContactEmail, ContactPhone, AvailabilityStatus, IsAvailable, AvatarInitials, ImageUrl)
                                       VALUES (@DoctorCode, @Name, @Spec, @Spec + ' Specialist', 'PharmaLink Clinical Center', 'Cambridge, MA', @Email, @Phone, 'Accepting Participants', 1, @Initials, @ImageUrl)";

                SqlParameter[] parameters = {
                    new SqlParameter("@DoctorCode", doctorCode),
                    new SqlParameter("@Name", name),
                    new SqlParameter("@Spec", spec),
                    new SqlParameter("@Email", email),
                    new SqlParameter("@Phone", phone),
                    new SqlParameter("@Initials", initials),
                    new SqlParameter("@ImageUrl", string.IsNullOrEmpty(savedImageUrl) ? (object)DBNull.Value : savedImageUrl)
                };

                DBHelper.ExecuteNonQuery(insertQuery, parameters);

                // Reset inputs
                if (txtNewDocName != null) txtNewDocName.Text = "";
                if (txtNewSpecialization != null) txtNewSpecialization.Text = "";
                if (txtNewDocEmail != null) txtNewDocEmail.Text = "";
                if (txtNewDocPhone != null) txtNewDocPhone.Text = "";

                if (pnlAddDoctor != null) pnlAddDoctor.Visible = false;
                LoadDoctors();
            }
            catch (Exception ex)
            {
                if (lblAddDocGeneralError != null)
                {
                    lblAddDocGeneralError.Text = "Error adding clinical expert: " + ex.Message;
                    lblAddDocGeneralError.Visible = true;
                }
            }
        }

        public string GetDoctorAvatarMarkup(object imageUrlObj, object initialsObj, object fullNameObj)
        {
            string url = imageUrlObj != null && imageUrlObj != DBNull.Value ? imageUrlObj.ToString().Trim() : "";
            string initials = initialsObj != null && initialsObj != DBNull.Value ? HttpUtility.HtmlEncode(initialsObj.ToString()) : "DR";
            string name = fullNameObj != null && fullNameObj != DBNull.Value ? HttpUtility.HtmlAttributeEncode(fullNameObj.ToString()) : "Doctor";

            if (!string.IsNullOrEmpty(url))
            {
                string resolved = ResolveUrl(url);
                return string.Format("<div class=\"doc-init-avatar\" style=\"overflow:hidden; padding:0;\"><img src=\"{0}\" alt=\"{1}\" style=\"width:100%; height:100%; object-fit:cover;\" onerror=\"this.style.display='none';this.parentElement.innerHTML='{2}';\" /></div>",
                    resolved, name, initials);
            }
            return string.Format("<div class=\"doc-init-avatar\">{0}</div>", initials);
        }

        protected void btnCloseDoctorDetails_Click(object sender, EventArgs e)
        {
            if (pnlDoctorDetails != null)
            {
                pnlDoctorDetails.Visible = false;
            }
        }

        protected void rptDoctorsTable_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "ToggleAvailability")
            {
                int docId = Convert.ToInt32(e.CommandArgument);
                DBHelper.ExecuteNonQuery("UPDATE dbo.Doctors SET IsAvailable = CASE WHEN IsAvailable = 1 THEN 0 ELSE 1 END WHERE DoctorId = @Id",
                    new SqlParameter[] { new SqlParameter("@Id", docId) });
                LoadDoctors(txtSearchDoc != null ? txtSearchDoc.Text.Trim() : "");
            }
            else if (e.CommandName == "ViewDetails")
            {
                int docId = Convert.ToInt32(e.CommandArgument);
                string query = "SELECT DoctorId, DoctorCode, FullName, Degrees, Specialization, Title, HospitalAffiliation, Location, ContactEmail, ContactPhone, AvailabilityStatus, IsAvailable, Bio, AvatarInitials, ImageUrl FROM dbo.Doctors WHERE DoctorId = @Id";
                DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter[] { new SqlParameter("@Id", docId) });

                if (dt != null && dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];
                    if (litDetailDocName != null) litDetailDocName.Text = row["FullName"] != DBNull.Value ? row["FullName"].ToString() : "";
                    if (litDetailDocCode != null) litDetailDocCode.Text = row["DoctorCode"] != DBNull.Value ? row["DoctorCode"].ToString() : "";
                    if (litDetailSpecialization != null) litDetailSpecialization.Text = row["Specialization"] != DBNull.Value ? row["Specialization"].ToString() : "";
                    if (litDetailDegrees != null) litDetailDegrees.Text = (row["Degrees"] != DBNull.Value ? row["Degrees"].ToString() : "") + (!string.IsNullOrEmpty(row["Title"]?.ToString()) ? " (" + row["Title"].ToString() + ")" : "");
                    
                    // Render avatar or uploaded photo
                    string avatarHtml = "DR";
                    string imgUrl = row["ImageUrl"] != DBNull.Value ? row["ImageUrl"].ToString().Trim() : "";
                    string initials = row["AvatarInitials"] != DBNull.Value ? row["AvatarInitials"].ToString() : "DR";
                    if (!string.IsNullOrEmpty(imgUrl))
                    {
                        avatarHtml = string.Format("<img src=\"{0}\" alt=\"{1}\" style=\"width:100%; height:100%; object-fit:cover; border-radius:50%;\" onerror=\"this.style.display='none';this.parentElement.innerHTML='{2}';\" />",
                            ResolveUrl(imgUrl), HttpUtility.HtmlAttributeEncode(row["FullName"]?.ToString() ?? "Doctor"), HttpUtility.HtmlEncode(initials));
                    }
                    else
                    {
                        avatarHtml = HttpUtility.HtmlEncode(initials);
                    }
                    if (litDetailAvatar != null) litDetailAvatar.Text = avatarHtml;
                    
                    bool isAvail = row["IsAvailable"] != DBNull.Value && Convert.ToBoolean(row["IsAvailable"]);
                    if (litDetailStatus != null)
                    {
                        litDetailStatus.Text = isAvail 
                            ? "<span style='color:#059669; font-weight:700;'>● Available</span>" 
                            : "<span style='color:#DC2626; font-weight:700;'>● Unavailable</span>";
                    }

                    if (litDetailEmail != null) litDetailEmail.Text = row["ContactEmail"] != DBNull.Value ? row["ContactEmail"].ToString() : "N/A";
                    if (litDetailPhone != null) litDetailPhone.Text = row["ContactPhone"] != DBNull.Value ? row["ContactPhone"].ToString() : "N/A";
                    if (litDetailHospital != null) litDetailHospital.Text = row["HospitalAffiliation"] != DBNull.Value ? row["HospitalAffiliation"].ToString() : "PharmaLink Medical Network";
                    if (litDetailLocation != null) litDetailLocation.Text = row["Location"] != DBNull.Value ? row["Location"].ToString() : "Primary Care Unit";
                    if (litDetailBio != null) litDetailBio.Text = row["Bio"] != DBNull.Value && !string.IsNullOrWhiteSpace(row["Bio"].ToString()) ? row["Bio"].ToString() : "Clinical trial lead specialist accredited in specialized biopharmaceutical research and patient care.";

                    if (pnlDoctorDetails != null)
                    {
                        pnlDoctorDetails.Visible = true;
                    }
                }
            }
        }
    }
}