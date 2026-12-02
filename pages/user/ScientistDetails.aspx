<%@ Page Title="Scientist Profile - PharmaLink" Language="C#" MasterPageFile="~/layout/User.Master" AutoEventWireup="true" CodeBehind="ScientistDetails.aspx.cs" Inherits="Clinical_trials.pages.user.ScientistDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .sci-details-grid {
            display: grid;
            grid-template-columns: 360px 1fr;
            gap: 32px;
        }
        .sci-profile-card {
            background: #FFFFFF;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            padding: 36px 28px;
            text-align: center;
            margin-bottom: 24px;
        }
        .sci-photo-circle {
            width: 108px;
            height: 108px;
            border-radius: 12px;
            background: #E5E7EB;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px auto;
            font-size: 36px;
            font-weight: 800;
            color: #374151;
            overflow: hidden;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
        }
        .sci-photo-circle img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            object-position: center 20%;
        }
        .sci-name-heading {
            font-size: 26px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 6px;
        }
        .sci-title-sub {
            font-size: 14px;
            color: #6B7280;
            font-weight: 500;
        }
        /* Stats 2x2 Grid */
        .stats-2x2-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            margin-bottom: 24px;
        }
        .stat-box {
            background: #FFFFFF;
            border: 1px solid #E5E7EB;
            border-radius: 8px;
            padding: 16px;
        }
        .stat-box-label {
            font-size: 11px;
            font-weight: 700;
            color: #6B7280;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 4px;
        }
        .stat-box-num {
            font-size: 24px;
            font-weight: 800;
            color: #111827;
        }
        /* Expertise Box */
        .expertise-box {
            background: #FFFFFF;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            padding: 24px;
        }
        .exp-box-title {
            font-size: 12px;
            font-weight: 700;
            color: #6B7280;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 16px;
            border-bottom: 1px solid #F3F4F6;
            padding-bottom: 8px;
        }
        .exp-tags-wrap {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
        }
        .exp-tag-pill {
            background: #EFF6FF;
            color: #1E40AF;
            font-size: 12px;
            font-weight: 600;
            padding: 6px 12px;
            border-radius: 6px;
        }
        .exp-tag-alt {
            background: #F3F4F6;
            color: #374151;
            font-size: 12px;
            font-weight: 600;
            padding: 6px 12px;
            border-radius: 6px;
        }
        /* Right Details */
        .sci-content-card {
            background: #FFFFFF;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            padding: 32px;
            margin-bottom: 28px;
        }
        .sci-card-title {
            font-size: 22px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 18px;
        }
        .sci-bio-p {
            font-size: 14px;
            line-height: 1.7;
            color: #4B5563;
            margin-bottom: 24px;
        }
        .sci-qual-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        .sci-qual-item {
            display: flex;
            gap: 12px;
            align-items: center;
        }
        .sci-qual-item svg {
            width: 22px;
            height: 22px;
            color: #111827;
            flex-shrink: 0;
        }
        .sci-qual-title {
            font-size: 14px;
            font-weight: 700;
            color: #111827;
        }
        .sci-qual-sub {
            font-size: 12px;
            color: #6B7280;
        }
        /* Research Contributions Items */
        .rc-item {
            background: #FFFFFF;
            border: 1px solid #E5E7EB;
            border-radius: 8px;
            padding: 16px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 12px;
        }
        .rc-left {
            display: flex;
            align-items: center;
            gap: 16px;
        }
        .rc-icon-box {
            width: 40px;
            height: 40px;
            border-radius: 6px;
            background: #EFF6FF;
            color: #2563EB;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .rc-icon-green {
            background: #ECFDF5;
            color: #059669;
        }
        .rc-icon-grey {
            background: #F3F4F6;
            color: #4B5563;
        }
        .rc-title {
            font-size: 15px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 2px;
        }
        .rc-sub {
            font-size: 13px;
            color: #6B7280;
        }
        .view-all-pub-link {
            display: block;
            text-align: center;
            color: #111827;
            font-size: 14px;
            font-weight: 700;
            text-decoration: none;
            margin-top: 20px;
        }
        .view-all-pub-link:hover {
            text-decoration: underline;
        }
        /* Affiliation Banner */
        .lab-affil-card {
            background: #FFFFFF;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            overflow: hidden;
            display: flex;
            align-items: center;
        }
        .lab-affil-img {
            width: 220px;
            height: 140px;
            object-fit: cover;
            background: #E5E7EB;
        }
        .lab-affil-info {
            padding: 24px 28px;
            flex: 1;
        }
        .lab-affil-label {
            font-size: 12px;
            font-weight: 600;
            color: #6B7280;
            margin-bottom: 4px;
        }
        .lab-affil-name {
            font-size: 20px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 6px;
        }
        .lab-affil-loc {
            font-size: 13px;
            color: #4B5563;
            display: flex;
            align-items: center;
            gap: 6px;
        }
        @media (max-width: 900px) {
            .sci-details-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="sci-details-grid">
        <!-- Left Column -->
        <div>
            <div class="sci-profile-card">
                <div class="sci-photo-circle">
                    <asp:Literal ID="litAvatar" runat="server" Text="RF"></asp:Literal>
                </div>
                <h1 class="sci-name-heading">
                    <asp:Literal ID="litFullName" runat="server" Text="Dr. Rosalind Franklin"></asp:Literal>
                </h1>
                <div class="sci-title-sub">
                    <asp:Literal ID="litTitle" runat="server" Text="Principal Biochemist"></asp:Literal>
                </div>
            </div>

            <!-- Stats 2x2 -->
            <div class="stats-2x2-grid">
                <div class="stat-box">
                    <div class="stat-box-label">Experience</div>
                    <div class="stat-box-num"><asp:Literal ID="litExp" runat="server" Text="20+ Yrs"></asp:Literal></div>
                </div>
                <div class="stat-box">
                    <div class="stat-box-label">Publications</div>
                    <div class="stat-box-num"><asp:Literal ID="litPubs" runat="server" Text="112"></asp:Literal></div>
                </div>
                <div class="stat-box">
                    <div class="stat-box-label">Active Projects</div>
                    <div class="stat-box-num"><asp:Literal ID="litProjects" runat="server" Text="8"></asp:Literal></div>
                </div>
                <div class="stat-box">
                    <div class="stat-box-label">Citations</div>
                    <div class="stat-box-num"><asp:Literal ID="litCitations" runat="server" Text="5,890"></asp:Literal></div>
                </div>
            </div>

            <!-- Expertise -->
            <div class="expertise-box">
                <div class="exp-box-title">Expertise</div>
                <div class="exp-tags-wrap">
                    <span class="exp-tag-pill">Biochemistry</span>
                    <span class="exp-tag-alt">X-ray Diffraction</span>
                    <span class="exp-tag-alt">Molecular Biology</span>
                    <span class="exp-tag-alt">DNA Structure</span>
                    <span class="exp-tag-alt">Viral Synthesis</span>
                </div>
            </div>
        </div>

        <!-- Right Column -->
        <div>
            <!-- About & Qualifications -->
            <div class="sci-content-card">
                <h2 class="sci-card-title">About & Qualifications</h2>
                <p class="sci-bio-p">
                    <asp:Literal ID="litBio" runat="server" Text="Dr. Rosalind Franklin is a pioneering principal biochemist specializing in understanding the molecular structures of DNA, RNA, viruses, coal, and graphite. Her extensive research utilizes advanced X-ray diffraction techniques to uncover the foundational building blocks of life, significantly advancing the field of structural biology and biophysics."></asp:Literal>
                </p>

                <div class="sci-qual-row">
                    <div class="sci-qual-item">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 10v6M2 10l10-5 10 5-10 5z"></path><path d="M6 12v5c3 3 9 3 12 0v-5"></path></svg>
                        <div>
                            <div class="sci-qual-title">Ph.D. in Physical Chemistry</div>
                            <div class="sci-qual-sub">University of Cambridge</div>
                        </div>
                    </div>
                    <div class="sci-qual-item">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"></path></svg>
                        <div>
                            <div class="sci-qual-title">Postdoctoral Fellowship</div>
                            <div class="sci-qual-sub">King's College London</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Research Contributions -->
            <div class="sci-content-card">
                <h2 class="sci-card-title">Research Contributions</h2>

                <div class="rc-item">
                    <div class="rc-left">
                        <div class="rc-icon-box">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M10 2v7.31a2 2 0 0 1-.37 1.17l-6.17 9.83A2 2 0 0 0 5.14 23h13.72a2 2 0 0 0 1.68-2.69l-6.17-9.83A2 2 0 0 1 14 9.31V2"/><path d="M8.5 2h7"/></svg>
                        </div>
                        <div>
                            <div class="rc-title">DNA Molecular Structure Analysis</div>
                            <div class="rc-sub">Biophysics Journal &bull; 240 Citations</div>
                        </div>
                    </div>
                    <span class="status-pill-small" style="background:#F3F4F6; color:#111827;">Published</span>
                </div>

                <div class="rc-item">
                    <div class="rc-left">
                        <div class="rc-icon-box rc-icon-green">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"></circle><path d="m9 12 2 2 4-4"></path></svg>
                        </div>
                        <div>
                            <div class="rc-title">Viral RNA Mapping</div>
                            <div class="rc-sub">Phase II Observation</div>
                        </div>
                    </div>
                    <span class="status-pill-small" style="background:#ECFDF5; color:#065F46;">Active Project</span>
                </div>

                <div class="rc-item">
                    <div class="rc-left">
                        <div class="rc-icon-box rc-icon-grey">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect></svg>
                        </div>
                        <div>
                            <div class="rc-title">Coal &amp; Graphite Porosity Study</div>
                            <div class="rc-sub">Materials Science Review</div>
                        </div>
                    </div>
                    <span class="status-pill-small" style="background:#F3F4F6; color:#6B7280;">Archived</span>
                </div>

                <a href="#" class="view-all-pub-link">View All Publications</a>
            </div>

            <!-- Current Affiliation -->
            <div class="lab-affil-card">
                <div class="lab-affil-info">
                    <div class="lab-affil-label">Current Affiliation</div>
                    <h3 class="lab-affil-name">
                        <asp:Literal ID="litAffilLab" runat="server" Text="CERN Life Sciences Lab"></asp:Literal>
                    </h3>
                    <div class="lab-affil-loc">
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path><circle cx="12" cy="10" r="3"></circle></svg>
                        <asp:Literal ID="litAffilLoc" runat="server" Text="Geneva, Switzerland"></asp:Literal>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
