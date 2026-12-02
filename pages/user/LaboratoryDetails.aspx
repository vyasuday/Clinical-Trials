<%@ Page Title="Laboratory Facility - PharmaLink" Language="C#" MasterPageFile="~/layout/User.Master" AutoEventWireup="true" CodeBehind="LaboratoryDetails.aspx.cs" Inherits="Clinical_trials.pages.user.LaboratoryDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .lab-header-card {
            background: #FFFFFF;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            padding: 32px;
            display: flex;
            align-items: center;
            gap: 28px;
            margin-bottom: 32px;
        }
        .lab-thumb {
            width: 140px;
            height: 96px;
            border-radius: 10px;
            object-fit: cover;
            background: #111827;
            color: #FFFFFF;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 800;
            font-size: 24px;
            letter-spacing: 1px;
            flex-shrink: 0;
            overflow: hidden;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
        }
        .lab-thumb img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.35s ease;
        }
        .lab-header-card:hover .lab-thumb img {
            transform: scale(1.05);
        }
        .lab-header-title {
            font-size: 32px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 12px;
            letter-spacing: -0.5px;
        }
        .lab-meta-row {
            display: flex;
            align-items: center;
            gap: 16px;
            flex-wrap: wrap;
        }
        .safety-badge {
            background: #34D399;
            color: #064E3B;
            font-size: 12px;
            font-weight: 700;
            padding: 4px 12px;
            border-radius: 6px;
        }
        .lab-loc-text {
            font-size: 14px;
            color: #4B5563;
            display: flex;
            align-items: center;
            gap: 6px;
        }
        /* 2-column Grid */
        .lab-main-grid {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 28px;
        }
        .lab-section-card {
            background: #FFFFFF;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            padding: 28px;
            margin-bottom: 28px;
        }
        .lab-card-title {
            font-size: 20px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 16px;
        }
        .lab-desc-p {
            font-size: 14px;
            line-height: 1.7;
            color: #4B5563;
        }
        /* Team Grid */
        .team-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }
        .team-mini-card {
            background: #FFFFFF;
            border: 1px solid #E5E7EB;
            border-radius: 8px;
            padding: 16px;
            display: flex;
            align-items: center;
            gap: 14px;
        }
        .team-avatar-mini {
            width: 46px;
            height: 46px;
            border-radius: 8px;
            background: #E5E7EB;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
            font-weight: 800;
            color: #374151;
            flex-shrink: 0;
            overflow: hidden;
        }
        .team-avatar-mini img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            object-position: center 20%;
        }
        .team-avatar-fallback {
            width: 100%;
            height: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
            font-weight: 800;
            color: #374151;
        }
        .team-name-mini {
            font-size: 15px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 2px;
        }
        .team-role-mini {
            font-size: 12px;
            color: #6B7280;
        }
        /* Breakthroughs Table */
        .breakthrough-header-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 16px;
        }
        .bt-table {
            width: 100%;
            border-collapse: collapse;
        }
        .bt-table th {
            text-align: left;
            padding: 12px 16px;
            font-size: 12px;
            font-weight: 700;
            color: #6B7280;
            border-bottom: 1px solid #E5E7EB;
            background: #F9FAFB;
        }
        .bt-table td {
            padding: 14px 16px;
            font-size: 14px;
            color: #111827;
            border-bottom: 1px solid #F3F4F6;
        }
        .bt-badge {
            display: inline-block;
            font-size: 11px;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 4px;
        }
        .bt-badge-blue { background: #ECFDF5; color: #065F46; }
        .bt-badge-purple { background: #EDE9FE; color: #6D28D9; }
        .bt-badge-grey { background: #F3F4F6; color: #374151; }
        .bt-badge-yellow { background: #FEF3C7; color: #92400E; }
        /* Right Column items */
        .expertise-tag {
            background: #F3F4F6;
            color: #374151;
            font-size: 12px;
            font-weight: 600;
            padding: 6px 14px;
            border-radius: 20px;
            border: 1px solid #E5E7EB;
        }
        .affil-item-row {
            border: 1px solid #E5E7EB;
            border-radius: 6px;
            padding: 12px 16px;
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 14px;
            font-weight: 600;
            color: #111827;
            margin-bottom: 10px;
        }
        .affil-item-row svg {
            width: 18px;
            height: 18px;
            color: #4B5563;
            flex-shrink: 0;
        }
        @media (max-width: 900px) {
            .lab-main-grid {
                grid-template-columns: 1fr;
            }
            .team-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Facility Header -->
    <div class="lab-header-card">
        <div class="lab-thumb">
            <asp:Literal ID="litLabThumb" runat="server">HELIX</asp:Literal>
        </div>
        <div>
            <h1 class="lab-header-title">
                <asp:Literal ID="litLabName" runat="server">Helix Research Lab</asp:Literal>
            </h1>
            <div class="lab-meta-row">
                <span class="safety-badge">
                    <asp:Literal ID="litSafetyLevel" runat="server">Level 4 Bio-Safety Facility</asp:Literal>
                </span>
                <span class="lab-loc-text">
                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path><circle cx="12" cy="10" r="3"></circle></svg>
                    <asp:Literal ID="litLabLoc" runat="server">Cambridge, MA</asp:Literal>
                </span>
            </div>
        </div>
    </div>

    <!-- Main Grid -->
    <div class="lab-main-grid">
        <!-- Left Column -->
        <div>
            <!-- About Facility -->
            <div class="lab-section-card">
                <h2 class="lab-card-title">About the Facility</h2>
                <p class="lab-desc-p">
                    <asp:Literal ID="litLabDesc" runat="server"></asp:Literal>
                </p>
            </div>

            <!-- Team of Experts (Dynamic from DB) -->
            <div class="lab-section-card">
                <h2 class="lab-card-title">Team of Experts</h2>
                <div class="team-grid">
                    <asp:Repeater ID="rptTeamExperts" runat="server">
                        <ItemTemplate>
                            <div class="team-mini-card">
                                <div class="team-avatar-mini"><%# GetExpertImageHtml(Eval("ImageUrl"), Eval("FullName"), Eval("AvatarInitials")) %></div>
                                <div>
                                    <div class="team-name-mini"><%# Eval("FullName") %></div>
                                    <div class="team-role-mini"><%# Eval("Title") %></div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>

            <!-- Medical Breakthroughs (Dynamic from DB) -->
            <div class="lab-section-card">
                <div class="breakthrough-header-row">
                    <h2 class="lab-card-title" style="margin-bottom:0;">Medical Breakthroughs</h2>
                    <asp:HyperLink ID="lnkViewAllMeds" runat="server" NavigateUrl="~/pages/user/Medicines.aspx" style="font-size:13px; font-weight:600; color:#111827; text-decoration:none;">View All &rarr;</asp:HyperLink>
                </div>

                <table class="bt-table">
                    <thead>
                        <tr>
                            <th>Compound/Medicine</th>
                            <th>Target Area</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptBreakthroughs" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td><strong><%# Eval("Name") %></strong></td>
                                    <td><%# Eval("Category") %></td>
                                    <td><span class='bt-badge <%# GetPhaseBadgeClass(Eval("PhaseStatus").ToString()) %>'><%# Eval("PhaseStatus") %></span></td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- Right Column -->
        <div>
            <!-- Specializations (Dynamic from DB) -->
            <div class="lab-section-card">
                <h2 class="lab-card-title">Specializations</h2>
                <div class="tag-cloud" style="display:flex; flex-wrap:wrap; gap:8px;">
                    <asp:Repeater ID="rptSpecializations" runat="server">
                        <ItemTemplate>
                            <span class="expertise-tag"><%# Container.DataItem %></span>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>

            <!-- Affiliations (Dynamic from DB) -->
            <div class="lab-section-card">
                <h2 class="lab-card-title">Affiliations</h2>
                <asp:Repeater ID="rptAffiliations" runat="server">
                    <ItemTemplate>
                        <div class="affil-item-row">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M3 21h18M3 10h18M5 6l7-3 7 3M4 10v11M20 10v11M8 14v3M12 14v3M16 14v3"></path></svg>
                            <span><%# Container.DataItem %></span>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </div>
</asp:Content>
