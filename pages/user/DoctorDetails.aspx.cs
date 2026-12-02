using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using Clinical_trials.Data;

namespace Clinical_trials.pages.user
{
    public partial class DoctorDetails : Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDoctorDetails();
            }
        }

        private void LoadDoctorDetails()
        {
            string id = Request.QueryString["id"];
            if (string.IsNullOrEmpty(id)) id = "1";

            string query = "SELECT * FROM dbo.Doctors WHERE DoctorId = @Id OR DoctorCode = @Id";
            DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter[] { new SqlParameter("@Id", id) });

            if (dt != null && dt.Rows.Count > 0)
            {
                DataRow r = dt.Rows[0];
                if (litFullName != null) litFullName.Text = r["FullName"].ToString() + ", " + r["Degrees"].ToString();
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
                        litAvatar.Text = string.Format("<img src=\"{0}\" alt=\"{1}\" />", ResolveUrl(imgUrl), System.Web.HttpUtility.HtmlAttributeEncode(r["FullName"].ToString()));
                    }
                    else
                    {
                        litAvatar.Text = r["AvatarInitials"].ToString();
                    }
                }
                if (r["Bio"] != DBNull.Value && !string.IsNullOrEmpty(r["Bio"].ToString()) && litBio != null)
                {
                    litBio.Text = r["Bio"].ToString();
                }
            }
        }
    }
}