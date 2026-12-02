using System;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Clinical_trials.Data;

namespace Clinical_trials.pages.user
{
    public partial class ScientistDetails : Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadScientistDetails();
            }
        }

        private void LoadScientistDetails()
        {
            string id = Request.QueryString["id"];
            if (string.IsNullOrEmpty(id)) id = "2";

            string query = "SELECT * FROM dbo.Scientists WHERE ScientistId = @Id";
            DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter[] { new SqlParameter("@Id", id) });

            if (dt != null && dt.Rows.Count > 0)
            {
                DataRow r = dt.Rows[0];
                if (litFullName != null) litFullName.Text = r["FullName"].ToString();
                if (litTitle != null) litTitle.Text = r["Title"].ToString();
                if (litAvatar != null)
                {
                    string imgUrl = "";
                    if (dt.Columns.Contains("ImageUrl") && r["ImageUrl"] != DBNull.Value && !string.IsNullOrWhiteSpace(r["ImageUrl"].ToString()))
                    {
                        imgUrl = r["ImageUrl"].ToString();
                    }
                    else if (dt.Columns.Contains("ImgPath") && r["ImgPath"] != DBNull.Value && !string.IsNullOrWhiteSpace(r["ImgPath"].ToString()))
                    {
                        imgUrl = r["ImgPath"].ToString();
                    }

                    if (!string.IsNullOrEmpty(imgUrl))
                    {
                        litAvatar.Text = string.Format("<img src=\"{0}\" alt=\"{1}\" />", ResolveUrl(imgUrl), HttpUtility.HtmlAttributeEncode(r["FullName"].ToString()));
                    }
                    else
                    {
                        litAvatar.Text = r["AvatarInitials"].ToString();
                    }
                }
                if (litExp != null) litExp.Text = r["ExperienceYears"].ToString();
                if (litPubs != null) litPubs.Text = r["PublicationsCount"].ToString();
                if (litProjects != null) litProjects.Text = r["ActiveProjectsCount"].ToString();
                if (litCitations != null) litCitations.Text = Convert.ToInt32(r["CitationsCount"]).ToString("N0");

                if (r["Bio"] != DBNull.Value && !string.IsNullOrEmpty(r["Bio"].ToString()) && litBio != null)
                {
                    litBio.Text = r["Bio"].ToString();
                }
                if (r["AffiliationLabName"] != DBNull.Value && !string.IsNullOrEmpty(r["AffiliationLabName"].ToString()) && litAffilLab != null)
                {
                    litAffilLab.Text = r["AffiliationLabName"].ToString();
                    if (litAffilLoc != null) litAffilLoc.Text = r["AffiliationLocation"].ToString();
                }
            }
        }
    }
}