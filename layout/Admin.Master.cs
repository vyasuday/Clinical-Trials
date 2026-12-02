using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Clinical_trials.layout
{
    public partial class AdminMaster : MasterPage
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["AdminId"] == null)
                {
                    Response.Redirect("~/pages/admin/AdminLogin.aspx");
                    return;
                }
                HighlightActiveAdminNav();
            }
        }

        private void HighlightActiveAdminNav()
        {
            string path = Request.Url.AbsolutePath.ToLower();
            if (path.Contains("dashboard"))
            {
                if (lnkDashboard != null) lnkDashboard.CssClass = "pl-admin-link active";
            }
            else if (path.Contains("usermanagement"))
            {
                if (lnkUserManagement != null) lnkUserManagement.CssClass = "pl-admin-link active";
            }
            else if (path.Contains("medicinemanagement"))
            {
                if (lnkMedicineManagement != null) lnkMedicineManagement.CssClass = "pl-admin-link active";
            }
            else if (path.Contains("doctormanagement"))
            {
                if (lnkDoctorManagement != null) lnkDoctorManagement.CssClass = "pl-admin-link active";
            }
            else if (path.Contains("scientistmanagement"))
            {
                if (lnkScientistManagement != null) lnkScientistManagement.CssClass = "pl-admin-link active";
            }
            else if (path.Contains("laboratorymanagement"))
            {
                if (lnkLaboratoryManagement != null) lnkLaboratoryManagement.CssClass = "pl-admin-link active";
            }
            else if (path.Contains("profile"))
            {
                if (lnkAdminProfile != null) lnkAdminProfile.CssClass = "pl-admin-link active";
            }
        }

        protected void btnAdminLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/pages/admin/AdminLogin.aspx");
        }
    }
}