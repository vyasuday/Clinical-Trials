using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using Clinical_trials.Data;

namespace Clinical_trials.Controls
{
    public partial class RequestSampleModal : UserControl
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Session["UserFullName"] != null)
            {
                txtRequesterName.Text = Session["UserFullName"].ToString();
            }
        }

        public void ShowModal(string medicineName, string category, string description, string advisedBy)
        {
            litMedicineName.Text = medicineName;
            lblCategoryTag.Text = !string.IsNullOrWhiteSpace(category) ? category.ToUpper() : "PHARMACEUTICAL COMPOUND";
            litMedicineDesc.Text = description;
            litAdvisedBy.Text = advisedBy;
            pnlModalOverlay.Visible = true;
            lblSuccessMessage.Visible = false;
            lblErrorMessage.Visible = false;
            lblRequesterNameError.Visible = false;
            lblReasonError.Visible = false;
            btnSubmitRequest.Enabled = true;
            txtReason.Text = "";

            if (Session["UserFullName"] != null)
            {
                txtRequesterName.Text = Session["UserFullName"].ToString();
            }
            else if (Session["UserEmail"] != null)
            {
                txtRequesterName.Text = Session["UserEmail"].ToString();
            }
            else
            {
                txtRequesterName.Text = "Uday Sharma";
            }
        }

        protected void btnCloseModal_Click(object sender, EventArgs e)
        {
            pnlModalOverlay.Visible = false;
        }

        protected void btnSubmitRequest_Click(object sender, EventArgs e)
        {
            // Strict login check
            if (Session["UserId"] == null && Session["UserEmail"] == null)
            {
                lblErrorMessage.Text = "To request this medicine sample, please log in to your account first.";
                lblErrorMessage.Visible = true;
                return;
            }

            // Pure C# server-side validation
            bool isValid = true;
            lblRequesterNameError.Visible = false;
            lblReasonError.Visible = false;
            lblErrorMessage.Visible = false;

            if (string.IsNullOrWhiteSpace(txtRequesterName.Text))
            {
                lblRequesterNameError.Text = "Please enter your participant name or ID.";
                lblRequesterNameError.Visible = true;
                isValid = false;
            }

            if (string.IsNullOrWhiteSpace(txtReason.Text))
            {
                lblReasonError.Text = "Please enter clinical delivery notes or medical reason.";
                lblReasonError.Visible = true;
                isValid = false;
            }

            if (!isValid)
            {
                return;
            }

            try
            {
                string insertQuery = @"INSERT INTO dbo.SampleRequests (Username, MedicineName, Category, AdvisedBy, GlobalStock, Availability, Status)
                                       VALUES (@Username, @MedicineName, @Category, @AdvisedBy, 1000, 'Available', 'Pending')";

                SqlParameter[] parameters = {
                    new SqlParameter("@Username", txtRequesterName.Text.Trim()),
                    new SqlParameter("@MedicineName", litMedicineName.Text.Trim()),
                    new SqlParameter("@Category", lblCategoryTag.Text.Trim()),
                    new SqlParameter("@AdvisedBy", litAdvisedBy.Text.Trim())
                };

                DBHelper.ExecuteNonQuery(insertQuery, parameters);

                lblSuccessMessage.Text = "Sample request submitted successfully! An administrator will review your request.";
                lblSuccessMessage.Visible = true;
                btnSubmitRequest.Enabled = false;
            }
            catch (Exception ex)
            {
                lblErrorMessage.Text = "Unable to submit sample request: " + ex.Message;
                lblErrorMessage.Visible = true;
            }
        }
    }
}