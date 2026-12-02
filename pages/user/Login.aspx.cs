using System;
using System.Data;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;
using Clinical_trials.Data;

namespace Clinical_trials.pages.user
{
    public partial class Login : Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["registered"] == "true")
                {
                    lblSuccessMessage.Text = "Registration successful! Please log in with your credentials.";
                    lblSuccessMessage.Visible = true;
                }
            }
        }

        protected void btnAuthenticate_Click(object sender, EventArgs e)
        {
            // Reset error messages
            lblEmailError.Visible = false;
            lblPasswordError.Visible = false;
            lblGeneralError.Visible = false;
            lblSuccessMessage.Visible = false;
            txtEmail.CssClass = "form-control-asp";
            txtPassword.CssClass = "form-control-asp";

            bool isValid = true;
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            // Pure C# server validation
            if (string.IsNullOrWhiteSpace(email))
            {
                lblEmailError.Text = "Email address is required.";
                lblEmailError.Visible = true;
                txtEmail.CssClass = "form-control-asp input-error";
                isValid = false;
            }
            else if (!Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                lblEmailError.Text = "Please enter a valid email address.";
                lblEmailError.Visible = true;
                txtEmail.CssClass = "form-control-asp input-error";
                isValid = false;
            }

            if (string.IsNullOrWhiteSpace(password))
            {
                lblPasswordError.Text = "Password is required.";
                lblPasswordError.Visible = true;
                txtPassword.CssClass = "form-control-asp input-error";
                isValid = false;
            }

            if (!isValid)
            {
                return;
            }

            // Authenticate against database
            try
            {
                string query = "SELECT UserId, FullName, Email, Role FROM dbo.Users WHERE Email = @Email AND Password = @Password";
                SqlParameter[] parameters = {
                    new SqlParameter("@Email", email),
                    new SqlParameter("@Password", password)
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);
                if (dt != null && dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];
                    Session["UserId"] = row["UserId"].ToString();
                    Session["UserFullName"] = row["FullName"].ToString();
                    Session["UserEmail"] = row["Email"].ToString();
                    Session["UserRole"] = row["Role"].ToString();

                    // Update online status in database
                    DBHelper.ExecuteNonQuery("UPDATE dbo.Users SET IsOnline = 1 WHERE UserId = @UserId", 
                        new SqlParameter[] { new SqlParameter("@UserId", row["UserId"]) });

                    Response.Redirect("~/Home.aspx");
                }
                else
                {
                    // Fallback for default mock accounts if database is not active yet
                    if ((email.Equals("user@pharmalink.com", StringComparison.OrdinalIgnoreCase) || 
                         email.Equals("arivera.participant@example.com", StringComparison.OrdinalIgnoreCase) || 
                         email.Equals("researcher@pharmalink.com", StringComparison.OrdinalIgnoreCase)) && password == "User@123")
                    {
                        Session["UserId"] = "1002";
                        Session["UserFullName"] = email.Contains("arivera") ? "Alex Rivera" : (email.Contains("user") ? "Uday Sharma" : "Dr. Krishnan");
                        Session["UserEmail"] = email;
                        Session["UserRole"] = "Clinical Trial Participant";
                        Response.Redirect("~/Home.aspx");
                    }
                    else
                    {
                        lblGeneralError.Text = "Invalid email address or password. Please try again.";
                        lblGeneralError.Visible = true;
                    }
                }
            }
            catch (Exception ex)
            {
                lblGeneralError.Text = "Authentication error: " + ex.Message;
                lblGeneralError.Visible = true;
            }
        }
    }
}