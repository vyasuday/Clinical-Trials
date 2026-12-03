using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Clinical_trials.Data;

namespace Clinical_trials.pages.admin
{
    public partial class Dashboard : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardMetrics();
                LoadRecentUsers();
                LoadRecentAlerts();
            }
        }

        public string GetAlertIconHtml(string alertType)
        {
            if (string.Equals(alertType, "Warning", StringComparison.OrdinalIgnoreCase) ||
                string.Equals(alertType, "Error", StringComparison.OrdinalIgnoreCase))
            {
                return "<svg class=\"alert-feed-icon red\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><path d=\"m21.73 18-8-14a2 2 0 0 0-3.48 0l-8 14A2 2 0 0 0 4 21h16a2 2 0 0 0 1.73-3Z\"></path><line x1=\"12\" y1=\"9\" x2=\"12\" y2=\"13\"></line><line x1=\"12\" y1=\"17\" x2=\"12.01\" y2=\"17\"></line></svg>";
            }
            if (string.Equals(alertType, "Success", StringComparison.OrdinalIgnoreCase))
            {
                return "<svg class=\"alert-feed-icon green\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><polyline points=\"20 6 9 17 4 12\"></polyline></svg>";
            }
            return "<svg class=\"alert-feed-icon blue\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><circle cx=\"12\" cy=\"12\" r=\"10\"></circle><line x1=\"12\" y1=\"16\" x2=\"12\" y2=\"12\"></line><line x1=\"12\" y1=\"8\" x2=\"12.01\" y2=\"8\"></line></svg>";
        }

        private void LoadDashboardMetrics()
        {
            // 1. Total Registered Users
            object userCountObj = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.Users");
            int totalUsers = userCountObj != null && userCountObj != DBNull.Value ? Convert.ToInt32(userCountObj) : 0;
            if (litTotalUsers != null)
            {
                litTotalUsers.Text = totalUsers.ToString("N0");
            }

            // 2. Total Clinical Formularies / Medicines
            object medCountObj = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.Medicines");
            int totalMeds = medCountObj != null && medCountObj != DBNull.Value ? Convert.ToInt32(medCountObj) : 0;
            if (litTotalMedicines != null)
            {
                litTotalMedicines.Text = totalMeds.ToString("N0");
            }

            // 3. Total Doctors & Scientists
            object docCountObj = DBHelper.ExecuteScalar("SELECT (SELECT COUNT(*) FROM dbo.Doctors) + (SELECT COUNT(*) FROM dbo.Scientists)");
            int totalResearchers = docCountObj != null && docCountObj != DBNull.Value ? Convert.ToInt32(docCountObj) : 0;
            if (litTotalDoctors != null)
            {
                litTotalDoctors.Text = totalResearchers.ToString("N0");
            }
        }

        private void LoadRecentUsers()
        {
            // Fetch strictly only 5 latest registered users from the database
            string query = "SELECT TOP 5 UserCode, FullName, Role, ResidentialAddress, Status FROM dbo.Users ORDER BY UserId DESC";
            DataTable dt = DBHelper.ExecuteQuery(query);

            if (rptRecentUsers != null)
            {
                rptRecentUsers.DataSource = dt;
                rptRecentUsers.DataBind();
            }
        }

        private void LoadRecentAlerts()
        {
            // Fetch dynamic system alerts directly from dbo.SystemAlerts
            string query = "SELECT TOP 5 AlertId, AlertType, Title, Description, TimeAgo FROM dbo.SystemAlerts ORDER BY AlertId DESC";
            DataTable dt = DBHelper.ExecuteQuery(query);

            if (rptRecentAlerts != null)
            {
                rptRecentAlerts.DataSource = dt;
                rptRecentAlerts.DataBind();
            }
        }
    }
}