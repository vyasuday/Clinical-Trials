using System;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Clinical_trials.Data;

namespace Clinical_trials.pages.user
{
    public partial class Doctors : Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadMetrics();
                LoadDoctors();
            }
        }

        private void LoadMetrics()
        {
            // 1. Total Certified Doctors
            object docCountObj = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.Doctors");
            int totalDocs = docCountObj != null && docCountObj != DBNull.Value ? Convert.ToInt32(docCountObj) : 0;
            if (litCertifiedDoctorsCount != null)
            {
                litCertifiedDoctorsCount.Text = totalDocs.ToString("N0");
            }

            // 2. Research Facilities (distinct hospitals / laboratories in database)
            object labCountObj = DBHelper.ExecuteScalar("SELECT (SELECT COUNT(DISTINCT HospitalAffiliation) FROM dbo.Doctors WHERE HospitalAffiliation IS NOT NULL AND HospitalAffiliation <> '') + (SELECT COUNT(*) FROM dbo.Laboratories)");
            int totalFacilities = labCountObj != null && labCountObj != DBNull.Value ? Convert.ToInt32(labCountObj) : 0;
            if (totalFacilities == 0)
            {
                object fallbackLab = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.Laboratories");
                totalFacilities = fallbackLab != null && fallbackLab != DBNull.Value ? Convert.ToInt32(fallbackLab) : 0;
            }
            if (litResearchFacilitiesCount != null)
            {
                litResearchFacilitiesCount.Text = totalFacilities.ToString("N0");
            }

            // 3. Medical Specialties
            object specCountObj = DBHelper.ExecuteScalar("SELECT COUNT(DISTINCT Specialization) FROM dbo.Doctors WHERE Specialization IS NOT NULL AND Specialization <> ''");
            int totalSpecs = specCountObj != null && specCountObj != DBNull.Value ? Convert.ToInt32(specCountObj) : 0;
            if (litMedicalSpecialtiesCount != null)
            {
                litMedicalSpecialtiesCount.Text = totalSpecs.ToString("N0");
            }
        }

        private void LoadDoctors()
        {
            string search = txtDoctorSearch != null ? txtDoctorSearch.Text.Trim() : "";
            string specialty = ddlSpecialty != null ? ddlSpecialty.SelectedValue : "";
            string location = ddlLocation != null ? ddlLocation.SelectedValue : "";
            string availability = ddlAvailability != null ? ddlAvailability.SelectedValue : "";

            string query = "SELECT DoctorId, DoctorCode, FullName, Specialization, HospitalAffiliation, Location, AvailabilityStatus, AvatarInitials, ImageUrl, ImgPath FROM dbo.Doctors WHERE 1=1";
            var parameters = new System.Collections.Generic.List<SqlParameter>();

            if (!string.IsNullOrEmpty(search))
            {
                query += " AND (FullName LIKE @Search OR Specialization LIKE @Search OR HospitalAffiliation LIKE @Search OR Location LIKE @Search)";
                parameters.Add(new SqlParameter("@Search", "%" + search + "%"));
            }

            if (!string.IsNullOrEmpty(specialty))
            {
                query += " AND (Specialization LIKE @Specialty OR Title LIKE @Specialty)";
                parameters.Add(new SqlParameter("@Specialty", "%" + specialty + "%"));
            }

            if (!string.IsNullOrEmpty(location))
            {
                query += " AND Location LIKE @Location";
                parameters.Add(new SqlParameter("@Location", "%" + location + "%"));
            }

            if (!string.IsNullOrEmpty(availability))
            {
                query += " AND AvailabilityStatus = @Availability";
                parameters.Add(new SqlParameter("@Availability", availability));
            }

            query += " ORDER BY DoctorId ASC";

            DataTable dt = DBHelper.ExecuteQuery(query, parameters.ToArray());
            if (dt == null)
            {
                dt = GetDefaultDoctorsTable();
            }

            if (rptDoctors != null)
            {
                rptDoctors.DataSource = dt;
                rptDoctors.DataBind();
            }
        }

        private DataTable GetDefaultDoctorsTable()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("DoctorId", typeof(int));
            dt.Columns.Add("DoctorCode", typeof(string));
            dt.Columns.Add("FullName", typeof(string));
            dt.Columns.Add("Specialization", typeof(string));
            dt.Columns.Add("HospitalAffiliation", typeof(string));
            dt.Columns.Add("Location", typeof(string));
            dt.Columns.Add("AvailabilityStatus", typeof(string));
            dt.Columns.Add("AvatarInitials", typeof(string));
            dt.Columns.Add("ImageUrl", typeof(string));
            dt.Columns.Add("ImgPath", typeof(string));

            dt.Rows.Add(1, "902A", "Dr. Sarah Jenkins", "SENIOR ONCOLOGIST", "Mayo Clinic", "Rochester, MN", "Accepting Participants", "SJ", "~/images/doctors/doctor-1.jpg", "~/images/doctors/doctor-1.jpg");
            dt.Rows.Add(2, "411B", "Dr. Marcus Thorne", "HEAD OF NEUROLOGY", "Johns Hopkins", "Baltimore, MD", "Capacity Full", "MT", "~/images/doctors/doctor-2.jpg", "~/images/doctors/doctor-2.jpg");
            dt.Rows.Add(3, "773C", "Dr. Elena Rostova", "PRINCIPAL INVESTIGATOR", "Dana-Farber", "Boston, MA", "Accepting Participants", "ER", "~/images/doctors/doctor-3.jpg", "~/images/doctors/doctor-3.jpg");
            dt.Rows.Add(4, "105D", "Dr. James Wilson", "CARDIOTHORACIC SURGEON", "Cleveland Clinic", "Cleveland, OH", "Accepting Participants", "JW", "~/images/doctors/doctor-4.jpg", "~/images/doctors/doctor-4.jpg");
            dt.Rows.Add(5, "882E", "Dr. Amir Hassan", "IMMUNOLOGY SPECIALIST", "UCSF Medical", "San Francisco, CA", "Reviewing Applications", "AH", "~/images/doctors/doctor-5.jpg", "~/images/doctors/doctor-5.jpg");
            dt.Rows.Add(6, "MD-4421", "Dr. Hiren Khant", "NEUROLOGY", "Johns Hopkins", "Baltimore, MD", "Accepting Participants", "HK", "~/images/doctors/doctor-6.jpg", "~/images/doctors/doctor-6.jpg");
            dt.Rows.Add(7, "MD-8832", "Dr. Manan Patel", "ONCOLOGY", "Memorial Sloan Kettering", "New York, NY", "Accepting Participants", "MP", "~/images/doctors/doctor-7.jpg", "~/images/doctors/doctor-7.jpg");
            dt.Rows.Add(8, "MD-1094", "Dr. Marcus Lin", "CARDIOLOGY", "Cedars-Sinai Medical", "Los Angeles, CA", "Accepting Participants", "ML", "~/images/doctors/doctor-8.jpg", "~/images/doctors/doctor-8.jpg");

            return dt;
        }

        protected string GetDoctorImageHtml(object imageUrl, object imgPath, object fullName, object initials)
        {
            string url = "";
            if (imageUrl != null && imageUrl != DBNull.Value && !string.IsNullOrWhiteSpace(imageUrl.ToString()))
            {
                url = imageUrl.ToString().Trim();
            }
            else if (imgPath != null && imgPath != DBNull.Value && !string.IsNullOrWhiteSpace(imgPath.ToString()))
            {
                url = imgPath.ToString().Trim();
            }

            string initStr = initials != null && initials != DBNull.Value ? HttpUtility.HtmlEncode(initials.ToString()) : "DR";
            string nameStr = fullName != null && fullName != DBNull.Value ? HttpUtility.HtmlAttributeEncode(fullName.ToString()) : "Doctor";

            if (!string.IsNullOrEmpty(url))
            {
                string resolved = ResolveUrl(url);
                return string.Format("<img src=\"{0}\" alt=\"{1}\" class=\"doctor-img\" onerror=\"this.style.display='none';if(this.nextElementSibling)this.nextElementSibling.style.display='flex';\" />" +
                                     "<div class=\"doctor-avatar-fallback\" style=\"display:none;\">{2}</div>",
                                     resolved, nameStr, initStr);
            }

            return string.Format("<div class=\"doctor-avatar-fallback\">{0}</div>", initStr);
        }

        protected string GetStatusClass(string status)
        {
            if (status.Contains("Accepting")) return "status-accepting";
            if (status.Contains("Capacity")) return "status-full";
            return "status-reviewing";
        }

        protected void btnFilterDoctors_Click(object sender, EventArgs e)
        {
            LoadDoctors();
        }
    }
}
