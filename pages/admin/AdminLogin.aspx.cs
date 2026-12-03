using System;
using System.Data;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;
using Clinical_trials.Data;

namespace Clinical_trials.pages.admin
{
    public partial class AdminLogin : Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnAdminAuthenticate_Click(object sender, EventArgs e)
        {
            if (lblEmailError != null) lblEmailError.Visible = false;
            if (lblPasswordError != null) lblPasswordError.Visible = false;
            if (lblGeneralError != null) lblGeneralError.Visible = false;
            if (txtEmail != null) txtEmail.CssClass = "form-control-asp";
            if (txtPassword != null) txtPassword.CssClass = "form-control-asp";

            bool isValid = true;
            string email = txtEmail != null ? txtEmail.Text.Trim() : "";
            string password = txtPassword != null ? txtPassword.Text : "";

            // Pure C# server validations
            if (string.IsNullOrWhiteSpace(email))
            {
                if (lblEmailError != null)
                {
                    lblEmailError.Text = "Admin email address is required.";
                    lblEmailError.Visible = true;
                }
                if (txtEmail != null) txtEmail.CssClass = "form-control-asp input-error";
                isValid = false;
            }
            else if (!Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                if (lblEmailError != null)
                {
                    lblEmailError.Text = "Please enter a valid email address.";
                    lblEmailError.Visible = true;
                }
                if (txtEmail != null) txtEmail.CssClass = "form-control-asp input-error";
                isValid = false;
            }

            if (string.IsNullOrWhiteSpace(password))
            {
                if (lblPasswordError != null)
                {
                    lblPasswordError.Text = "Admin password is required.";
                    lblPasswordError.Visible = true;
                }
                if (txtPassword != null) txtPassword.CssClass = "form-control-asp input-error";
                isValid = false;
            }

            if (!isValid)
            {
                return;
            }

            try
            {
                string query = "SELECT AdminId, FullName, Email, Role, AccessLevel FROM dbo.Admins WHERE Email = @Email AND Password = @Password";
                SqlParameter[] parameters = {
                    new SqlParameter("@Email", email),
                    new SqlParameter("@Password", password)
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);
                if (dt != null && dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];
                    Session["AdminId"] = row["AdminId"].ToString();
                    Session["AdminName"] = row["FullName"].ToString();
                    Session["AdminEmail"] = row["Email"].ToString();
                    Session["AdminRole"] = row["Role"].ToString();
                    Session["AccessLevel"] = row["AccessLevel"].ToString();

                    Response.Redirect("~/pages/admin/Dashboard.aspx");
                }
                else
                {
                    // Fallback default admin credentials
                    if (email.Equals("admin@pharmalink.com", StringComparison.OrdinalIgnoreCase) && password == "Admin@123")
                    {
                        Session["AdminId"] = "1";
                        Session["AdminName"] = "Dr. Jordan Vance";
                        Session["AdminEmail"] = email;
                        Session["AdminRole"] = "Chief of Clinical Operations";
                        Session["AccessLevel"] = "Global Administrator";
                        Response.Redirect("~/pages/admin/Dashboard.aspx");
                    }
                    else
                    {
                        if (lblGeneralError != null)
                        {
                            lblGeneralError.Text = "Invalid administrator credentials. Access restricted.";
                            lblGeneralError.Visible = true;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                if (lblGeneralError != null)
                {
                    lblGeneralError.Text = "Authentication error: " + ex.Message;
                    lblGeneralError.Visible = true;
                }
            }
        }
    }
}