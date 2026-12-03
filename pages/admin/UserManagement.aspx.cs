using System;
using System.Data;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;
using Clinical_trials.Data;

namespace Clinical_trials.pages.admin
{
    public partial class UserManagement : Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUsers();
            }
        }

        private void LoadUsers(string search = null)
        {
            // Total registered users
            object totalObj = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.Users");
            int totalCount = totalObj != null && totalObj != DBNull.Value ? Convert.ToInt32(totalObj) : 0;
            if (litTotalUsersCount != null)
            {
                litTotalUsersCount.Text = totalCount.ToString("N0");
            }

            string query = "SELECT UserId, UserCode, FullName, Email, Role, DepartmentFocus, Status, IsOnline, AvatarInitials FROM dbo.Users WHERE 1=1";
            var parameters = new System.Collections.Generic.List<SqlParameter>();

            if (!string.IsNullOrEmpty(search))
            {
                query += " AND (FullName LIKE @Search OR Email LIKE @Search OR UserCode LIKE @Search OR DepartmentFocus LIKE @Search)";
                parameters.Add(new SqlParameter("@Search", "%" + search.Trim() + "%"));
            }

            query += " ORDER BY UserId DESC";

            DataTable dt = DBHelper.ExecuteQuery(query, parameters.ToArray());

            if (rptUsers != null)
            {
                rptUsers.DataSource = dt;
                rptUsers.DataBind();
            }

            if (litUserPaginationText != null)
            {
                int count = dt != null ? dt.Rows.Count : 0;
                litUserPaginationText.Text = $"Showing {count} of {totalCount} registered users";
            }
        }

        protected void txtUserSearch_TextChanged(object sender, EventArgs e)
        {
            LoadUsers(txtUserSearch != null ? txtUserSearch.Text.Trim() : "");
        }
    }
}