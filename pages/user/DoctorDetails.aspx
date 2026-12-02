<%@ Page Title="Doctor Profile - PharmaLink" Language="C#" MasterPageFile="~/layout/User.Master" AutoEventWireup="true" CodeBehind="DoctorDetails.aspx.cs" Inherits="Clinical_trials.pages.user.DoctorDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .details-top-card {
            background: #FFFFFF;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            padding: 32px;
            display: flex;
            align-items: center;
            gap: 28px;
            margin-bottom: 32px;
        }
        .doc-avatar-large {
            width: 96px;
            height: 96px;
            border-radius: 10px;
            background: #E5E7EB;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            font-weight: 800;
            color: #374151;
            flex-shrink: 0;
            overflow: hidden;
        }
        .doc-avatar-large img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .doc-header-info {
            flex: 1;
        }
        .doc-name-large {
            font-size: 32px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 6px;
            letter-spacing: -0.5px;
        }
        .doc-role-subtitle {
            font-size: 15px;
            color: #4B5563;
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 14px;
        }
        .badge-tag {
            display: inline-block;
            font-size: 12px;
            font-weight: 600;
            padding: 4px 12px;
            border-radius: 6px;
            margin-right: 8px;
        }
        .badge-green {
            background: #ECFDF5;
            color: #065F46;
        }
        .badge-blue {
            background: #EFF6FF;
            color: #1E40AF;
        }
        /* Grid Layout */
        .doc-details-grid {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 28px;
        }
        .doc-section-card {
            background: #FFFFFF;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            padding: 28px;
            margin-bottom: 28px;
        }
        .section-title-wrap {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 18px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 18px;
        }
        .section-desc-text {
            font-size: 14px;
            line-height: 1.7;
            color: #4B5563;
            margin-bottom: 24px;
        }
        .qual-row {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }
        .qual-item {
            display: flex;
            gap: 12px;
            align-items: flex-start;
        }
        .qual-item svg {
            width: 20px;
            height: 20px;
            color: #111827;
            flex-shrink: 0;
            margin-top: 2px;
        }
        .qual-heading {
            font-size: 14px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 2px;
        }
        .qual-sub {
            font-size: 12px;
            color: #6B7280;
        }
        /* Medical Contributions */
        .contrib-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 16px 0;
            border-bottom: 1px solid #F3F4F6;
        }
        .contrib-item:last-child {
            border-bottom: none;
            padding-bottom: 0;
        }
        .contrib-title {
            font-size: 15px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 4px;
        }
        .contrib-sub {
            font-size: 13px;
            color: #6B7280;
        }
        .status-pill-small {
            font-size: 11px;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 4px;
        }
        /* Current Affiliation */
        .affiliation-card-content {
            display: flex;
            gap: 20px;
            align-items: center;
        }
        .affil-img {
            width: 180px;
            height: 110px;
            border-radius: 8px;
            object-fit: cover;
            background: #E5E7EB;
        }
        .affil-name {
            font-size: 16px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 4px;
        }
        .affil-dept {
            font-size: 13px;
            color: #4B5563;
            margin-bottom: 10px;
        }
        .affil-addr {
            font-size: 12px;
            color: #6B7280;
            display: flex;
            align-items: center;
            gap: 6px;
        }
        /* Expertise Tags */
        .tag-cloud {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
        }
        .expertise-tag {
            background: #F3F4F6;
            color: #374151;
            font-size: 12px;
            font-weight: 600;
            padding: 6px 14px;
            border-radius: 6px;
            border: 1px solid #E5E7EB;
        }
        @media (max-width: 900px) {
            .doc-details-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Top Header Card -->
    <div class="details-top-card">
        <div class="doc-avatar-large">
            <asp:Literal ID="litAvatar" runat="server" Text="SJ"></asp:Literal>
        </div>
        <div class="doc-header-info">
            <h1 class="doc-name-large">
                <asp:Literal ID="litFullName" runat="server" Text="Dr. Sarah Jenkins, MD, PhD"></asp:Literal>
            </h1>
            <div class="doc-role-subtitle">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="2" y="7" width="20" height="14" rx="2" ry="2"></rect><path d="M16 21V5a2 2 0 0 0-2-2h-4a2 2 0 0 0-2 2v16"></path></svg>
                <asp:Literal ID="litTitle" runat="server" Text="Senior Oncologist & Principal Investigator"></asp:Literal>
            </div>
            <div>
                <span class="badge-tag badge-green">Active Researcher</span>
                <span class="badge-tag badge-blue">Phase III Specialist</span>
            </div>
        </div>
    </div>

    <!-- Main Grid -->
    <div class="doc-details-grid">
        <!-- Left Column -->
        <div>
            <!-- About & Qualifications -->
            <div class="doc-section-card">
                <div class="section-title-wrap">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"></path><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"></path></svg>
                    <span>About & Qualifications</span>
                </div>
                <p class="section-desc-text">
                    <asp:Literal ID="litBio" runat="server" Text="Dr. Sarah Jenkins is a globally recognized authority in thoracic oncology with over 15 years of clinical trial experience. Her research focuses on targeted therapies and immunotherapeutic approaches for non-small cell lung cancer (NSCLC). She has been instrumental in bridging the gap between bench-side molecular discovery and bedside clinical application."></asp:Literal>
                </p>

                <div class="qual-row">
                    <div class="qual-item">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 10v6M2 10l10-5 10 5-10 5z"></path><path d="M6 12v5c3 3 9 3 12 0v-5"></path></svg>
                        <div>
                            <div class="qual-heading">MD, Harvard Medical School</div>
                            <div class="qual-sub">Class of 2005</div>
                        </div>
                    </div>
                    <div class="qual-item">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M10 2v7.31a2 2 0 0 1-.37 1.17l-6.17 9.83A2 2 0 0 0 5.14 23h13.72a2 2 0 0 0 1.68-2.69l-6.17-9.83A2 2 0 0 1 14 9.31V2"/><path d="M8.5 2h7"/></svg>
                        <div>
                            <div class="qual-heading">PhD, Molecular Biology</div>
                            <div class="qual-sub">MIT, 2008</div>
                        </div>
                    </div>
                    <div class="qual-item">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect><line x1="12" y1="8" x2="12" y2="16"></line><line x1="8" y1="12" x2="16" y2="12"></line></svg>
                        <div>
                            <div class="qual-heading">Oncology Fellowship</div>
                            <div class="qual-sub">Mayo Clinic, 2011</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Medical Contributions -->
            <div class="doc-section-card">
                <div class="section-title-wrap">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="2" y="7" width="20" height="14" rx="2" ry="2"></rect><path d="M16 21V5a2 2 0 0 0-2-2h-4a2 2 0 0 0-2 2v16"></path></svg>
                    <span>Medical Contributions</span>
                </div>

                <div class="contrib-item">
                    <div>
                        <div class="contrib-title">Lisinopril Efficacy Trials (Phase III)</div>
                        <div class="contrib-sub">Lead Investigator &bull; 2018-2021</div>
                    </div>
                    <span class="status-pill-small badge-green">Completed</span>
                </div>

                <div class="contrib-item">
                    <div>
                        <div class="contrib-title">Novel Oncology Compound TX-409</div>
                        <div class="contrib-sub">Co-Author, Initial Safety Profiling &bull; 2022-Present</div>
                    </div>
                    <span class="status-pill-small badge-blue">Active Trial</span>
                </div>

                <div class="contrib-item">
                    <div>
                        <div class="contrib-title">Immunotherapy Resistance Markers</div>
                        <div class="contrib-sub">Published Research, NEJM &bull; 2023</div>
                    </div>
                    <span class="status-pill-small" style="background:#F3F4F6; color:#111827;">Published</span>
                </div>
            </div>

            <!-- Current Affiliation -->
            <div class="doc-section-card">
                <div class="section-title-wrap">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="4" y="2" width="16" height="20" rx="2" ry="2"></rect></svg>
                    <span>Current Affiliation</span>
                </div>
                <div class="affiliation-card-content">
                    <div>
                        <h3 class="affil-name">Mayo Clinic Research Wing</h3>
                        <p class="affil-dept">Department of Thoracic Oncology</p>
                        <div class="affil-addr">
                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path><circle cx="12" cy="10" r="3"></circle></svg>
                            <span>200 First St. SW, Rochester, MN 55905</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Right Column -->
        <div>
            <div class="doc-section-card">
                <div class="section-title-wrap">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"></circle><path d="m9 12 2 2 4-4"></path></svg>
                    <span>Expertise</span>
                </div>
                <div class="tag-cloud">
                    <span class="expertise-tag">Immunotherapy</span>
                    <span class="expertise-tag">Thoracic Oncology</span>
                    <span class="expertise-tag">Gene Editing</span>
                    <span class="expertise-tag">Biomarker Discovery</span>
                    <span class="expertise-tag">Phase II/III Trials</span>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
