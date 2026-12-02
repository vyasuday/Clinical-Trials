using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using Clinical_trials.Data;

namespace Clinical_trials.layout
{
    public partial class UserMaster : MasterPage
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CheckUserSession();
                HighlightActiveNav();
                CheckApprovedMedicineNotification();
            }
        }

        private void CheckApprovedMedicineNotification()
        {
            // Only check notifications if user is logged in
            if (Session["UserId"] == null && Session["UserFullName"] == null && Session["UserEmail"] == null)
            {
                if (pnlMedicineApprovedToast != null) pnlMedicineApprovedToast.Visible = false;
                return;
            }

            string userName = Session["UserFullName"] != null ? Session["UserFullName"].ToString() : "";
            string userEmail = Session["UserEmail"] != null ? Session["UserEmail"].ToString() : "";

            try
            {
                // Ensure IsNotified column exists in dbo.SampleRequests table
                EnsureNotificationSchema();

                // Check for approved requests for this user that haven't been shown yet (IsNotified = 0 or NULL)
                string query = @"SELECT TOP 1 RequestId, MedicineName 
                                 FROM dbo.SampleRequests 
                                 WHERE Status = 'Approved' 
                                   AND (IsNotified IS NULL OR IsNotified = 0)
                                   AND (Username = @UserName OR Username = @UserEmail OR @UserName LIKE '%' + Username + '%')
                                 ORDER BY RequestId DESC";

                SqlParameter[] parameters = {
                    new SqlParameter("@UserName", userName),
                    new SqlParameter("@UserEmail", userEmail)
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);
                if (dt != null && dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];
                    int requestId = Convert.ToInt32(row["RequestId"]);
                    string medicineName = row["MedicineName"] != DBNull.Value ? row["MedicineName"].ToString() : "Medicine Compound";

                    // Store pending notification requestId in session so user can dismiss it
                    Session["PendingApprovedNotifId"] = requestId;

                    if (litApprovedMedName != null)
                    {
                        litApprovedMedName.Text = Server.HtmlEncode(medicineName);
                    }

                    if (lnkViewApprovedMed != null)
                    {
                        lnkViewApprovedMed.NavigateUrl = "~/pages/user/MedicineDetails.aspx?name=" + Server.UrlEncode(medicineName);
                    }

                    if (pnlMedicineApprovedToast != null)
                    {
                        pnlMedicineApprovedToast.Visible = true;
                    }

                    return;
                }
            }
            catch
            {
                // In fallback mode or if DB is offline, check session-based one-time notification
            }

            // Session-based one-time notification fallback
            if (Session["OneTimeApprovedMedicineName"] != null)
            {
                string medName = Session["OneTimeApprovedMedicineName"].ToString();
                Session.Remove("OneTimeApprovedMedicineName");

                if (litApprovedMedName != null)
                {
                    litApprovedMedName.Text = Server.HtmlEncode(medName);
                }
                if (lnkViewApprovedMed != null)
                {
                    lnkViewApprovedMed.NavigateUrl = "~/pages/user/MedicineDetails.aspx?name=" + Server.UrlEncode(medName);
                }
                if (pnlMedicineApprovedToast != null)
                {
                    pnlMedicineApprovedToast.Visible = true;
                }
            }
            else
            {
                if (pnlMedicineApprovedToast != null)
                {
                    pnlMedicineApprovedToast.Visible = false;
                }
            }
        }

        private static bool _schemaEnsured = false;
        private void EnsureNotificationSchema()
        {
            if (_schemaEnsured) return;

            try
            {
                string checkColSql = @"IF NOT EXISTS (
                    SELECT 1 FROM sys.columns 
                    WHERE object_id = OBJECT_ID('dbo.SampleRequests') 
                      AND name = 'IsNotified'
                )
                BEGIN
                    ALTER TABLE dbo.SampleRequests ADD IsNotified BIT NOT NULL DEFAULT 0;
                END";

                DBHelper.ExecuteNonQuery(checkColSql);
                _schemaEnsured = true;
            }
            catch
            {
                // Silently ignore if table does not exist or connection fails
            }
        }

        protected void btnDismissApprovedToast_Click(object sender, EventArgs e)
        {
            if (pnlMedicineApprovedToast != null)
            {
                pnlMedicineApprovedToast.Visible = false;
            }

            // Mark this notification as seen in the database
            if (Session["PendingApprovedNotifId"] != null)
            {
                int reqId = Convert.ToInt32(Session["PendingApprovedNotifId"]);
                Session.Remove("PendingApprovedNotifId");

                try
                {
                    DBHelper.ExecuteNonQuery(
                        "UPDATE dbo.SampleRequests SET IsNotified = 1 WHERE RequestId = @Id",
                        new SqlParameter[] { new SqlParameter("@Id", reqId) }
                    );
                }
                catch
                {
                    // Ignore error on mark as read
                }
            }
        }

        private void CheckUserSession()
        {
            if (Session["UserId"] != null)
            {
                if (pnlGuest != null) pnlGuest.Visible = false;
                if (pnlUserLogged != null) pnlUserLogged.Visible = true;
                if (navProfile != null) navProfile.Visible = true;

                if (litNavInitials != null)
                {
                    string name = Session["UserFullName"] != null ? Session["UserFullName"].ToString() : "User";
                    string[] parts = name.Split(' ');
                    if (parts.Length > 1 && parts[0].Length > 0 && parts[parts.Length - 1].Length > 0)
                    {
                        litNavInitials.Text = (parts[0][0].ToString() + parts[parts.Length - 1][0].ToString()).ToUpper();
                    }
                    else if (name.Length > 0)
                    {
                        litNavInitials.Text = name.Substring(0, Math.Min(2, name.Length)).ToUpper();
                    }
                }
            }
            else
            {
                if (pnlGuest != null) pnlGuest.Visible = true;
                if (pnlUserLogged != null) pnlUserLogged.Visible = false;
                if (navProfile != null) navProfile.Visible = false;
            }
        }

        private void HighlightActiveNav()
        {
            string path = Request.Url.AbsolutePath.ToLower();
            if (path.Contains("medicinedetails") || path.Contains("medicine"))
            {
                if (navMedicines != null) navMedicines.Attributes["class"] = "pl-nav-item active";
            }
            else if (path.Contains("doctor"))
            {
                if (navDoctors != null) navDoctors.Attributes["class"] = "pl-nav-item active";
            }
            else if (path.Contains("scientist"))
            {
                if (navScientists != null) navScientists.Attributes["class"] = "pl-nav-item active";
            }
            else if (path.Contains("laboratory"))
            {
                if (navLaboratories != null) navLaboratories.Attributes["class"] = "pl-nav-item active";
            }
            else if (path.Contains("profile"))
            {
                if (navProfile != null) navProfile.Attributes["class"] = "pl-nav-item active";
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Home.aspx");
        }
    }
}