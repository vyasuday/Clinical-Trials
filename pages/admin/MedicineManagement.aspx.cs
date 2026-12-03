using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using Clinical_trials.Data;

namespace Clinical_trials.pages.admin
{
    public partial class MedicineManagement : Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadMedicines();
                LoadTrialRequests();
            }
        }

        private void LoadMedicines(string search = null)
        {
            // Total Formularies / Medicines
            object totalObj = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.Medicines");
            int totalMeds = totalObj != null && totalObj != DBNull.Value ? Convert.ToInt32(totalObj) : 0;
            if (litTotalMedicinesCount != null)
            {
                litTotalMedicinesCount.Text = totalMeds.ToString("N0");
            }

            // In-Stock / Available Medicines
            object inStockObj = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.Medicines WHERE Availability = 'Available'");
            int inStockMeds = inStockObj != null && inStockObj != DBNull.Value ? Convert.ToInt32(inStockObj) : 0;
            if (litInStockMedicinesCount != null)
            {
                litInStockMedicinesCount.Text = inStockMeds.ToString("N0");
            }

            string query = "SELECT MedicineId, CompoundId, Name, Category, GlobalStock, Availability FROM dbo.Medicines WHERE 1=1";
            var parameters = new System.Collections.Generic.List<SqlParameter>();

            if (!string.IsNullOrEmpty(search))
            {
                query += " AND (Name LIKE @Search OR Category LIKE @Search OR CompoundId LIKE @Search)";
                parameters.Add(new SqlParameter("@Search", "%" + search.Trim() + "%"));
            }

            query += " ORDER BY MedicineId ASC";

            DataTable dt = DBHelper.ExecuteQuery(query, parameters.ToArray());
            if (dt == null)
            {
                dt = new DataTable();
            }

            if (rptMedicines != null)
            {
                rptMedicines.DataSource = dt;
                rptMedicines.DataBind();
            }
        }

        private void LoadTrialRequests()
        {
            string query = "SELECT RequestId, Username, MedicineName, Category, AdvisedBy, GlobalStock, Availability, Status FROM dbo.SampleRequests ORDER BY RequestId DESC";
            DataTable dt = DBHelper.ExecuteQuery(query);
            if (dt == null)
            {
                dt = new DataTable();
            }

            if (rptTrialRequests != null)
            {
                rptTrialRequests.DataSource = dt;
                rptTrialRequests.DataBind();
            }
        }

        protected string GetAvailClass(string avail)
        {
            if (avail == "Available") return "avail-green";
            if (avail == "Limited") return "avail-yellow";
            return "avail-red";
        }

        protected void txtSearchMed_TextChanged(object sender, EventArgs e)
        {
            LoadMedicines(txtSearchMed != null ? txtSearchMed.Text.Trim() : "");
        }

        protected void btnToggleAddMed_Click(object sender, EventArgs e)
        {
            if (pnlAddMedicine != null) pnlAddMedicine.Visible = !pnlAddMedicine.Visible;
            if (lblCompoundIdError != null) lblCompoundIdError.Visible = false;
            if (lblMedNameError != null) lblMedNameError.Visible = false;
            if (lblStockError != null) lblStockError.Visible = false;
            if (lblAddMedGeneralError != null) lblAddMedGeneralError.Visible = false;
        }

        protected void btnSaveNewMed_Click(object sender, EventArgs e)
        {
            if (lblCompoundIdError != null) lblCompoundIdError.Visible = false;
            if (lblMedNameError != null) lblMedNameError.Visible = false;
            if (lblStockError != null) lblStockError.Visible = false;
            if (lblAddMedGeneralError != null) lblAddMedGeneralError.Visible = false;

            bool isValid = true;
            string compoundId = txtNewCompoundId != null ? txtNewCompoundId.Text.Trim() : "";
            string medName = txtNewMedName != null ? txtNewMedName.Text.Trim() : "";
            string category = ddlNewCategory != null ? ddlNewCategory.SelectedValue : "Small Molecule";
            string phaseStatus = ddlNewPhaseStatus != null ? ddlNewPhaseStatus.SelectedValue : "Approved";
            string ndcCode = txtNewNdcCode != null && !string.IsNullOrWhiteSpace(txtNewNdcCode.Text) ? txtNewNdcCode.Text.Trim() : "NDC: 12345-678-90";
            string subtitle = txtNewSubtitle != null ? txtNewSubtitle.Text.Trim() : "";
            string overview = txtNewOverviewText != null ? txtNewOverviewText.Text.Trim() : "";
            string dosage = txtNewDosageForm != null ? txtNewDosageForm.Text.Trim() : "";
            string admin = txtNewAdministration != null ? txtNewAdministration.Text.Trim() : "";
            string storage = txtNewStorage != null ? txtNewStorage.Text.Trim() : "";
            string stockStr = txtNewStock != null ? txtNewStock.Text.Trim() : "";
            string warnings = txtNewBoxedWarnings != null ? txtNewBoxedWarnings.Text.Trim() : "";
            string molWeight = txtNewMolecularWeight != null && !string.IsNullOrWhiteSpace(txtNewMolecularWeight.Text) ? txtNewMolecularWeight.Text.Trim() : "384.5 g/mol";
            string bioavail = txtNewBioavailability != null && !string.IsNullOrWhiteSpace(txtNewBioavailability.Text) ? txtNewBioavailability.Text.Trim() : "~60%";
            string halfLife = txtNewHalfLife != null && !string.IsNullOrWhiteSpace(txtNewHalfLife.Text) ? txtNewHalfLife.Text.Trim() : "8.5 hours";
            string metabolism = txtNewMetabolism != null && !string.IsNullOrWhiteSpace(txtNewMetabolism.Text) ? txtNewMetabolism.Text.Trim() : "Hepatic (CYP3A4)";
            string labName = txtNewOriginatingLabName != null ? txtNewOriginatingLabName.Text.Trim() : "";
            string labLoc = txtNewOriginatingLabLocation != null ? txtNewOriginatingLabLocation.Text.Trim() : "";
            string advisingDoc = txtNewAdvisingDoctor != null ? txtNewAdvisingDoctor.Text.Trim() : "";
            int stock = 0;

            // Pure C# Server Validations
            if (string.IsNullOrWhiteSpace(compoundId))
            {
                if (lblCompoundIdError != null)
                {
                    lblCompoundIdError.Text = "Compound ID is required.";
                    lblCompoundIdError.Visible = true;
                }
                isValid = false;
            }

            if (string.IsNullOrWhiteSpace(medName))
            {
                if (lblMedNameError != null)
                {
                    lblMedNameError.Text = "Medicine name is required.";
                    lblMedNameError.Visible = true;
                }
                isValid = false;
            }

            if (string.IsNullOrWhiteSpace(stockStr) || !int.TryParse(stockStr, out stock) || stock < 0)
            {
                if (lblStockError != null)
                {
                    lblStockError.Text = "Please enter a valid stock quantity (0 or greater).";
                    lblStockError.Visible = true;
                }
                isValid = false;
            }

            if (!isValid) return;

            try
            {
                string avail = stock > 1000 ? "Available" : (stock > 0 ? "Limited" : "Unavailable");
                string insertQuery = @"INSERT INTO dbo.Medicines 
                    (CompoundId, Name, Category, PhaseStatus, NdcCode, Subtitle, OverviewText, DosageForm, Administration, Storage, GlobalStock, Availability, BoxedWarnings, MolecularWeight, Bioavailability, HalfLife, Metabolism, OriginatingLabName, OriginatingLabLocation, AdvisingDoctor)
                    VALUES 
                    (@CompoundId, @Name, @Category, @PhaseStatus, @NdcCode, @Subtitle, @OverviewText, @DosageForm, @Administration, @Storage, @Stock, @Avail, @BoxedWarnings, @MolecularWeight, @Bioavailability, @HalfLife, @Metabolism, @OriginatingLabName, @OriginatingLabLocation, @AdvisingDoctor)";

                SqlParameter[] parameters = {
                    new SqlParameter("@CompoundId", compoundId),
                    new SqlParameter("@Name", medName),
                    new SqlParameter("@Category", category),
                    new SqlParameter("@PhaseStatus", phaseStatus),
                    new SqlParameter("@NdcCode", string.IsNullOrEmpty(ndcCode) ? (object)DBNull.Value : ndcCode),
                    new SqlParameter("@Subtitle", string.IsNullOrEmpty(subtitle) ? (object)DBNull.Value : subtitle),
                    new SqlParameter("@OverviewText", string.IsNullOrEmpty(overview) ? (object)DBNull.Value : overview),
                    new SqlParameter("@DosageForm", string.IsNullOrEmpty(dosage) ? (object)DBNull.Value : dosage),
                    new SqlParameter("@Administration", string.IsNullOrEmpty(admin) ? (object)DBNull.Value : admin),
                    new SqlParameter("@Storage", string.IsNullOrEmpty(storage) ? (object)DBNull.Value : storage),
                    new SqlParameter("@Stock", stock),
                    new SqlParameter("@Avail", avail),
                    new SqlParameter("@BoxedWarnings", string.IsNullOrEmpty(warnings) ? (object)DBNull.Value : warnings),
                    new SqlParameter("@MolecularWeight", string.IsNullOrEmpty(molWeight) ? (object)DBNull.Value : molWeight),
                    new SqlParameter("@Bioavailability", string.IsNullOrEmpty(bioavail) ? (object)DBNull.Value : bioavail),
                    new SqlParameter("@HalfLife", string.IsNullOrEmpty(halfLife) ? (object)DBNull.Value : halfLife),
                    new SqlParameter("@Metabolism", string.IsNullOrEmpty(metabolism) ? (object)DBNull.Value : metabolism),
                    new SqlParameter("@OriginatingLabName", string.IsNullOrEmpty(labName) ? (object)DBNull.Value : labName),
                    new SqlParameter("@OriginatingLabLocation", string.IsNullOrEmpty(labLoc) ? (object)DBNull.Value : labLoc),
                    new SqlParameter("@AdvisingDoctor", string.IsNullOrEmpty(advisingDoc) ? (object)DBNull.Value : advisingDoc)
                };

                DBHelper.ExecuteNonQuery(insertQuery, parameters);

                // Reset form fields
                if (txtNewCompoundId != null) txtNewCompoundId.Text = "";
                if (txtNewMedName != null) txtNewMedName.Text = "";
                if (txtNewNdcCode != null) txtNewNdcCode.Text = "";
                if (txtNewSubtitle != null) txtNewSubtitle.Text = "";
                if (txtNewOverviewText != null) txtNewOverviewText.Text = "";
                if (txtNewDosageForm != null) txtNewDosageForm.Text = "";
                if (txtNewAdministration != null) txtNewAdministration.Text = "";
                if (txtNewStorage != null) txtNewStorage.Text = "";
                if (txtNewStock != null) txtNewStock.Text = "";
                if (txtNewBoxedWarnings != null) txtNewBoxedWarnings.Text = "";
                if (txtNewMolecularWeight != null) txtNewMolecularWeight.Text = "";
                if (txtNewBioavailability != null) txtNewBioavailability.Text = "";
                if (txtNewHalfLife != null) txtNewHalfLife.Text = "";
                if (txtNewMetabolism != null) txtNewMetabolism.Text = "";
                if (txtNewOriginatingLabName != null) txtNewOriginatingLabName.Text = "";
                if (txtNewOriginatingLabLocation != null) txtNewOriginatingLabLocation.Text = "";
                if (txtNewAdvisingDoctor != null) txtNewAdvisingDoctor.Text = "";

                if (pnlAddMedicine != null) pnlAddMedicine.Visible = false;
                LoadMedicines();
            }
            catch (Exception ex)
            {
                if (lblAddMedGeneralError != null)
                {
                    lblAddMedGeneralError.Text = "Error saving compound: " + ex.Message;
                    lblAddMedGeneralError.Visible = true;
                }
            }
        }

        protected void rptMedicines_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteMed")
            {
                string id = e.CommandArgument.ToString();
                string deleteSql = @"
                    DELETE FROM dbo.MedicineSideEffects WHERE MedicineId = @Id;
                    DELETE FROM dbo.MedicinePharmacies WHERE MedicineId = @Id;
                    DELETE FROM dbo.Medicines WHERE MedicineId = @Id;";

                DBHelper.ExecuteNonQuery(deleteSql, new SqlParameter[] { new SqlParameter("@Id", id) });
                LoadMedicines(txtSearchMed != null ? txtSearchMed.Text.Trim() : "");
            }
        }

        protected void rptTrialRequests_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int reqId = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "Approve")
            {
                // Ensure IsNotified column exists
                try
                {
                    string checkColSql = @"IF NOT EXISTS (
                        SELECT 1 FROM sys.columns 
                        WHERE object_id = OBJECT_ID('dbo.SampleRequests') 
                          AND name = 'IsNotified'
                    )
                    BEGIN
                        ALTER TABLE dbo.SampleRequests ADD IsNotified BIT NOT NULL DEFAULT 0;
                    END";
                    DBHelper.ExecuteNonQuery(checkColSql);
                }
                catch { }

                // Retrieve the requested medicine name and username for session/notification synchronization
                try
                {
                    DataTable dtReq = DBHelper.ExecuteQuery("SELECT MedicineName, Username FROM dbo.SampleRequests WHERE RequestId = @Id",
                        new SqlParameter[] { new SqlParameter("@Id", reqId) });
                    if (dtReq != null && dtReq.Rows.Count > 0)
                    {
                        string medName = dtReq.Rows[0]["MedicineName"].ToString();
                        // Also store in session fallback for instant notification in active browser sessions
                        Session["OneTimeApprovedMedicineName"] = medName;
                    }
                }
                catch { }

                // Update status to Approved and reset IsNotified to 0 so the user is guaranteed to see the notification
                DBHelper.ExecuteNonQuery("UPDATE dbo.SampleRequests SET Status = 'Approved', IsNotified = 0 WHERE RequestId = @Id",
                    new SqlParameter[] { new SqlParameter("@Id", reqId) });
            }
            else if (e.CommandName == "Reject")
            {
                DBHelper.ExecuteNonQuery("UPDATE dbo.SampleRequests SET Status = 'Rejected' WHERE RequestId = @Id",
                    new SqlParameter[] { new SqlParameter("@Id", reqId) });
            }
            LoadTrialRequests();
        }
    }
}