using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using Clinical_trials.Data;

namespace Clinical_trials.pages.user
{
    public partial class LaboratoryDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadLabDetails();
                LoadTeamExperts();
                LoadBreakthroughs();
                LoadSpecializations();
            }
        }

        private void LoadLabDetails()
        {
            string labIdParam = Request.QueryString["id"];
            string query;
            SqlParameter[] parameters = null;

            if (!string.IsNullOrEmpty(labIdParam) && int.TryParse(labIdParam, out int labId))
            {
                query = "SELECT TOP 1 * FROM dbo.Laboratories WHERE LabId = @LabId";
                parameters = new SqlParameter[] { new SqlParameter("@LabId", labId) };
            }
            else
            {
                query = "SELECT TOP 1 * FROM dbo.Laboratories ORDER BY LabId ASC";
            }

            DataTable dt = DBHelper.ExecuteQuery(query, parameters);

            if (dt != null && dt.Rows.Count > 0)
            {
                DataRow r = dt.Rows[0];
                string name = r["Name"] != null ? r["Name"].ToString() : "Helix Research Lab";
                if (name == "Apex Molecular Research Lab" || name == "BioVance Institute for Molecular Therapeutics")
                {
                    name = "Helix Research Lab";
                    DBHelper.ExecuteNonQuery("UPDATE dbo.Laboratories SET Name = 'Helix Research Lab' WHERE Name IN ('Apex Molecular Research Lab', 'BioVance Institute for Molecular Therapeutics')");
                }

                string safety = r["SafetyLevel"] != null ? r["SafetyLevel"].ToString() : "Level 4 Bio-Safety Facility";
                string location = r["Location"] != null ? r["Location"].ToString() : "Cambridge, MA";
                string desc = r["Description"] != null ? r["Description"].ToString() : "";
                string affilStr = r["Affiliations"] != null ? r["Affiliations"].ToString() : "";

                if (litLabName != null) litLabName.Text = name;
                if (litSafetyLevel != null) litSafetyLevel.Text = safety;
                if (litLabLoc != null) litLabLoc.Text = location;
                if (litLabDesc != null) litLabDesc.Text = desc;

                // Bind facility image or thumbnail short-code
                string labImg = "";
                if (dt.Columns.Contains("ImageUrl") && r["ImageUrl"] != DBNull.Value && !string.IsNullOrWhiteSpace(r["ImageUrl"].ToString()))
                {
                    labImg = r["ImageUrl"].ToString();
                }
                else if (dt.Columns.Contains("ImgPath") && r["ImgPath"] != DBNull.Value && !string.IsNullOrWhiteSpace(r["ImgPath"].ToString()))
                {
                    labImg = r["ImgPath"].ToString();
                }

                if (litLabThumb != null)
                {
                    if (!string.IsNullOrEmpty(labImg))
                    {
                        litLabThumb.Text = string.Format("<img src=\"{0}\" alt=\"{1}\" />", ResolveUrl(labImg), HttpUtility.HtmlAttributeEncode(name));
                    }
                    else
                    {
                        litLabThumb.Text = GetLabInitials(name);
                    }
                }

                // Bind Affiliations
                List<string> affiliationsList = new List<string>();
                if (!string.IsNullOrWhiteSpace(affilStr))
                {
                    string[] items = affilStr.Split(new char[] { ';', ',' }, StringSplitOptions.RemoveEmptyEntries);
                    foreach (var item in items)
                    {
                        string trimmed = item.Trim();
                        if (!string.IsNullOrEmpty(trimmed)) affiliationsList.Add(trimmed);
                    }
                }

                if (affiliationsList.Count == 0)
                {
                    // Fallback to distinct institutions in DB
                    DataTable affilDt = DBHelper.ExecuteQuery("SELECT DISTINCT TOP 3 Institution FROM dbo.Scientists WHERE Institution IS NOT NULL AND Institution <> ''");
                    if (affilDt != null && affilDt.Rows.Count > 0)
                    {
                        foreach (DataRow ar in affilDt.Rows)
                        {
                            affiliationsList.Add(ar["Institution"].ToString());
                        }
                    }
                    else
                    {
                        affiliationsList.Add("Global Health Institute");
                        affiliationsList.Add("National Biotech Consortium");
                    }
                }

                if (rptAffiliations != null)
                {
                    rptAffiliations.DataSource = affiliationsList;
                    rptAffiliations.DataBind();
                }
            }
            else
            {
                // Fallback default
                if (litLabName != null) litLabName.Text = "Helix Research Lab";
                if (litSafetyLevel != null) litSafetyLevel.Text = "Level 4 Bio-Safety Facility";
                if (litLabLoc != null) litLabLoc.Text = "Cambridge, MA";
                if (litLabThumb != null)
                {
                    litLabThumb.Text = string.Format("<img src=\"{0}\" alt=\"Helix Research Lab\" />", ResolveUrl("~/images/laboratories/lab-1.jpg"));
                }
                if (litLabDesc != null)
                {
                    litLabDesc.Text = "Helix Research Lab is a premier Level 4 bio-safety facility dedicated to the advanced discovery, cellular mapping, and synthesis of novel therapeutic compounds. Equipped with next-generation cryogenic storage, automated high-throughput screening pipelines, and an integrated bioinformatics cluster, the facility accelerates the drug discovery lifecycle from target identification to Phase I readiness. Our infrastructure supports rigorous structural biology studies and complex virology research in a sterile, highly controlled clinical environment.";
                }

                if (rptAffiliations != null)
                {
                    rptAffiliations.DataSource = new List<string> { "Global Health Institute", "National Biotech Consortium" };
                    rptAffiliations.DataBind();
                }
            }
        }

        private void LoadTeamExperts()
        {
            // Dynamically load researchers from dbo.Scientists
            string query = "SELECT TOP 4 FullName, Title, AvatarInitials, ImageUrl, ImgPath FROM dbo.Scientists ORDER BY ScientistId ASC";
            DataTable dt = DBHelper.ExecuteQuery(query);

            if (dt == null || dt.Rows.Count == 0)
            {
                dt = new DataTable();
                dt.Columns.Add("FullName", typeof(string));
                dt.Columns.Add("Title", typeof(string));
                dt.Columns.Add("AvatarInitials", typeof(string));
                dt.Columns.Add("ImageUrl", typeof(string));
                dt.Columns.Add("ImgPath", typeof(string));

                dt.Rows.Add("Dr. Rosalind Franklin", "Principal Biochemist", "RF", "~/images/scientists/scientist-1.jpg", "~/images/scientists/scientist-1.jpg");
                dt.Rows.Add("Dr. James Watson", "Lead Geneticist", "JW", "~/images/scientists/scientist-2.jpg", "~/images/scientists/scientist-2.jpg");
                dt.Rows.Add("Dr. Akira Tanaka", "Senior Pharmacologist", "AT", "~/images/scientists/scientist-3.jpg", "~/images/scientists/scientist-3.jpg");
                dt.Rows.Add("Dr. Sarah Chen", "Director of Bioinformatics", "SC", "~/images/scientists/scientist-4.jpg", "~/images/scientists/scientist-4.jpg");
            }

            if (rptTeamExperts != null)
            {
                rptTeamExperts.DataSource = dt;
                rptTeamExperts.DataBind();
            }
        }

        protected string GetExpertImageHtml(object imageUrl, object fullName, object initials)
        {
            string url = imageUrl != null && imageUrl != DBNull.Value ? imageUrl.ToString().Trim() : "";
            string initStr = initials != null && initials != DBNull.Value ? HttpUtility.HtmlEncode(initials.ToString()) : "EX";
            string nameStr = fullName != null && fullName != DBNull.Value ? HttpUtility.HtmlAttributeEncode(fullName.ToString()) : "Expert";

            if (!string.IsNullOrEmpty(url))
            {
                return string.Format("<img src=\"{0}\" alt=\"{1}\" onerror=\"this.style.display='none';if(this.nextElementSibling)this.nextElementSibling.style.display='flex';\" />" +
                                     "<span class=\"team-avatar-fallback\" style=\"display:none;\">{2}</span>",
                                     ResolveUrl(url), nameStr, initStr);
            }
            return string.Format("<span class=\"team-avatar-fallback\">{0}</span>", initStr);
        }

        private void LoadBreakthroughs()
        {
            // Dynamically load medicines & compounds from dbo.Medicines
            string query = "SELECT TOP 4 Name, Category, PhaseStatus FROM dbo.Medicines ORDER BY MedicineId ASC";
            DataTable dt = DBHelper.ExecuteQuery(query);

            if (dt == null || dt.Rows.Count == 0)
            {
                dt = new DataTable();
                dt.Columns.Add("Name", typeof(string));
                dt.Columns.Add("Category", typeof(string));
                dt.Columns.Add("PhaseStatus", typeof(string));

                dt.Rows.Add("ViraShield-X", "Antiviral", "FDA Approved");
                dt.Rows.Add("APX-409", "Oncology", "Phase III");
                dt.Rows.Add("NeuroSynthe-Beta", "Neurology", "In Production");
            }

            if (rptBreakthroughs != null)
            {
                rptBreakthroughs.DataSource = dt;
                rptBreakthroughs.DataBind();
            }
        }

        private void LoadSpecializations()
        {
            List<string> specs = new List<string>();

            // Query distinct research tags or medicine categories from database
            DataTable dt = DBHelper.ExecuteQuery("SELECT DISTINCT TOP 6 ResearchFocus FROM dbo.Scientists WHERE ResearchFocus IS NOT NULL AND ResearchFocus <> ''");
            if (dt != null && dt.Rows.Count > 0)
            {
                foreach (DataRow r in dt.Rows)
                {
                    string focus = r["ResearchFocus"].ToString();
                    string[] tokens = focus.Split(new char[] { ',', '-', ';' }, StringSplitOptions.RemoveEmptyEntries);
                    foreach (var tok in tokens)
                    {
                        string clean = tok.Trim();
                        if (!string.IsNullOrEmpty(clean) && !specs.Contains(clean) && specs.Count < 5)
                        {
                            specs.Add(clean);
                        }
                    }
                }
            }

            if (specs.Count == 0)
            {
                specs.AddRange(new string[] { "Virology", "Genomics", "Vaccine Development", "Structural Biology" });
            }

            if (rptSpecializations != null)
            {
                rptSpecializations.DataSource = specs;
                rptSpecializations.DataBind();
            }
        }

        private string GetLabInitials(string labName)
        {
            if (string.IsNullOrWhiteSpace(labName)) return "LAB";
            string[] words = labName.Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            if (words.Length > 0 && words[0].Length >= 4 && !words[0].ToLower().StartsWith("dr"))
            {
                return words[0].ToUpper();
            }

            string initials = "";
            foreach (var w in words)
            {
                if (w.Length > 0 && char.IsLetterOrDigit(w[0]))
                {
                    initials += char.ToUpper(w[0]);
                    if (initials.Length >= 4) break;
                }
            }
            return string.IsNullOrEmpty(initials) ? "LAB" : initials;
        }

        protected string GetPhaseBadgeClass(string phase)
        {
            if (string.IsNullOrWhiteSpace(phase)) return "bt-badge-grey";
            if (phase.IndexOf("Approved", StringComparison.OrdinalIgnoreCase) >= 0) return "bt-badge-blue";
            if (phase.IndexOf("Phase III", StringComparison.OrdinalIgnoreCase) >= 0) return "bt-badge-purple";
            if (phase.IndexOf("Phase II", StringComparison.OrdinalIgnoreCase) >= 0) return "bt-badge-yellow";
            return "bt-badge-grey";
        }
    }
}