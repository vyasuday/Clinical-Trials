<%@ Page Title="Research Laboratories - PharmaLink" Language="C#" MasterPageFile="~/layout/User.Master" AutoEventWireup="true" CodeBehind="Laboratories.aspx.cs" Inherits="Clinical_trials.pages.user.Laboratories" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .labs-header { margin-bottom: 36px; }
        .labs-title { font-size: 38px; font-weight: 800; color: #111827; letter-spacing: -0.5px; margin-bottom: 10px; }
        .labs-sub { font-size: 15px; color: #4B5563; max-width: 720px; line-height: 1.5; }
        
        /* Top Metrics */
        .metrics-row { display: grid; grid-template-columns: repeat(3, 1fr); gap: 24px; margin-bottom: 32px; }
        .metric-card { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 10px; padding: 24px 28px; position: relative; }
        .metric-icon-top { position: absolute; top: 24px; left: 28px; color: #10B981; width: 24px; height: 24px; }
        .metric-number { font-size: 36px; font-weight: 800; color: #111827; margin-bottom: 4px; line-height: 1; padding-left: 36px; }
        .metric-label { font-size: 13px; font-weight: 600; color: #6B7280; padding-left: 36px; text-transform: uppercase; letter-spacing: 0.5px; }
        
        /* Filter Toolbar */
        .filter-toolbar { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 8px; padding: 16px 20px; display: flex; gap: 16px; align-items: center; margin-bottom: 36px; flex-wrap: wrap; }
        .search-field-wrap { flex: 2; min-width: 260px; position: relative; display: flex; align-items: center; }
        .search-icon-svg { position: absolute; left: 14px; color: #9CA3AF; width: 18px; height: 18px; }
        .input-filter-search { width: 100%; height: 44px; border: 1px solid #D1D5DB; border-radius: 6px; padding: 0 16px 0 42px; font-size: 14px; outline: none; }
        .dropdown-filter { flex: 1; min-width: 160px; height: 44px; border: 1px solid #D1D5DB; border-radius: 6px; padding: 0 12px; font-size: 14px; color: #374151; background: #FFFFFF; outline: none; cursor: pointer; }
        .btn-filter-action { height: 44px; background: #000000; color: #FFFFFF; border: none; padding: 0 28px; border-radius: 6px; font-size: 14px; font-weight: 700; cursor: pointer; transition: background 0.15s; }
        .btn-filter-action:hover { background: #1F2937; }

        /* Scroll Container */
        .labs-scroll-container {
            max-height: 760px;
            overflow-y: auto;
            overflow-x: hidden;
            padding: 4px 10px 16px 4px;
            margin-bottom: 36px;
        }
        .labs-scroll-container::-webkit-scrollbar {
            width: 6px;
        }
        .labs-scroll-container::-webkit-scrollbar-track {
            background: #F3F4F6;
            border-radius: 4px;
        }
        .labs-scroll-container::-webkit-scrollbar-thumb {
            background: #D1D5DB;
            border-radius: 4px;
        }
        .labs-scroll-container::-webkit-scrollbar-thumb:hover {
            background: #9CA3AF;
        }

        /* Labs Grid */
        .labs-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(360px, 1fr)); gap: 24px; }
        .lab-card { 
            background: #FFFFFF; 
            border: 1px solid #E5E7EB; 
            border-radius: 12px; 
            padding: 24px; 
            display: flex; 
            flex-direction: column; 
            justify-content: space-between; 
            transition: transform 0.2s, box-shadow 0.2s; 
        }
        .lab-card:hover { 
            transform: translateY(-3px); 
            box-shadow: 0 12px 20px -3px rgba(0, 0, 0, 0.08); 
        }
        
        .lab-card-image-wrap {
            width: 100%;
            height: 180px;
            border-radius: 10px;
            overflow: hidden;
            background: #F3F4F6;
            margin-bottom: 18px;
            position: relative;
            border: 1px solid #E5E7EB;
        }
        .lab-card-img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.4s ease;
        }
        .lab-card:hover .lab-card-img {
            transform: scale(1.05);
        }
        .lab-card-fallback {
            width: 100%;
            height: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #EEF2FF;
            color: #4F46E5;
            font-size: 28px;
            font-weight: 800;
            letter-spacing: 1px;
        }

        .lab-card-top-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 12px;
        }
        .safety-level-badge {
            font-size: 11px;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 12px;
            background: #FEF3C7;
            color: #B45309;
            text-transform: uppercase;
            letter-spacing: 0.3px;
        }
        .facility-id-pill {
            font-size: 11px;
            font-weight: 700;
            color: #6B7280;
            font-family: monospace;
            background: #F3F4F6;
            padding: 3px 8px;
            border-radius: 6px;
        }

        .lab-card-title {
            font-size: 20px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 8px;
            line-height: 1.3;
        }
        .lab-card-desc {
            font-size: 13px;
            color: #4B5563;
            line-height: 1.55;
            margin-bottom: 16px;
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
            text-overflow: ellipsis;
            min-height: 60px;
        }

        .lab-card-meta {
            margin-top: auto;
            border-top: 1px solid #F3F4F6;
            padding-top: 14px;
            margin-bottom: 18px;
        }
        .lab-meta-row {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            color: #4B5563;
            margin-bottom: 6px;
        }
        .lab-meta-row svg {
            width: 16px;
            height: 16px;
            color: #9CA3AF;
            flex-shrink: 0;
        }

        .btn-view-lab-details {
            width: 100%;
            height: 42px;
            background: #FFFFFF;
            border: 1px solid #D1D5DB;
            color: #111827;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            justify-content: center;
            text-decoration: none !important;
        }
        .btn-view-lab-details:hover {
            background: #F9FAFB;
            border-color: #9CA3AF;
        }

        .no-labs-alert {
            background: #FFFFFF;
            border: 1px solid #E5E7EB;
            border-radius: 12px;
            padding: 48px 24px;
            text-align: center;
            color: #6B7280;
            font-size: 15px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Header -->
    <div class="labs-header">
        <h1 class="labs-title">Research Laboratories</h1>
        <p class="labs-sub">
            Explore certified bio-safety facilities, clinical testing sites, and state-of-the-art diagnostic centers advancing pharmacological breakthroughs.
        </p>
    </div>

    <!-- Top Metrics -->
    <div class="metrics-row">
        <div class="metric-card">
            <svg class="metric-icon-top" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M19 14c1.49-1.46 3-3.21 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.76 0-3 .5-4.5 2-1.5-1.5-2.74-2-4.5-2A5.5 5.5 0 0 0 2 8.5c0 2.3 1.5 4.05 3 5.5l7 7Z"></path></svg>
            <div class="metric-number"><asp:Literal ID="litTotalLaboratories" runat="server">0</asp:Literal></div>
            <div class="metric-label">Research Facilities</div>
        </div>
        <div class="metric-card">
            <svg class="metric-icon-top" style="color:#3B82F6;" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path></svg>
            <div class="metric-number"><asp:Literal ID="litHighBioSafety" runat="server">0</asp:Literal></div>
            <div class="metric-label">Level 3 & 4 Bio-Safety</div>
        </div>
        <div class="metric-card">
            <svg class="metric-icon-top" style="color:#8B5CF6;" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"></circle><line x1="2" y1="12" x2="22" y2="12"></line><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"></path></svg>
            <div class="metric-number"><asp:Literal ID="litGlobalLocations" runat="server">0</asp:Literal></div>
            <div class="metric-label">Global Locations</div>
        </div>
    </div>

    <!-- Filter Bar -->
    <div class="filter-toolbar">
        <div class="search-field-wrap">
            <svg class="search-icon-svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>
            <asp:TextBox ID="txtLabSearch" runat="server" CssClass="input-filter-search" placeholder="Search by laboratory name, location, or research keyword..."></asp:TextBox>
        </div>

        <asp:DropDownList ID="ddlSafetyLevel" runat="server" CssClass="dropdown-filter">
            <asp:ListItem Value="">All Safety Levels</asp:ListItem>
            <asp:ListItem Value="Level 4">Level 4 Bio-Safety</asp:ListItem>
            <asp:ListItem Value="Level 3">Level 3 Bio-Safety</asp:ListItem>
            <asp:ListItem Value="Level 2">Level 2 Bio-Safety</asp:ListItem>
            <asp:ListItem Value="Level 1">Level 1 Bio-Safety</asp:ListItem>
        </asp:DropDownList>

        <asp:DropDownList ID="ddlLocation" runat="server" CssClass="dropdown-filter">
            <asp:ListItem Value="">All Locations</asp:ListItem>
            <asp:ListItem Value="Cambridge">Cambridge, MA</asp:ListItem>
            <asp:ListItem Value="Boston">Boston, MA</asp:ListItem>
            <asp:ListItem Value="Basel">Basel, Switzerland</asp:ListItem>
            <asp:ListItem Value="Geneva">Geneva, Switzerland</asp:ListItem>
            <asp:ListItem Value="London">London, UK</asp:ListItem>
            <asp:ListItem Value="Tokyo">Tokyo, Japan</asp:ListItem>
            <asp:ListItem Value="Palo Alto">Palo Alto, CA</asp:ListItem>
        </asp:DropDownList>

        <asp:Button ID="btnFilterLabs" runat="server" Text="Filter" CssClass="btn-filter-action" OnClick="btnFilterLabs_Click" />
    </div>

    <!-- Laboratories Grid Scroll Container -->
    <div class="labs-scroll-container">
        <div class="labs-grid">
            <asp:Repeater ID="rptLaboratories" runat="server">
                <ItemTemplate>
                    <div class="lab-card">
                        <div>
                            <div class="lab-card-image-wrap">
                                <%# GetLabImageHtml(Eval("ImageUrl"), Eval("Name")) %>
                            </div>

                            <div class="lab-card-top-row">
                                <span class="safety-level-badge"><%# Eval("SafetyLevel") %></span>
                                <span class="facility-id-pill">#LAB-<%# Eval("LabId") %></span>
                            </div>

                            <h3 class="lab-card-title"><%# Eval("Name") %></h3>
                            <p class="lab-card-desc"><%# Eval("Description") %></p>

                            <div class="lab-card-meta">
                                <div class="lab-meta-row">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path><circle cx="12" cy="10" r="3"></circle></svg>
                                    <span><%# Eval("Location") %></span>
                                </div>
                                <div class="lab-meta-row">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="4" y="2" width="16" height="20" rx="2" ry="2"></rect><line x1="9" y1="22" x2="9" y2="22.01"></line><line x1="15" y1="22" x2="15" y2="22.01"></line></svg>
                                    <span><%# GetAffiliationDisplay(Eval("Affiliations")) %></span>
                                </div>
                            </div>
                        </div>

                        <asp:HyperLink ID="lnkLabDetails" runat="server" 
                            NavigateUrl='<%# "~/pages/user/LaboratoryDetails.aspx?id=" + Eval("LabId") %>' 
                            CssClass="btn-view-lab-details" Text="View Facility Details &rarr;"></asp:HyperLink>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <asp:Panel ID="pnlNoLabs" runat="server" Visible="false" CssClass="no-labs-alert">
            No research laboratories matched your filter criteria. Try adjusting your search query or selecting "All Safety Levels".
        </asp:Panel>
    </div>
</asp:Content>
