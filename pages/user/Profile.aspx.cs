using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;
using Clinical_trials.Data;

namespace Clinical_trials.pages.user
{
    public partial class Profile : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUserProfile();
            }
        }

        private void LoadUserProfile()
        {
            string sessionUserId = Session["UserId"] as string;
            string sessionEmail = Session["UserEmail"] as string;

            string query;
            SqlParameter[] parameters;

            if (!string.IsNullOrEmpty(sessionUserId) && int.TryParse(sessionUserId, out int uid))
            {
                query = "SELECT TOP 1 * FROM dbo.Users WHERE UserId = @UserId OR Email = @Email";
                parameters = new SqlParameter[] {
                    new SqlParameter("@UserId", uid),
                    new SqlParameter("@Email", sessionEmail ?? "")
                };
            }
            else if (!string.IsNullOrEmpty(sessionEmail))
            {
                query = "SELECT TOP 1 * FROM dbo.Users WHERE Email = @Email";
                parameters = new SqlParameter[] {
                    new SqlParameter("@Email", sessionEmail)
                };
            }
            else
            {
                query = "SELECT TOP 1 * FROM dbo.Users ORDER BY UserId ASC";
                parameters = null;
            }

            DataTable dt = DBHelper.ExecuteQuery(query, parameters);

            int currentUserId = 1001;

            if (dt != null && dt.Rows.Count > 0)
            {
                DataRow r = dt.Rows[0];
                currentUserId = Convert.ToInt32(r["UserId"]);
                string fullName = r["FullName"] != null ? r["FullName"].ToString() : "Alex Rivera";
                string email = r["Email"] != null ? r["Email"].ToString() : "arivera.participant@example.com";
                string role = r["Role"] != null && r["Role"] != DBNull.Value ? r["Role"].ToString() : "Clinical Trial Participant";
                string phone = r["PhoneNumber"] != null && r["PhoneNumber"] != DBNull.Value ? r["PhoneNumber"].ToString() : "+1 (555) 019-2834";
                string address = r["ResidentialAddress"] != null && r["ResidentialAddress"] != DBNull.Value ? r["ResidentialAddress"].ToString() : "402 Science Park Way, Apt 3B Cambridge, MA 02142";
                string initials = r["AvatarInitials"] != null && r["AvatarInitials"] != DBNull.Value ? r["AvatarInitials"].ToString() : GetInitials(fullName);

                DateTime dob = DateTime.Now.AddYears(-35);
                if (r["DateOfBirth"] != null && r["DateOfBirth"] != DBNull.Value)
                {
                    DateTime.TryParse(r["DateOfBirth"].ToString(), out dob);
                }

                int age = DateTime.Today.Year - dob.Year;
                if (dob.Date > DateTime.Today.AddYears(-age)) age--;

                // View Mode
                if (litViewFullName != null) litViewFullName.Text = fullName;
                if (litViewName != null) litViewName.Text = fullName;
                if (litViewEmail != null) litViewEmail.Text = email;
                if (litInitials != null) litInitials.Text = initials;
                if (litViewRole != null) litViewRole.Text = role;
                if (litViewPhone != null) litViewPhone.Text = phone;
                if (litViewAddress != null) litViewAddress.Text = address;
                if (litViewDob != null) litViewDob.Text = $"{dob:MMM dd, yyyy} ({age} y/o)";

                // Edit Mode
                if (txtEditFullName != null) txtEditFullName.Text = fullName;
                if (txtEditEmail != null) txtEditEmail.Text = email;
                if (txtEditPhone != null) txtEditPhone.Text = phone;
                if (txtEditAddress != null) txtEditAddress.Text = address;
                if (txtEditDob != null) txtEditDob.Text = dob.ToString("yyyy-MM-dd");

                // Save current user info in session
                Session["UserId"] = currentUserId.ToString();
                Session["UserEmail"] = email;
                Session["UserFullName"] = fullName;
            }

            // Load Enrollments & Prescriptions
            LoadEnrollments(currentUserId);
            LoadPrescriptions(currentUserId);
            LoadSavedBookmarks(currentUserId);
        }

        private void LoadEnrollments(int userId)
        {
            string query = "SELECT * FROM dbo.UserEnrollments WHERE UserId = @UserId";
            DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter[] { new SqlParameter("@UserId", userId) });

            if (dt == null || dt.Rows.Count == 0)
            {
                // Fallback query across table or default seed
                dt = DBHelper.ExecuteQuery("SELECT TOP 2 * FROM dbo.UserEnrollments ORDER BY EnrollmentId ASC");
            }

            if (dt != null && dt.Rows.Count > 0)
            {
                if (rptEnrollments != null)
                {
                    rptEnrollments.DataSource = dt;
                    rptEnrollments.DataBind();
                }
                if (pnlNoEnrollments != null) pnlNoEnrollments.Visible = false;
            }
            else
            {
                DataTable fallbackDt = new DataTable();
                fallbackDt.Columns.Add("ProtocolNumber", typeof(string));
                fallbackDt.Columns.Add("ProtocolTitle", typeof(string));
                fallbackDt.Columns.Add("Status", typeof(string));

                fallbackDt.Rows.Add("Protocol #NR-4092", "Phase II Neuro-Research", "Active");

                if (rptEnrollments != null)
                {
                    rptEnrollments.DataSource = fallbackDt;
                    rptEnrollments.DataBind();
                }
                if (pnlNoEnrollments != null) pnlNoEnrollments.Visible = false;
            }
        }

        private void LoadPrescriptions(int userId)
        {
            string query = "SELECT * FROM dbo.UserPrescriptions WHERE UserId = @UserId";
            DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter[] { new SqlParameter("@UserId", userId) });

            if (dt == null || dt.Rows.Count == 0)
            {
                dt = DBHelper.ExecuteQuery("SELECT TOP 3 * FROM dbo.UserPrescriptions ORDER BY PrescriptionId ASC");
            }

            if (dt != null && dt.Rows.Count > 0)
            {
                if (rptPrescriptions != null)
                {
                    rptPrescriptions.DataSource = dt;
                    rptPrescriptions.DataBind();
                }
                if (pnlNoPrescriptions != null) pnlNoPrescriptions.Visible = false;
            }
            else
            {
                DataTable fallbackDt = new DataTable();
                fallbackDt.Columns.Add("Medication", typeof(string));
                fallbackDt.Columns.Add("Dosage", typeof(string));
                fallbackDt.Columns.Add("Frequency", typeof(string));

                fallbackDt.Rows.Add("Albuterol Sulfate", "90mcg inhaler", "As Needed (PRN)");
                fallbackDt.Rows.Add("Loratadine", "10mg tablet", "Daily");

                if (rptPrescriptions != null)
                {
                    rptPrescriptions.DataSource = fallbackDt;
                    rptPrescriptions.DataBind();
                }
                if (pnlNoPrescriptions != null) pnlNoPrescriptions.Visible = false;
            }
        }

        private void LoadSavedBookmarks(int userId)
        {
            string query = @"SELECT b.BookmarkId, m.MedicineId, m.CompoundId, m.Name, m.Category, m.PhaseStatus, m.Availability
                             FROM dbo.UserBookmarks b
                             INNER JOIN dbo.Medicines m ON b.MedicineId = m.MedicineId
                             WHERE b.UserId = @UserId
                             ORDER BY b.BookmarkId DESC";

            DataTable dt = null;
            try
            {
                dt = DBHelper.ExecuteQuery(query, new SqlParameter[] { new SqlParameter("@UserId", userId) });
            }
            catch { }

            // If empty, check session bookmarks
            if ((dt == null || dt.Rows.Count == 0) && Session["UserBookmarkedMedIds"] is HashSet<int> sessionIds && sessionIds.Count > 0)
            {
                string idList = string.Join(",", sessionIds);
                try
                {
                    dt = DBHelper.ExecuteQuery($"SELECT MedicineId, CompoundId, Name, Category, PhaseStatus, Availability FROM dbo.Medicines WHERE MedicineId IN ({idList})");
                }
                catch { }
            }

            if (dt != null && dt.Rows.Count > 0)
            {
                if (rptSavedBookmarks != null)
                {
                    rptSavedBookmarks.DataSource = dt;
                    rptSavedBookmarks.DataBind();
                }
                if (pnlNoBookmarks != null) pnlNoBookmarks.Visible = false;
            }
            else
            {
                if (rptSavedBookmarks != null)
                {
                    rptSavedBookmarks.DataSource = null;
                    rptSavedBookmarks.DataBind();
                }
                if (pnlNoBookmarks != null) pnlNoBookmarks.Visible = true;
            }
        }

        protected void rptSavedBookmarks_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "RemoveBookmark")
            {
                int medId = Convert.ToInt32(e.CommandArgument);
                int userId = 1001;
                if (Session["UserId"] != null && int.TryParse(Session["UserId"].ToString(), out int uid))
                {
                    userId = uid;
                }

                try
                {
                    DBHelper.ExecuteNonQuery(
                        "DELETE FROM dbo.UserBookmarks WHERE UserId = @UserId AND MedicineId = @MedId",
                        new SqlParameter[] { new SqlParameter("@UserId", userId), new SqlParameter("@MedId", medId) }
                    );
                }
                catch { }

                if (Session["UserBookmarkedMedIds"] is HashSet<int> sessionBookmarks)
                {
                    sessionBookmarks.Remove(medId);
                    Session["UserBookmarkedMedIds"] = sessionBookmarks;
                }

                LoadSavedBookmarks(userId);
            }
        }

        protected void btnToggleEdit_Click(object sender, EventArgs e)
        {
            if (pnlViewMode != null) pnlViewMode.Visible = !pnlViewMode.Visible;
            if (pnlEditMode != null) pnlEditMode.Visible = !pnlEditMode.Visible;
            if (litEditBtnText != null && pnlEditMode != null) litEditBtnText.Text = pnlEditMode.Visible ? "Cancel Edit" : "Edit Profile";
            if (lblSaveSuccess != null) lblSaveSuccess.Visible = false;
            if (lblSaveError != null) lblSaveError.Visible = false;
        }

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            ClearErrors();

            bool isValid = true;
            string fullName = txtEditFullName != null ? txtEditFullName.Text.Trim() : "";
            string email = txtEditEmail != null ? txtEditEmail.Text.Trim() : "";
            string phone = txtEditPhone != null ? txtEditPhone.Text.Trim() : "";
            string address = txtEditAddress != null ? txtEditAddress.Text.Trim() : "";
            string dobStr = txtEditDob != null ? txtEditDob.Text.Trim() : "";

            if (string.IsNullOrWhiteSpace(fullName))
            {
                if (lblFullNameError != null)
                {
                    lblFullNameError.Text = "Full name cannot be empty.";
                    lblFullNameError.Visible = true;
                }
                isValid = false;
            }

            if (string.IsNullOrWhiteSpace(email))
            {
                if (lblEmailError != null)
                {
                    lblEmailError.Text = "Email address cannot be empty.";
                    lblEmailError.Visible = true;
                }
                isValid = false;
            }
            else if (!Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                if (lblEmailError != null)
                {
                    lblEmailError.Text = "Please enter a valid email address.";
                    lblEmailError.Visible = true;
                }
                isValid = false;
            }

            if (string.IsNullOrWhiteSpace(phone))
            {
                if (lblPhoneError != null)
                {
                    lblPhoneError.Text = "Phone number is required.";
                    lblPhoneError.Visible = true;
                }
                isValid = false;
            }

            if (string.IsNullOrWhiteSpace(address))
            {
                if (lblAddressError != null)
                {
                    lblAddressError.Text = "Residential address is required.";
                    lblAddressError.Visible = true;
                }
                isValid = false;
            }

            DateTime parsedDob = DateTime.Now.AddYears(-30);
            if (!string.IsNullOrWhiteSpace(dobStr))
            {
                if (!DateTime.TryParse(dobStr, out parsedDob))
                {
                    if (lblDobError != null)
                    {
                        lblDobError.Text = "Please enter a valid date of birth.";
                        lblDobError.Visible = true;
                    }
                    isValid = false;
                }
            }

            if (!isValid) return;

            try
            {
                string initials = GetInitials(fullName);
                string sessionUserId = Session["UserId"] as string;
                string oldEmail = Session["UserEmail"] as string ?? "arivera.participant@example.com";

                string updateQuery = @"UPDATE dbo.Users 
                                       SET FullName = @FullName, Email = @Email, PhoneNumber = @Phone, 
                                           ResidentialAddress = @Address, DateOfBirth = @Dob, AvatarInitials = @Initials
                                       WHERE Email = @OldEmail OR (UserId = @UserId AND @UserId > 0)";

                int uid = 0;
                int.TryParse(sessionUserId, out uid);

                SqlParameter[] parameters = {
                    new SqlParameter("@FullName", fullName),
                    new SqlParameter("@Email", email),
                    new SqlParameter("@Phone", phone),
                    new SqlParameter("@Address", address),
                    new SqlParameter("@Dob", (object)parsedDob ?? DBNull.Value),
                    new SqlParameter("@Initials", initials),
                    new SqlParameter("@OldEmail", oldEmail),
                    new SqlParameter("@UserId", uid)
                };

                DBHelper.ExecuteNonQuery(updateQuery, parameters);

                // Update session
                Session["UserEmail"] = email;
                Session["UserFullName"] = fullName;

                // Refresh View State
                int age = DateTime.Today.Year - parsedDob.Year;
                if (parsedDob.Date > DateTime.Today.AddYears(-age)) age--;

                if (litViewFullName != null) litViewFullName.Text = fullName;
                if (litViewName != null) litViewName.Text = fullName;
                if (litViewEmail != null) litViewEmail.Text = email;
                if (litViewPhone != null) litViewPhone.Text = phone;
                if (litViewAddress != null) litViewAddress.Text = address;
                if (litInitials != null) litInitials.Text = initials;
                if (litViewDob != null) litViewDob.Text = $"{parsedDob:MMM dd, yyyy} ({age} y/o)";

                if (pnlEditMode != null) pnlEditMode.Visible = false;
                if (pnlViewMode != null) pnlViewMode.Visible = true;
                if (litEditBtnText != null) litEditBtnText.Text = "Edit Profile";
                if (lblSaveSuccess != null)
                {
                    lblSaveSuccess.Text = "Profile information updated successfully!";
                    lblSaveSuccess.Visible = true;
                }
            }
            catch (Exception ex)
            {
                if (lblSaveError != null)
                {
                    lblSaveError.Text = "Error saving profile: " + ex.Message;
                    lblSaveError.Visible = true;
                }
            }
        }

        private void ClearErrors()
        {
            if (lblFullNameError != null) lblFullNameError.Visible = false;
            if (lblEmailError != null) lblEmailError.Visible = false;
            if (lblPhoneError != null) lblPhoneError.Visible = false;
            if (lblAddressError != null) lblAddressError.Visible = false;
            if (lblDobError != null) lblDobError.Visible = false;
            if (lblSaveError != null) lblSaveError.Visible = false;
            if (lblSaveSuccess != null) lblSaveSuccess.Visible = false;
        }

        private string GetInitials(string name)
        {
            if (string.IsNullOrWhiteSpace(name)) return "US";
            string[] parts = name.Trim().Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            string initials = "";
            foreach (var p in parts)
            {
                if (!string.IsNullOrEmpty(p) && !p.ToLower().StartsWith("dr") && !p.ToLower().StartsWith("mr") && !p.ToLower().StartsWith("ms"))
                {
                    initials += char.ToUpper(p[0]);
                    if (initials.Length >= 2) break;
                }
            }
            return string.IsNullOrEmpty(initials) ? "US" : initials;
        }
    }
}