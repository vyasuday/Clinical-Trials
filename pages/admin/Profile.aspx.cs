using System;
using System.Data;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;
using Clinical_trials.Data;

namespace Clinical_trials.pages.admin
{
    public partial class Profile : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadAdminProfile();
            }
        }

        private int GetCurrentAdminId()
        {
            if (Session["AdminId"] != null && int.TryParse(Session["AdminId"].ToString(), out int sId))
            {
                return sId;
            }

            string email = Session["AdminEmail"] != null ? Session["AdminEmail"].ToString() : "admin@pharmalink.com";
            object idObj = DBHelper.ExecuteScalar("SELECT TOP 1 AdminId FROM dbo.Admins WHERE Email = @Email", new SqlParameter[] { new SqlParameter("@Email", email) });
            if (idObj != null && idObj != DBNull.Value)
            {
                int resolvedId = Convert.ToInt32(idObj);
                Session["AdminId"] = resolvedId.ToString();
                return resolvedId;
            }

            // Fallback to top admin record
            object firstAdminId = DBHelper.ExecuteScalar("SELECT TOP 1 AdminId FROM dbo.Admins ORDER BY AdminId ASC");
            if (firstAdminId != null && firstAdminId != DBNull.Value)
            {
                int firstId = Convert.ToInt32(firstAdminId);
                Session["AdminId"] = firstId.ToString();
                return firstId;
            }

            return 1;
        }

        private void LoadAdminProfile()
        {
            int adminId = GetCurrentAdminId();
            string query = "SELECT TOP 1 * FROM dbo.Admins WHERE AdminId = @AdminId";
            DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter[] { new SqlParameter("@AdminId", adminId) });

            if (dt == null || dt.Rows.Count == 0)
            {
                dt = DBHelper.ExecuteQuery("SELECT TOP 1 * FROM dbo.Admins ORDER BY AdminId ASC");
            }

            if (dt != null && dt.Rows.Count > 0)
            {
                DataRow r = dt.Rows[0];
                string fullName = r["FullName"] != DBNull.Value ? r["FullName"].ToString() : "";
                string role = r["Role"] != DBNull.Value ? r["Role"].ToString() : "";
                string email = r["Email"] != DBNull.Value ? r["Email"].ToString() : "";
                string phone = r["Phone"] != DBNull.Value ? r["Phone"].ToString() : "";
                string dept = r["Department"] != DBNull.Value ? r["Department"].ToString() : "";
                string empId = r["EmployeeId"] != DBNull.Value ? r["EmployeeId"].ToString() : "";
                string accessLevel = r["AccessLevel"] != DBNull.Value ? r["AccessLevel"].ToString() : "Global Administrator";

                if (litAdminFullName != null) litAdminFullName.Text = fullName;
                if (litAdminRole != null) litAdminRole.Text = role;
                if (litAdminEmail != null) litAdminEmail.Text = email;
                if (litAdminPhone != null) litAdminPhone.Text = phone;
                if (litAdminDept != null) litAdminDept.Text = dept;
                if (litAdminEmpId != null) litAdminEmpId.Text = empId;
                if (litAdminAvatarInitials != null) litAdminAvatarInitials.Text = GetInitials(fullName);
                if (litAccessLevel != null) litAccessLevel.Text = accessLevel;

                if (txtEditAdminName != null) txtEditAdminName.Text = fullName;
                if (txtEditAdminRole != null) txtEditAdminRole.Text = role;
                if (txtEditAdminEmail != null) txtEditAdminEmail.Text = email;
                if (txtEditAdminPhone != null) txtEditAdminPhone.Text = phone;
                if (txtEditAdminDept != null) txtEditAdminDept.Text = dept;
            }

            LoadAdminScopeStats();
        }

        private void LoadAdminScopeStats()
        {
            // 1. Managed Users: dynamically count from dbo.Users
            object totalUsersObj = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.Users");
            int totalUsers = totalUsersObj != null && totalUsersObj != DBNull.Value ? Convert.ToInt32(totalUsersObj) : 0;
            if (litManagedUsersCount != null)
            {
                litManagedUsersCount.Text = totalUsers.ToString("N0");
            }

            // 2. Active Trials Overseen: dynamically count from dbo.Medicines
            object totalTrialsObj = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.Medicines");
            int totalTrials = totalTrialsObj != null && totalTrialsObj != DBNull.Value ? Convert.ToInt32(totalTrialsObj) : 0;
            if (litActiveTrialsCount != null)
            {
                litActiveTrialsCount.Text = totalTrials.ToString("N0");
            }
        }

        private string GetInitials(string name)
        {
            if (string.IsNullOrWhiteSpace(name)) return "AD";
            string[] parts = name.Trim().Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            string cleanName = "";
            foreach (var p in parts)
            {
                if (p.Equals("Dr.", StringComparison.OrdinalIgnoreCase) || p.Equals("Dr", StringComparison.OrdinalIgnoreCase) ||
                    p.Equals("Prof.", StringComparison.OrdinalIgnoreCase) || p.Equals("Mr.", StringComparison.OrdinalIgnoreCase) ||
                    p.Equals("Mrs.", StringComparison.OrdinalIgnoreCase) || p.Equals("Ms.", StringComparison.OrdinalIgnoreCase))
                {
                    continue;
                }
                cleanName += p + " ";
            }

            string[] cleanParts = cleanName.Trim().Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            if (cleanParts.Length >= 2)
            {
                return (cleanParts[0][0].ToString() + cleanParts[cleanParts.Length - 1][0].ToString()).ToUpper();
            }
            else if (cleanParts.Length == 1 && cleanParts[0].Length >= 2)
            {
                return cleanParts[0].Substring(0, 2).ToUpper();
            }
            else if (parts.Length >= 2)
            {
                return (parts[0][0].ToString() + parts[parts.Length - 1][0].ToString()).ToUpper();
            }
            return "AD";
        }

        protected void btnToggleAdminEdit_Click(object sender, EventArgs e)
        {
            bool isCurrentlyEditing = pnlAdminEdit != null && pnlAdminEdit.Visible;
            if (pnlAdminView != null) pnlAdminView.Visible = isCurrentlyEditing;
            if (pnlAdminEdit != null) pnlAdminEdit.Visible = !isCurrentlyEditing;

            if (litEditBtnLabel != null)
            {
                litEditBtnLabel.Text = !isCurrentlyEditing ? "Cancel Edit" : "Edit Details";
            }

            if (!isCurrentlyEditing)
            {
                // Reload current values into form inputs
                if (txtEditAdminName != null && litAdminFullName != null) txtEditAdminName.Text = litAdminFullName.Text;
                if (txtEditAdminRole != null && litAdminRole != null) txtEditAdminRole.Text = litAdminRole.Text;
                if (txtEditAdminEmail != null && litAdminEmail != null) txtEditAdminEmail.Text = litAdminEmail.Text;
                if (txtEditAdminPhone != null && litAdminPhone != null) txtEditAdminPhone.Text = litAdminPhone.Text;
                if (txtEditAdminDept != null && litAdminDept != null) txtEditAdminDept.Text = litAdminDept.Text;
            }

            if (lblAdminSaveSuccess != null) lblAdminSaveSuccess.Visible = false;
            if (lblAdminSaveError != null) lblAdminSaveError.Visible = false;
            ClearFieldErrors();
        }

        private void ClearFieldErrors()
        {
            if (lblAdminNameErr != null) lblAdminNameErr.Visible = false;
            if (lblAdminRoleErr != null) lblAdminRoleErr.Visible = false;
            if (lblAdminEmailErr != null) lblAdminEmailErr.Visible = false;
            if (lblAdminPhoneErr != null) lblAdminPhoneErr.Visible = false;
            if (lblAdminDeptErr != null) lblAdminDeptErr.Visible = false;
        }

        protected void btnSaveAdminProfile_Click(object sender, EventArgs e)
        {
            ClearFieldErrors();
            if (lblAdminSaveError != null) lblAdminSaveError.Visible = false;
            if (lblAdminSaveSuccess != null) lblAdminSaveSuccess.Visible = false;

            bool isValid = true;
            string name = txtEditAdminName != null ? txtEditAdminName.Text.Trim() : "";
            string role = txtEditAdminRole != null ? txtEditAdminRole.Text.Trim() : "";
            string email = txtEditAdminEmail != null ? txtEditAdminEmail.Text.Trim() : "";
            string phone = txtEditAdminPhone != null ? txtEditAdminPhone.Text.Trim() : "";
            string dept = txtEditAdminDept != null ? txtEditAdminDept.Text.Trim() : "";

            // Pure C# Server-Side Validations
            if (string.IsNullOrWhiteSpace(name))
            {
                if (lblAdminNameErr != null)
                {
                    lblAdminNameErr.Text = "Full name is required.";
                    lblAdminNameErr.Visible = true;
                }
                isValid = false;
            }

            if (string.IsNullOrWhiteSpace(role))
            {
                if (lblAdminRoleErr != null)
                {
                    lblAdminRoleErr.Text = "Role title is required.";
                    lblAdminRoleErr.Visible = true;
                }
                isValid = false;
            }

            if (string.IsNullOrWhiteSpace(email))
            {
                if (lblAdminEmailErr != null)
                {
                    lblAdminEmailErr.Text = "Email address is required.";
                    lblAdminEmailErr.Visible = true;
                }
                isValid = false;
            }
            else if (!Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                if (lblAdminEmailErr != null)
                {
                    lblAdminEmailErr.Text = "Please enter a valid email address.";
                    lblAdminEmailErr.Visible = true;
                }
                isValid = false;
            }

            if (string.IsNullOrWhiteSpace(phone))
            {
                if (lblAdminPhoneErr != null)
                {
                    lblAdminPhoneErr.Text = "Phone number is required.";
                    lblAdminPhoneErr.Visible = true;
                }
                isValid = false;
            }

            if (string.IsNullOrWhiteSpace(dept))
            {
                if (lblAdminDeptErr != null)
                {
                    lblAdminDeptErr.Text = "Department name is required.";
                    lblAdminDeptErr.Visible = true;
                }
                isValid = false;
            }

            if (!isValid) return;

            try
            {
                int adminId = GetCurrentAdminId();
                string updateQuery = @"UPDATE dbo.Admins 
                                       SET FullName = @FullName, 
                                           Role = @Role, 
                                           Email = @Email, 
                                           Phone = @Phone, 
                                           Department = @Department
                                       WHERE AdminId = @AdminId";

                SqlParameter[] parameters = {
                    new SqlParameter("@FullName", name),
                    new SqlParameter("@Role", role),
                    new SqlParameter("@Email", email),
                    new SqlParameter("@Phone", phone),
                    new SqlParameter("@Department", dept),
                    new SqlParameter("@AdminId", adminId)
                };

                int rowsAffected = DBHelper.ExecuteNonQuery(updateQuery, parameters);

                if (rowsAffected > 0)
                {
                    // Update Session variables
                    Session["AdminName"] = name;
                    Session["AdminFullName"] = name;
                    Session["AdminEmail"] = email;
                    Session["AdminRole"] = role;

                    // Update View Mode Literals
                    if (litAdminFullName != null) litAdminFullName.Text = name;
                    if (litAdminRole != null) litAdminRole.Text = role;
                    if (litAdminEmail != null) litAdminEmail.Text = email;
                    if (litAdminPhone != null) litAdminPhone.Text = phone;
                    if (litAdminDept != null) litAdminDept.Text = dept;
                    if (litAdminAvatarInitials != null) litAdminAvatarInitials.Text = GetInitials(name);

                    // Switch back to View Mode
                    if (pnlAdminEdit != null) pnlAdminEdit.Visible = false;
                    if (pnlAdminView != null) pnlAdminView.Visible = true;
                    if (litEditBtnLabel != null) litEditBtnLabel.Text = "Edit Details";

                    if (lblAdminSaveSuccess != null)
                    {
                        lblAdminSaveSuccess.Text = "Administrative profile updated successfully!";
                        lblAdminSaveSuccess.Visible = true;
                    }
                }
                else
                {
                    if (lblAdminSaveError != null)
                    {
                        lblAdminSaveError.Text = "No records were updated in the database. Please verify administrator identity.";
                        lblAdminSaveError.Visible = true;
                    }
                }
            }
            catch (Exception ex)
            {
                if (lblAdminSaveError != null)
                {
                    lblAdminSaveError.Text = "Error saving admin details: " + ex.Message;
                    lblAdminSaveError.Visible = true;
                }
            }
        }
    }
}