using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using Clinical_trials.Data;
using Clinical_trials.Controls;

namespace Clinical_trials
{
    public partial class Home : Page
    {
        protected global::Clinical_trials.Controls.RequestSampleModal sampleModal;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadTherapies();
            }
        }

        private void LoadTherapies(string search = null, string tag = null)
        {
            string query = "SELECT MedicineId, CompoundId, Name, Category, PhaseStatus, OverviewText FROM dbo.Medicines WHERE 1=1";
            var parameters = new System.Collections.Generic.List<SqlParameter>();

            if (!string.IsNullOrWhiteSpace(search))
            {
                query += " AND (Name LIKE @Search OR OverviewText LIKE @Search OR Category LIKE @Search OR CompoundId LIKE @Search)";
                parameters.Add(new SqlParameter("@Search", "%" + search.Trim() + "%"));
            }

            if (!string.IsNullOrWhiteSpace(tag))
            {
                query += " AND (Category LIKE @Tag OR OverviewText LIKE @Tag)";
                parameters.Add(new SqlParameter("@Tag", "%" + tag.Trim() + "%"));
            }

            query += " ORDER BY MedicineId ASC";

            DataTable dt = DBHelper.ExecuteQuery(query, parameters.ToArray());

            if (rptTherapies != null)
            {
                rptTherapies.DataSource = dt;
                rptTherapies.DataBind();
            }
        }

        protected string GetPhasePillClass(string phase)
        {
            if (phase.Contains("Approved") || phase.Contains("Phase III") || phase.Contains("Phase II"))
                return "phase-green";
            if (phase.Contains("Phase I"))
                return "phase-blue";
            if (phase.Contains("Suspended"))
                return "phase-red";
            return "phase-dark";
        }

        protected string RenderTherapyAction(string name, string category, string phase, string compoundId)
        {
            string detailsUrl = ResolveUrl("~/pages/user/MedicineDetails.aspx?id=" + compoundId);
            if (name == "Atenolol-Beta")
            {
                return $"<a href='javascript:__doPostBack(\"RequestSample\", \"{name}\")' class='btn-request-sample-card'>Request Sample</a> <a href='{detailsUrl}' class='therapy-action-link' style='margin-left:12px;'>View Data &rarr;</a>";
            }
            if (phase == "Suspended")
            {
                return $"<a href='{detailsUrl}' class='therapy-action-link'>Review Log &rarr;</a>";
            }
            return $"<a href='{detailsUrl}' class='therapy-action-link'>View Data &rarr;</a>";
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            if (lblSearchError != null) lblSearchError.Visible = false;
            string search = txtMainSearch != null ? txtMainSearch.Text.Trim() : "";
            LoadTherapies(search);
        }

        protected void btnTag_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            string tag = btn.CommandArgument;
            if (txtMainSearch != null) txtMainSearch.Text = tag;
            LoadTherapies(tag: tag);
        }

        protected void rptTherapies_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "RequestSample" && sampleModal != null)
            {
                sampleModal.ShowModal("Atenolol-Beta", "Monoclonal Antibody", 
                    "A beta-blocker primarily used to treat high blood pressure and heart-associated chest pain. Demonstrated high efficacy in recent cardiovascular outcome trials, significantly reducing risks in high-risk demographic clusters.", 
                    "Dr. Marcus Thorne");
            }
        }

        protected override void RaisePostBackEvent(IPostBackEventHandler sourceControl, string eventArgument)
        {
            base.RaisePostBackEvent(sourceControl, eventArgument);
            if (Request["__EVENTTARGET"] == "RequestSample" && sampleModal != null)
            {
                sampleModal.ShowModal("Atenolol-Beta", "Monoclonal Antibody",
                    "A beta-blocker primarily used to treat high blood pressure and heart-associated chest pain. Demonstrated high efficacy in recent cardiovascular outcome trials, significantly reducing risks in high-risk demographic clusters.",
                    "Dr. Marcus Thorne");
            }
        }
    }
}