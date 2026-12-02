<%@ Page Title="Scientific Experts - PharmaLink" Language="C#" MasterPageFile="~/layout/User.Master" AutoEventWireup="true" CodeBehind="Scientists.aspx.cs" Inherits="Clinical_trials.pages.user.Scientists" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .experts-header { margin-bottom: 36px; }
        .experts-title { font-size: 38px; font-weight: 800; color: #111827; letter-spacing: -0.5px; margin-bottom: 10px; }
        .experts-sub { font-size: 15px; color: #4B5563; max-width: 700px; line-height: 1.5; }
        .metrics-row { display: grid; grid-template-columns: repeat(3, 1fr); gap: 24px; margin-bottom: 32px; }
        .metric-card { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 10px; padding: 24px 28px; position: relative; }
        .metric-icon-top { position: absolute; top: 24px; left: 28px; color: #10B981; width: 24px; height: 24px; }
        .metric-number { font-size: 36px; font-weight: 800; color: #111827; margin-bottom: 4px; line-height: 1; padding-left: 36px; }
        .metric-label { font-size: 13px; font-weight: 600; color: #6B7280; padding-left: 36px; text-transform: uppercase; letter-spacing: 0.5px; }
        .filter-toolbar { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 8px; padding: 16px 20px; display: flex; gap: 16px; align-items: center; margin-bottom: 36px; flex-wrap: wrap; }
        .search-field-wrap { flex: 2; min-width: 260px; position: relative; display: flex; align-items: center; }
        .search-icon-svg { position: absolute; left: 14px; color: #9CA3AF; width: 18px; height: 18px; }
        .input-filter-search { width: 100%; height: 44px; border: 1px solid #D1D5DB; border-radius: 6px; padding: 0 16px 0 42px; font-size: 14px; outline: none; }
        .dropdown-filter { flex: 1; min-width: 150px; height: 44px; border: 1px solid #D1D5DB; border-radius: 6px; padding: 0 12px; font-size: 14px; color: #374151; background: #FFFFFF; outline: none; cursor: pointer; }
        .btn-filter-action { height: 44px; background: #000000; color: #FFFFFF; border: none; padding: 0 28px; border-radius: 6px; font-size: 14px; font-weight: 700; cursor: pointer; }
        
        .scientists-scroll-container {
            max-height: 720px;
            overflow-y: auto;
            overflow-x: hidden;
            padding: 4px 10px 16px 4px;
            margin-bottom: 36px;
        }
        .scientists-scroll-container::-webkit-scrollbar {
            width: 6px;
        }
        .scientists-scroll-container::-webkit-scrollbar-track {
            background: #F3F4F6;
            border-radius: 4px;
        }
        .scientists-scroll-container::-webkit-scrollbar-thumb {
            background: #D1D5DB;
            border-radius: 4px;
        }
        .scientists-scroll-container::-webkit-scrollbar-thumb:hover {
            background: #9CA3AF;
        }
        .scientists-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(360px, 1fr)); gap: 24px; }
        .sci-card { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 10px; padding: 28px; display: flex; flex-direction: column; justify-content: space-between; transition: transform 0.2s, box-shadow 0.2s; }
        .sci-card:hover { transform: translateY(-3px); box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.08); }
        .sci-top-row { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 16px; }
        .sci-avatar-box { width: 64px; height: 64px; border-radius: 10px; background: #E5E7EB; display: flex; align-items: center; justify-content: center; font-size: 22px; font-weight: 800; color: #374151; overflow: hidden; position: relative; flex-shrink: 0; box-shadow: 0 2px 6px rgba(0, 0, 0, 0.06); }
        .sci-avatar-img { width: 100%; height: 100%; object-fit: cover; object-position: center 20%; border-radius: 10px; transition: transform 0.35s ease; }
        .sci-card:hover .sci-avatar-img { transform: scale(1.08); }
        .sci-avatar-fallback { width: 100%; height: 100%; display: flex; align-items: center; justify-content: center; font-size: 22px; font-weight: 800; color: #374151; }
        .status-badge-sci { font-size: 11px; font-weight: 700; padding: 4px 10px; border-radius: 12px; }
        .status-collab { background: #ECFDF5; color: #065F46; }
        .status-full { background: #F3F4F6; color: #4B5563; }
        .sci-name { font-size: 20px; font-weight: 800; color: #111827; margin-bottom: 4px; }
        .sci-title { font-size: 11px; font-weight: 700; color: #6B7280; letter-spacing: 0.5px; text-transform: uppercase; margin-bottom: 16px; }
        .sci-meta-item { display: flex; align-items: center; gap: 8px; font-size: 13px; color: #4B5563; margin-bottom: 8px; }
        .sci-meta-item svg { width: 16px; height: 16px; color: #9CA3AF; flex-shrink: 0; }
        .btn-view-sci-profile { width: 100%; height: 42px; background: #FFFFFF; border: 1px solid #D1D5DB; color: #111827; border-radius: 6px; font-size: 13px; font-weight: 700; cursor: pointer; transition: all 0.2s; display: flex; align-items: center; justify-content: center; text-decoration: none; margin-top: 20px; }
        .btn-view-sci-profile:hover { background: #F9FAFB; border-color: #9CA3AF; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Header -->
    <div class="experts-header">
        <h1 class="experts-title">Scientific Experts</h1>
        <p class="experts-sub">
            Connect with leading researchers, principal investigators, and lab directors driving innovation across global scientific disciplines.
        </p>
    </div>

    <!-- Top Metrics -->
    <div class="metrics-row">
        <div class="metric-card">
            <svg class="metric-icon-top" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M10 2v7.31a2 2 0 0 1-.37 1.17l-6.17 9.83A2 2 0 0 0 5.14 23h13.72a2 2 0 0 0 1.68-2.69l-6.17-9.83A2 2 0 0 1 14 9.31V2"/><path d="M8.5 2h7"/></svg>
            <div class="metric-number"><asp:Literal ID="litTotalScientists" runat="server">0</asp:Literal></div>
            <div class="metric-label">Lead Scientists</div>
        </div>
        <div class="metric-card">
            <svg class="metric-icon-top" style="color:#3B82F6;" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="4" y="2" width="16" height="20" rx="2" ry="2"></rect><line x1="9" y1="22" x2="9" y2="22.01"></line><line x1="15" y1="22" x2="15" y2="22.01"></line></svg>
            <div class="metric-number"><asp:Literal ID="litTotalLabs" runat="server">0</asp:Literal></div>
            <div class="metric-label">Research Labs</div>
        </div>
        <div class="metric-card">
            <svg class="metric-icon-top" style="color:#8B5CF6;" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="3"></circle><path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1 0 2.83 2 2 0 0 1-2.83 0l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-2 2 2 2 0 0 1-2-2v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83 0 2 2 0 0 1 0-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1-2-2 2 2 0 0 1 2-2h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 0-2.83 2 2 0 0 1 2.83 0l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 2-2 2 2 0 0 1 2 2v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 0 2 2 0 0 1 0 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 2 2 2 2 0 0 1-2 2h-.09a1.65 1.65 0 0 0-1.51 1z"></path></svg>
            <div class="metric-number"><asp:Literal ID="litTotalDisciplines" runat="server">0</asp:Literal></div>
            <div class="metric-label">Scientific Disciplines</div>
        </div>
    </div>

    <!-- Filter Bar -->
    <div class="filter-toolbar">
        <div class="search-field-wrap">
            <svg class="search-icon-svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>
            <asp:TextBox ID="txtScientistSearch" runat="server" CssClass="input-filter-search" placeholder="Search by name, specialty, or lab..."></asp:TextBox>
        </div>

        <asp:DropDownList ID="ddlScientistSpecialty" runat="server" CssClass="dropdown-filter">
            <asp:ListItem Value="">All Specialties</asp:ListItem>
            <asp:ListItem Value="Biochemistry">Biochemistry</asp:ListItem>
            <asp:ListItem Value="Genomics">Genomics</asp:ListItem>
            <asp:ListItem Value="Pharmacology">Pharmacology</asp:ListItem>
            <asp:ListItem Value="Bioinformatics">Bioinformatics</asp:ListItem>
            <asp:ListItem Value="Synthesis">Synthesis</asp:ListItem>
            <asp:ListItem Value="Epidemiology">Epidemiology</asp:ListItem>
        </asp:DropDownList>

        <asp:DropDownList ID="ddlScientistLocation" runat="server" CssClass="dropdown-filter">
            <asp:ListItem Value="">All Locations</asp:ListItem>
            <asp:ListItem Value="Geneva, Switzerland">Geneva, Switzerland</asp:ListItem>
            <asp:ListItem Value="Boston, MA">Boston, MA, USA</asp:ListItem>
            <asp:ListItem Value="Tokyo, Japan">Tokyo, Japan</asp:ListItem>
            <asp:ListItem Value="Palo Alto, CA">Palo Alto, CA, USA</asp:ListItem>
            <asp:ListItem Value="Basel, Switzerland">Basel, Switzerland</asp:ListItem>
            <asp:ListItem Value="London, UK">London, UK</asp:ListItem>
        </asp:DropDownList>

        <asp:DropDownList ID="ddlScientistAvailability" runat="server" CssClass="dropdown-filter">
            <asp:ListItem Value="">Any Status</asp:ListItem>
            <asp:ListItem Value="Accepting Collaborators">Accepting Collaborators</asp:ListItem>
            <asp:ListItem Value="Project Full">Project Full</asp:ListItem>
        </asp:DropDownList>

        <asp:Button ID="btnFilterScientists" runat="server" Text="Filter" CssClass="btn-filter-action" OnClick="btnFilterScientists_Click" />
    </div>

    <!-- Scientists Grid Scroll Container -->
    <div class="scientists-scroll-container">
        <div class="scientists-grid">
            <asp:Repeater ID="rptScientists" runat="server">
                <ItemTemplate>
                    <div class="sci-card">
                        <div>
                            <div class="sci-top-row">
                                <div class="sci-avatar-box"><%# GetScientistImageHtml(Eval("ImageUrl"), Eval("ImgPath"), Eval("FullName"), Eval("AvatarInitials")) %></div>
                                <span class='status-badge-sci <%# Eval("AvailabilityStatus").ToString().Contains("Accepting") ? "status-collab" : "status-full" %>'>
                                    <%# Eval("AvailabilityStatus") %>
                                </span>
                            </div>

                            <h3 class="sci-name"><%# Eval("FullName") %></h3>
                            <div class="sci-title"><%# Eval("Title") %></div>

                            <div class="sci-meta-item">
                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="4" y="2" width="16" height="20" rx="2" ry="2"></rect></svg>
                                <span><%# Eval("Institution") %></span>
                            </div>

                            <div class="sci-meta-item">
                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path><circle cx="12" cy="10" r="3"></circle></svg>
                                <span><%# Eval("Location") %></span>
                            </div>

                            <div class="sci-meta-item">
                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M10 2v7.31a2 2 0 0 1-.37 1.17l-6.17 9.83A2 2 0 0 0 5.14 23h13.72a2 2 0 0 0 1.68-2.69l-6.17-9.83A2 2 0 0 1 14 9.31V2"/><path d="M8.5 2h7"/></svg>
                                <span><%# Eval("ResearchFocus") %></span>
                            </div>
                        </div>

                        <asp:HyperLink ID="lnkSciProfile" runat="server" 
                            NavigateUrl='<%# "~/pages/user/ScientistDetails.aspx?id=" + Eval("ScientistId") %>' 
                            CssClass="btn-view-sci-profile" Text="View Scientific Profile &rarr;"></asp:HyperLink>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>
