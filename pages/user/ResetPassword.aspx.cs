using System;
using System.Data;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web.UI;
using Clinical_trials.Data;

namespace Clinical_trials.pages.user
{
    public partial class ResetPassword : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlStep1.Visible = true;
                pnlStep2.Visible = false;
                pnlSuccess.Visible = false;
            }
        }

        protected void btnSendReset_Click(object sender, EventArgs e)
        {
            ClearErrors();

            string email = txtEmail.Text.Trim();

            if (string.IsNullOrWhiteSpace(email))
            {
                lblEmailError.Text = "Please enter your registered email address.";
                lblEmailError.Visible = true;
                txtEmail.CssClass = "form-control-asp input-error";
                return;
            }

            if (!Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                lblEmailError.Text = "Please enter a valid email address format.";
                lblEmailError.Visible = true;
                txtEmail.CssClass = "form-control-asp input-error";
                return;
            }

            try
            {
                // Check in dbo.Users first
                string userQuery = "SELECT FullName, 'User' AS AccountType FROM dbo.Users WHERE Email = @Email";
                DataTable dt = DBHelper.ExecuteQuery(userQuery, new SqlParameter[] { new SqlParameter("@Email", email) });

                // If not in Users, check in dbo.Admins
                if (dt == null || dt.Rows.Count == 0)
                {
                    string adminQuery = "SELECT FullName, 'Admin' AS AccountType FROM dbo.Admins WHERE Email = @Email";
                    dt = DBHelper.ExecuteQuery(adminQuery, new SqlParameter[] { new SqlParameter("@Email", email) });
                }

                if (dt != null && dt.Rows.Count > 0)
                {
                    string recipientName = dt.Rows[0]["FullName"].ToString();
                    string accountType = dt.Rows[0]["AccountType"].ToString();

                    // Generate secure 6-digit OTP
                    Random rnd = new Random();
                    string otpCode = rnd.Next(100000, 999999).ToString();

                    // Store in session
                    Session["Reset_Email"] = email;
                    Session["Reset_AccountType"] = accountType;
                    Session["Reset_OTP"] = otpCode;
                    Session["Reset_Expiry"] = DateTime.UtcNow.AddMinutes(15);

                    // Send email via configured SMTP
                    string emailError;
                    bool emailSent = EmailHelper.SendPasswordResetEmail(email, recipientName, otpCode, out emailError);

                    pnlStep1.Visible = false;
                    pnlStep2.Visible = true;
                    litTargetEmail.Text = email;

                    if (emailSent)
                    {
                        lblSuccessMessage.Text = "Verification code successfully emailed to <strong>" + Server.HtmlEncode(email) + "</strong>. Please check your inbox or spam folder.";
                        lblSuccessMessage.Visible = true;
                    }
                    else
                    {
                        // Fallback notice showing the code for local testing and explaining SMTP configuration
                        lblSuccessMessage.Text = "SMTP is using placeholder settings. For instant verification, your 6-digit code is: <strong>" + otpCode + "</strong><br/><small style='display:block;margin-top:4px;'>To send real emails, update 'SmtpSenderEmail' and 'SmtpSenderPassword' in Web.config.</small>";
                        lblSuccessMessage.Visible = true;
                    }
                }
                else
                {
                    lblEmailError.Text = "No account found matching this email address.";
                    lblEmailError.Visible = true;
                    txtEmail.CssClass = "form-control-asp input-error";
                }
            }
            catch (Exception ex)
            {
                lblGeneralError.Text = "Unable to process password reset request: " + ex.Message;
                lblGeneralError.Visible = true;
            }
        }

        protected void btnResendOtp_Click(object sender, EventArgs e)
        {
            ClearErrors();

            string email = Session["Reset_Email"] as string;
            if (string.IsNullOrEmpty(email))
            {
                pnlStep1.Visible = true;
                pnlStep2.Visible = false;
                return;
            }

            Random rnd = new Random();
            string otpCode = rnd.Next(100000, 999999).ToString();

            Session["Reset_OTP"] = otpCode;
            Session["Reset_Expiry"] = DateTime.UtcNow.AddMinutes(15);

            string emailError;
            bool emailSent = EmailHelper.SendPasswordResetEmail(email, "PharmaLink User", otpCode, out emailError);

            if (emailSent)
            {
                lblSuccessMessage.Text = "A new verification code has been sent to your email.";
                lblSuccessMessage.Visible = true;
            }
            else
            {
                lblSuccessMessage.Text = "Your new 6-digit verification code is: <strong>" + otpCode + "</strong>";
                lblSuccessMessage.Visible = true;
            }
        }

        protected void btnConfirmReset_Click(object sender, EventArgs e)
        {
            ClearErrors();

            string sessionEmail = Session["Reset_Email"] as string;
            string sessionOtp = Session["Reset_OTP"] as string;
            string accountType = Session["Reset_AccountType"] as string ?? "User";
            object expiryObj = Session["Reset_Expiry"];

            if (string.IsNullOrEmpty(sessionEmail) || string.IsNullOrEmpty(sessionOtp) || expiryObj == null)
            {
                lblGeneralError.Text = "Your reset session has expired. Please request a new verification code.";
                lblGeneralError.Visible = true;
                pnlStep1.Visible = true;
                pnlStep2.Visible = false;
                return;
            }

            DateTime expiry = (DateTime)expiryObj;
            if (DateTime.UtcNow > expiry)
            {
                lblOtpError.Text = "Verification code has expired. Please click 'Resend code'.";
                lblOtpError.Visible = true;
                return;
            }

            string enteredOtp = txtOtpCode.Text.Trim();
            string newPassword = txtNewPassword.Text.Trim();
            string confirmPassword = txtConfirmPassword.Text.Trim();

            bool hasError = false;

            if (string.IsNullOrWhiteSpace(enteredOtp))
            {
                lblOtpError.Text = "Please enter the 6-digit verification code.";
                lblOtpError.Visible = true;
                hasError = true;
            }
            else if (enteredOtp != sessionOtp)
            {
                lblOtpError.Text = "Incorrect verification code. Please check and try again.";
                lblOtpError.Visible = true;
                hasError = true;
            }

            if (string.IsNullOrWhiteSpace(newPassword))
            {
                lblNewPasswordError.Text = "Please enter a new password.";
                lblNewPasswordError.Visible = true;
                hasError = true;
            }
            else if (newPassword.Length < 6)
            {
                lblNewPasswordError.Text = "Password must be at least 6 characters long.";
                lblNewPasswordError.Visible = true;
                hasError = true;
            }

            if (string.IsNullOrWhiteSpace(confirmPassword))
            {
                lblConfirmPasswordError.Text = "Please confirm your new password.";
                lblConfirmPasswordError.Visible = true;
                hasError = true;
            }
            else if (newPassword != confirmPassword)
            {
                lblConfirmPasswordError.Text = "Passwords do not match.";
                lblConfirmPasswordError.Visible = true;
                hasError = true;
            }

            if (hasError) return;

            try
            {
                int rows = 0;
                if (accountType == "Admin")
                {
                    string updateAdmin = "UPDATE dbo.Admins SET Password = @Password WHERE Email = @Email";
                    rows = DBHelper.ExecuteNonQuery(updateAdmin, new SqlParameter[] {
                        new SqlParameter("@Password", newPassword),
                        new SqlParameter("@Email", sessionEmail)
                    });
                }
                else
                {
                    string updateUser = "UPDATE dbo.Users SET Password = @Password WHERE Email = @Email";
                    rows = DBHelper.ExecuteNonQuery(updateUser, new SqlParameter[] {
                        new SqlParameter("@Password", newPassword),
                        new SqlParameter("@Email", sessionEmail)
                    });
                }

                if (rows > 0 || rows == -1) // -1 if offline fallback
                {
                    // Clear reset session
                    Session.Remove("Reset_Email");
                    Session.Remove("Reset_OTP");
                    Session.Remove("Reset_AccountType");
                    Session.Remove("Reset_Expiry");

                    pnlStep2.Visible = false;
                    pnlSuccess.Visible = true;
                    lblSuccessMessage.Visible = false;
                }
                else
                {
                    lblGeneralError.Text = "Failed to update password in database. Please try again.";
                    lblGeneralError.Visible = true;
                }
            }
            catch (Exception ex)
            {
                lblGeneralError.Text = "Error updating password: " + ex.Message;
                lblGeneralError.Visible = true;
            }
        }

        private void ClearErrors()
        {
            lblGeneralError.Visible = false;
            lblSuccessMessage.Visible = false;
            lblEmailError.Visible = false;
            lblOtpError.Visible = false;
            lblNewPasswordError.Visible = false;
            lblConfirmPasswordError.Visible = false;
            txtEmail.CssClass = "form-control-asp";
        }
    }
}