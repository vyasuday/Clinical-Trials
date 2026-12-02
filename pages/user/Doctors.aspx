<%@ Page Title="Clinical Experts - PharmaLink" Language="C#" MasterPageFile="~/layout/User.Master" AutoEventWireup="true" CodeBehind="Doctors.aspx.cs" Inherits="Clinical_trials.pages.user.Doctors" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .experts-header {
            margin-bottom: 36px;
        }
        .experts-title {
            font-size: 38px;
            font-weight: 800;
            color: #111827;
            letter-spacing: -0.5px;
            margin-bottom: 10px;
        }
        .experts-sub {
            font-size: 15px;
            color: #4B5563;
            max-width: 700px;
            line-height: 1.5;
        }
        /* Top Metrics */
        .metrics-row {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
            margin-bottom: 32px;
        }
        .metric-card {
            background: #FFFFFF;
            border: 1px solid #E5E7EB;
            border-radius: 10px;
            padding: 24px 28px;
            position: relative;
        }
        .metric-icon-top {
            position: absolute;
            top: 24px;
            right: 28px;
            color: #9CA3AF;
            width: 22px;
            height: 22px;
        }
        .metric-number {
            font-size: 36px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 4px;
            line-height: 1;
        }
        .metric-label {
            font-size: 13px;
            font-weight: 600;
            color: #6B7280;
        }
        /* Search & Filters */
        .filter-toolbar {
            background: #FFFFFF;
            border: 1px solid #E5E7EB;
            border-radius: 8px;
            padding: 16px 20px;
            display: flex;
            gap: 16px;
            align-items: center;
            margin-bottom: 36px;
            flex-wrap: wrap;
        }
        .search-field-wrap {
            flex: 2;
            min-width: 260px;
            position: relative;
            display: flex;
            align-items: center;
        }
        .search-icon-svg {
            position: absolute;
            left: 14px;
            color: #9CA3AF;
            width: 18px;
            height: 18px;
        }
        .input-filter-search {
            width: 100%;
            height: 44px;
            border: 1px solid #D1D5DB;
            border-radius: 6px;
            padding: 0 16px 0 42px;
            font-size: 14px;
            outline: none;
        }
        .dropdown-filter {
            flex: 1;
            min-width: 150px;
            height: 44px;
            border: 1px solid #D1D5DB;
            border-radius: 6px;
            padding: 0 12px;
            font-size: 14px;
            color: #374151;
            background: #FFFFFF;
            outline: none;
            cursor: pointer;
        }
        .btn-filter-action {
            height: 44px;
            background: #000000;
            color: #FFFFFF;
            border: none;
            padding: 0 28px;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 700;
            letter-spacing: 0.5px;
            cursor: pointer;
            transition: opacity 0.2s;
        }
        .btn-filter-action:hover {
            opacity: 0.85;
        }
        /* Doctors Grid */
        .doctors-scroll-container {
            max-height: 720px;
            overflow-y: auto;
            overflow-x: hidden;
            padding: 4px 10px 16px 4px;
            margin-bottom: 36px;
        }
        .doctors-scroll-container::-webkit-scrollbar {
            width: 6px;
        }
        .doctors-scroll-container::-webkit-scrollbar-track {
            background: #F3F4F6;
            border-radius: 4px;
        }
        .doctors-scroll-container::-webkit-scrollbar-thumb {
            background: #D1D5DB;
            border-radius: 4px;
        }
        .doctors-scroll-container::-webkit-scrollbar-thumb:hover {
            background: #9CA3AF;
        }
        .doctors-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 24px;
        }
        .doctor-card {
            background: #FFFFFF;
            border: 1px solid #E5E7EB;
            border-radius: 10px;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .doctor-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.08);
        }
        .doctor-img-box {
            height: 190px;
            background: #E5E7EB;
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }
        .doctor-img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            object-position: center 20%;
            transition: transform 0.35s ease;
        }
        .doctor-card:hover .doctor-img {
            transform: scale(1.05);
        }
        .doctor-avatar-fallback {
            width: 64px;
            height: 64px;
            border-radius: 50%;
            background: #D1D5DB;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #4B5563;
            font-size: 24px;
            font-weight: 700;
        }
        .doctor-id-badge {
            position: absolute;
            top: 12px;
            right: 12px;
            background: rgba(255, 255, 255, 0.9);
            color: #111827;
            font-size: 11px;
            font-weight: 700;
            padding: 3px 8px;
            border-radius: 4px;
            font-family: monospace;
        }
        .doctor-card-body {
            padding: 20px;
            flex: 1;
            display: flex;
            flex-direction: column;
        }
        .status-badge-doc {
            display: inline-block;
            font-size: 11px;
            font-weight: 700;
            padding: 3px 10px;
            border-radius: 12px;
            margin-bottom: 12px;
            align-self: flex-start;
        }
        .status-accepting {
            background: #ECFDF5;
            color: #065F46;
        }
        .status-full {
            background: #F3F4F6;
            color: #4B5563;
        }
        .status-reviewing {
            background: #F5F3FF;
            color: #6D28D9;
        }
        .doc-name {
            font-size: 18px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 4px;
        }
        .doc-specialty {
            font-size: 11px;
            font-weight: 700;
            color: #6B7280;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            margin-bottom: 16px;
        }
        .doc-meta-item {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            color: #4B5563;
            margin-bottom: 6px;
        }
        .doc-meta-item svg {
            width: 14px;
            height: 14px;
            color: #9CA3AF;
            flex-shrink: 0;
        }
        .doctor-card-footer {
            padding: 0 20px 20px 20px;
        }
        .btn-view-doc-profile {
            width: 100%;
            height: 40px;
            background: #FFFFFF;
            border: 1px solid #D1D5DB;
            color: #111827;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            cursor: pointer;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            justify-content: center;
            text-decoration: none;
        }
        .btn-view-doc-profile:hover {
            background: #F9FAFB;
            border-color: #9CA3AF;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Header -->
    <div class="experts-header">
        <h1 class="experts-title">Clinical Experts</h1>
        <p class="experts-sub">
            Access a rigorously vetted network of specialists and principal investigators driving forward the next generation of clinical trials.
        </p>
    </div>

    <!-- Top Metrics Row -->
    <div class="metrics-row">
        <div class="metric-card">
            <svg class="metric-icon-top" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path></svg>
            <div class="metric-number"><asp:Literal ID="litCertifiedDoctorsCount" runat="server">0</asp:Literal></div>
            <div class="metric-label">Certified Doctors</div>
        </div>
        <div class="metric-card">
            <svg class="metric-icon-top" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="4" y="2" width="16" height="20" rx="2" ry="2"></rect><line x1="9" y1="22" x2="9" y2="22.01"></line><line x1="15" y1="22" x2="15" y2="22.01"></line></svg>
            <div class="metric-number"><asp:Literal ID="litResearchFacilitiesCount" runat="server">0</asp:Literal></div>
            <div class="metric-label">Research Facilities</div>
        </div>
        <div class="metric-card">
            <svg class="metric-icon-top" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 12h-4l-3 9L9 3l-3 9H2"></path></svg>
            <div class="metric-number"><asp:Literal ID="litMedicalSpecialtiesCount" runat="server">0</asp:Literal></div>
            <div class="metric-label">Medical Specialties</div>
        </div>
    </div>

    <!-- Filter Bar -->
    <div class="filter-toolbar">
        <div class="search-field-wrap">
            <svg class="search-icon-svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>
            <asp:TextBox ID="txtDoctorSearch" runat="server" CssClass="input-filter-search" placeholder="Search by name, specialty, or hospital..."></asp:TextBox>
        </div>

        <asp:DropDownList ID="ddlSpecialty" runat="server" CssClass="dropdown-filter">
            <asp:ListItem Value="">All Specialties</asp:ListItem>
            <asp:ListItem Value="Oncology">Oncology</asp:ListItem>
            <asp:ListItem Value="Neurology">Neurology</asp:ListItem>
            <asp:ListItem Value="Cardiology">Cardiology</asp:ListItem>
            <asp:ListItem Value="Immunology">Immunology</asp:ListItem>
            <asp:ListItem Value="Surgery">Surgeon</asp:ListItem>
        </asp:DropDownList>

        <asp:DropDownList ID="ddlLocation" runat="server" CssClass="dropdown-filter">
            <asp:ListItem Value="">All Locations</asp:ListItem>
            <asp:ListItem Value="Rochester, MN">Rochester, MN</asp:ListItem>
            <asp:ListItem Value="Baltimore, MD">Baltimore, MD</asp:ListItem>
            <asp:ListItem Value="Boston, MA">Boston, MA</asp:ListItem>
            <asp:ListItem Value="Cleveland, OH">Cleveland, OH</asp:ListItem>
            <asp:ListItem Value="San Francisco, CA">San Francisco, CA</asp:ListItem>
        </asp:DropDownList>

        <asp:DropDownList ID="ddlAvailability" runat="server" CssClass="dropdown-filter">
            <asp:ListItem Value="">All Availability</asp:ListItem>
            <asp:ListItem Value="Accepting Participants">Accepting Participants</asp:ListItem>
            <asp:ListItem Value="Capacity Full">Capacity Full</asp:ListItem>
            <asp:ListItem Value="Reviewing Applications">Reviewing Applications</asp:ListItem>
        </asp:DropDownList>

        <asp:Button ID="btnFilterDoctors" runat="server" Text="SEARCH" CssClass="btn-filter-action" OnClick="btnFilterDoctors_Click" />
    </div>

    <!-- Doctors Cards Scroll Container -->
    <div class="doctors-scroll-container">
        <div class="doctors-grid">
            <asp:Repeater ID="rptDoctors" runat="server">
                <ItemTemplate>
                    <div class="doctor-card">
                        <div class="doctor-img-box">
                            <span class="doctor-id-badge">ID: <%# Eval("DoctorCode") %></span>
                            <%# GetDoctorImageHtml(Eval("ImageUrl"), Eval("ImgPath"), Eval("FullName"), Eval("AvatarInitials")) %>
                        </div>

                        <div class="doctor-card-body">
                            <span class='status-badge-doc <%# GetStatusClass(Eval("AvailabilityStatus").ToString()) %>'>
                                <%# Eval("AvailabilityStatus") %>
                            </span>

                            <h3 class="doc-name"><%# Eval("FullName") %></h3>
                            <div class="doc-specialty"><%# Eval("Specialization") %></div>

                            <div class="doc-meta-item">
                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="4" y="2" width="16" height="20" rx="2" ry="2"></rect><path d="M9 22v-4h6v4"></path></svg>
                                <span><%# Eval("HospitalAffiliation") %></span>
                            </div>

                            <div class="doc-meta-item">
                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path><circle cx="12" cy="10" r="3"></circle></svg>
                                <span><%# Eval("Location") %></span>
                            </div>
                        </div>

                        <div class="doctor-card-footer">
                            <asp:HyperLink ID="lnkDocProfile" runat="server" 
                                NavigateUrl='<%# "~/pages/user/DoctorDetails.aspx?id=" + Eval("DoctorId") %>' 
                                CssClass="btn-view-doc-profile" Text="VIEW CLINICAL PROFILE"></asp:HyperLink>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>
