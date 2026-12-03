<%@ Page Title="Scientist Management - PharmaLink" Language="C#" MasterPageFile="~/layout/Admin.Master" AutoEventWireup="true" CodeBehind="ScientistManagement.aspx.cs" Inherits="Clinical_trials.pages.admin.ScientistManagement" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .sm-header-row { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 28px; }
        .sm-title { font-size: 34px; font-weight: 800; color: #111827; letter-spacing: -0.5px; margin-bottom: 6px; }
        .sm-sub { font-size: 14px; color: #6B7280; }
        .btn-add-sci {
            background: #000000;
            color: #FFFFFF;
            border: none !important;
            outline: none !important;
            box-shadow: none !important;
            padding: 10px 20px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            text-decoration: none !important;
        }
        .btn-add-sci:hover, .btn-add-sci:focus, .btn-add-sci:active {
            background: #1F2937;
            border: none !important;
            outline: none !important;
            box-shadow: none !important;
            color: #FFFFFF !important;
            text-decoration: none !important;
        }
        
        .sm-metrics-row { margin-bottom: 24px; max-width: 400px; }
        .sm-stat-card { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 10px; padding: 24px; display: flex; align-items: center; gap: 18px; }
        .sm-stat-icon { width: 48px; height: 48px; border-radius: 10px; background: #ECFDF5; color: #10B981; display: flex; align-items: center; justify-content: center; }
        .sm-stat-label { font-size: 11px; font-weight: 700; color: #6B7280; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 4px; }
        .sm-stat-num { font-size: 36px; font-weight: 800; color: #111827; }
        
        .sm-toolbar { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 8px; padding: 14px 18px; display: flex; gap: 14px; align-items: center; margin-bottom: 24px; }
        .sm-search-wrap { flex: 1; position: relative; display: flex; align-items: center; }
        .sm-search-icon { position: absolute; left: 14px; color: #9CA3AF; width: 18px; height: 18px; }
        .sm-search-input { width: 100%; height: 40px; border: 1px solid #D1D5DB; border-radius: 6px; padding: 0 14px 0 40px; font-size: 14px; outline: none; }
        
        /* Modal Popup Overlay Centered */
        .modal-popup-overlay {
            position: fixed !important;
            top: 0 !important;
            left: 0 !important;
            right: 0 !important;
            bottom: 0 !important;
            width: 100vw !important;
            height: 100vh !important;
            background: rgba(17, 24, 39, 0.6) !important;
            backdrop-filter: blur(4px) !important;
            -webkit-backdrop-filter: blur(4px) !important;
            z-index: 99999 !important;
            display: flex !important;
            align-items: center !important;
            justify-content: center !important;
            padding: 24px !important;
            box-sizing: border-box !important;
        }
        .modal-popup-dialog {
            background: #FFFFFF !important;
            border-radius: 14px !important;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25), 0 0 0 1px rgba(0, 0, 0, 0.05) !important;
            max-height: 90vh !important;
            overflow-y: auto !important;
            position: relative !important;
            padding: 32px 36px !important;
            max-width: 620px !important;
            width: 100% !important;
            animation: modalPopIn 0.22s cubic-bezier(0.16, 1, 0.3, 1) !important;
        }
        @keyframes modalPopIn {
            from { opacity: 0; transform: scale(0.96) translateY(8px); }
            to { opacity: 1; transform: scale(1) translateY(0); }
        }
        .modal-popup-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
            padding-bottom: 16px;
            border-bottom: 1px solid #F3F4F6;
        }
        .modal-popup-title {
            font-size: 20px;
            font-weight: 800;
            color: #111827;
            margin: 0;
            letter-spacing: -0.3px;
        }
        .modal-popup-close {
            background: #F3F4F6 !important;
            border: none !important;
            width: 32px;
            height: 32px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            color: #6B7280;
            cursor: pointer;
            text-decoration: none !important;
            transition: all 0.15s ease;
            line-height: 1;
        }
        .modal-popup-close:hover {
            background: #E5E7EB !important;
            color: #111827 !important;
            text-decoration: none !important;
        }
        
        /* Modal Form Controls */
        .modal-form-group {
            margin-bottom: 20px;
        }
        .modal-form-label {
            display: block;
            font-size: 13px;
            font-weight: 700;
            color: #374151;
            margin-bottom: 8px;
        }
        .modal-form-input {
            width: 100%;
            height: 44px;
            border: 1px solid #D1D5DB;
            border-radius: 8px;
            padding: 0 14px;
            font-size: 14px;
            color: #111827;
            background: #FFFFFF;
            outline: none;
            box-sizing: border-box;
            transition: border-color 0.15s, box-shadow 0.15s;
        }
        .modal-form-input:focus {
            border-color: #4F46E5;
            box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
        }
        .modal-val-error {
            color: #DC2626;
            font-size: 12px;
            font-weight: 600;
            margin-top: 6px;
            display: block;
        }
        .modal-alert-error {
            background: #FEF2F2;
            border: 1px solid #FECACA;
            color: #991B1B;
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 20px;
            display: block;
        }
        .modal-btn-primary {
            background: #000000;
            color: #FFFFFF;
            border: none !important;
            outline: none !important;
            height: 44px;
            width: 100%;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-top: 24px;
            transition: background 0.15s;
            text-decoration: none !important;
        }
        .modal-btn-primary:hover {
            background: #1F2937;
            color: #FFFFFF;
        }
        .modal-btn-close {
            background: #F3F4F6;
            color: #374151;
            border: 1px solid #E5E7EB !important;
            outline: none !important;
            height: 42px;
            width: 100%;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-top: 24px;
            transition: background 0.15s, color 0.15s;
            text-decoration: none !important;
        }
        .modal-btn-close:hover {
            background: #E5E7EB;
            color: #111827;
        }
        
        .sm-table-card { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 10px; overflow: hidden; margin-bottom: 32px; }
        .sm-table-scroll-wrap {
            max-height: 585px;
            overflow-y: auto;
        }
        .sm-table-scroll-wrap::-webkit-scrollbar {
            width: 6px;
        }
        .sm-table-scroll-wrap::-webkit-scrollbar-track {
            background: #F9FAFB;
        }
        .sm-table-scroll-wrap::-webkit-scrollbar-thumb {
            background: #D1D5DB;
            border-radius: 4px;
        }
        .sm-table-scroll-wrap::-webkit-scrollbar-thumb:hover {
            background: #9CA3AF;
        }
        
        .sm-table { width: 100%; border-collapse: collapse; }
        .sm-table th { 
            text-align: left; 
            padding: 14px 20px; 
            font-size: 11px; 
            font-weight: 700; 
            color: #6B7280; 
            text-transform: uppercase; 
            letter-spacing: 0.5px; 
            border-bottom: 1px solid #E5E7EB; 
            background: #F9FAFB;
            position: sticky;
            top: 0;
            z-index: 5;
        }
        .sm-table td { padding: 16px 20px; font-size: 14px; color: #111827; border-bottom: 1px solid #F3F4F6; vertical-align: middle; }
        
        .sci-col-wrap { display: flex; align-items: center; gap: 14px; }
        /* Circular Blue Avatar as requested */
        .sci-init-avatar { 
            width: 40px; 
            height: 40px; 
            border-radius: 50%; 
            background: #EEF2FF; 
            color: #4F46E5; 
            display: flex; 
            align-items: center; 
            justify-content: center; 
            font-size: 13px; 
            font-weight: 800; 
            flex-shrink: 0; 
        }
        .sci-name-primary { font-weight: 700; color: #111827; }
        
        .lab-code-pill { font-family: monospace; font-size: 13px; color: #4B5563; }
        .sci-status-pill { display: inline-flex; align-items: center; gap: 6px; font-size: 12px; font-weight: 700; padding: 4px 12px; border-radius: 12px; }
        .status-active-sci { background: #ECFDF5; color: #065F46; }
        .status-active-sci::before { content: ""; width: 6px; height: 6px; border-radius: 50%; background: #10B981; }
        .status-leave-sci { background: #F3F4F6; color: #4B5563; }
        .status-leave-sci::before { content: ""; width: 6px; height: 6px; border-radius: 50%; background: #9CA3AF; }
        
        .btn-view-sci {
            color: #111827 !important;
            font-weight: 700 !important;
            font-size: 13px !important;
            text-decoration: none !important;
            border-bottom: none !important;
            outline: none !important;
            cursor: pointer;
            background: none;
            border: none;
            padding: 0;
        }
        .btn-view-sci:hover, .btn-view-sci:focus, .btn-view-sci:active {
            color: #4F46E5 !important;
            text-decoration: none !important;
            border-bottom: none !important;
        }

        /* Scientist Details Modal */
        .sci-modal-profile {
            display: flex;
            align-items: center;
            gap: 18px;
            margin-bottom: 24px;
            padding-bottom: 20px;
            border-bottom: 1px solid #F3F4F6;
        }
        .sci-modal-avatar {
            width: 58px;
            height: 58px;
            border-radius: 50%;
            background: #EEF2FF;
            color: #4F46E5;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 19px;
            font-weight: 800;
            flex-shrink: 0;
        }
        .sci-modal-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px 24px;
            margin-bottom: 24px;
            background: #F9FAFB;
            padding: 20px 24px;
            border-radius: 10px;
            border: 1px solid #E5E7EB;
        }
        .sci-modal-item label {
            display: block;
            font-size: 11px;
            font-weight: 700;
            color: #6B7280;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 6px;
        }
        .sci-modal-item span {
            font-size: 14px;
            font-weight: 600;
            color: #111827;
            word-break: break-word;
            line-height: 1.4;
        }
        .sci-modal-bio-box {
            margin-bottom: 12px;
        }
        .sci-modal-bio-box label {
            display: block;
            font-size: 11px;
            font-weight: 700;
            color: #6B7280;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 8px;
        }
        .sci-modal-bio-txt {
            font-size: 13px;
            line-height: 1.65;
            color: #4B5563;
            background: #F9FAFB;
            border: 1px solid #E5E7EB;
            padding: 16px 18px;
            border-radius: 10px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Header -->
    <div class="sm-header-row">
        <div>
            <h1 class="sm-title">Scientist Management</h1>
            <p class="sm-sub">Oversee research personnel and laboratory assignments.</p>
        </div>
        <asp:LinkButton ID="btnToggleAddSci" runat="server" CssClass="btn-add-sci" OnClick="btnToggleAddSci_Click">
            <span>+ Add New Scientist</span>
        </asp:LinkButton>
    </div>

    <!-- Add Scientist Modal Panel (Pure C# Server-Side Validation) -->
    <asp:Panel ID="pnlAddScientist" runat="server" Visible="false" CssClass="modal-popup-overlay">
        <div class="modal-popup-dialog">
            <div class="modal-popup-header">
                <h3 class="modal-popup-title">Add Research Scientist</h3>
                <asp:LinkButton ID="btnCloseAddSci" runat="server" CssClass="modal-popup-close" OnClick="btnToggleAddSci_Click">&times;</asp:LinkButton>
            </div>
            <div class="modal-form-group">
                <label class="modal-form-label">Full Name</label>
                <asp:TextBox ID="txtNewSciName" runat="server" CssClass="modal-form-input" placeholder="Dr. Elena Rostova"></asp:TextBox>
                <asp:Label ID="lblSciNameError" runat="server" CssClass="modal-val-error" Visible="false"></asp:Label>
            </div>
            <div class="modal-form-group">
                <label class="modal-form-label">Research Focus</label>
                <asp:TextBox ID="txtNewFocus" runat="server" CssClass="modal-form-input" placeholder="Oncology - Genomics"></asp:TextBox>
                <asp:Label ID="lblFocusError" runat="server" CssClass="modal-val-error" Visible="false"></asp:Label>
            </div>
            <div class="modal-form-group">
                <label class="modal-form-label">Laboratory Code</label>
                <asp:TextBox ID="txtNewLabCode" runat="server" CssClass="modal-form-input" placeholder="LAB-A1-402"></asp:TextBox>
                <asp:Label ID="lblLabCodeError" runat="server" CssClass="modal-val-error" Visible="false"></asp:Label>
            </div>
            <div class="modal-form-group">
                <label class="modal-form-label">Scientist Photo (JPG, PNG)</label>
                <asp:FileUpload ID="fuScientistImage" runat="server" CssClass="modal-form-input" style="padding: 8px 12px; height: auto;" />
                <asp:Label ID="lblSciImageError" runat="server" CssClass="modal-val-error" Visible="false"></asp:Label>
                <div style="font-size: 11px; color: #6B7280; margin-top: 4px;">Optional. Files will be uniquely renamed and saved to images/scientists.</div>
            </div>
            <asp:Label ID="lblAddSciGeneralError" runat="server" CssClass="modal-alert-error" Visible="false"></asp:Label>
            <asp:Button ID="btnSaveNewScientist" runat="server" Text="Save Scientist" CssClass="modal-btn-primary" OnClick="btnSaveNewScientist_Click" />
        </div>
    </asp:Panel>

    <!-- Scientist Details Modal Dialog (Centered Screen Popup) -->
    <asp:Panel ID="pnlScientistDetails" runat="server" Visible="false" CssClass="modal-popup-overlay">
        <div class="modal-popup-dialog">
            <div class="modal-popup-header">
                <h3 class="modal-popup-title">Research Scientist Profile</h3>
                <asp:LinkButton ID="btnCloseScientistDetails" runat="server" CssClass="modal-popup-close" OnClick="btnCloseScientistDetails_Click">&times;</asp:LinkButton>
            </div>
            
            <div class="sci-modal-profile">
                <div class="sci-modal-avatar"><asp:Literal ID="litDetailAvatar" runat="server"></asp:Literal></div>
                <div>
                    <h4 style="font-size: 19px; font-weight: 800; color: #111827; margin: 0 0 6px 0;"><asp:Literal ID="litDetailSciName" runat="server"></asp:Literal></h4>
                    <div style="font-size: 13px; color: #6B7280;">
                        <span style="font-family: monospace; font-weight: 700; color: #4F46E5;"><asp:Literal ID="litDetailLabCode" runat="server"></asp:Literal></span>
                        &nbsp;&bull;&nbsp;
                        <asp:Literal ID="litDetailFocus" runat="server"></asp:Literal>
                    </div>
                </div>
            </div>

            <div class="sci-modal-grid">
                <div class="sci-modal-item">
                    <label>Status</label>
                    <span><asp:Literal ID="litDetailStatus" runat="server"></asp:Literal></span>
                </div>
                <div class="sci-modal-item">
                    <label>Title / Role</label>
                    <span><asp:Literal ID="litDetailTitle" runat="server"></asp:Literal></span>
                </div>
                <div class="sci-modal-item">
                    <label>Institution</label>
                    <span><asp:Literal ID="litDetailInstitution" runat="server"></asp:Literal></span>
                </div>
                <div class="sci-modal-item">
                    <label>Location</label>
                    <span><asp:Literal ID="litDetailLocation" runat="server"></asp:Literal></span>
                </div>
                <div class="sci-modal-item">
                    <label>Experience</label>
                    <span><asp:Literal ID="litDetailExperience" runat="server"></asp:Literal></span>
                </div>
            </div>

            <div class="sci-modal-bio-box">
                <label>Biography & Research Background</label>
                <div class="sci-modal-bio-txt"><asp:Literal ID="litDetailBio" runat="server"></asp:Literal></div>
            </div>

            <asp:Button ID="btnCloseDetailsModal" runat="server" Text="Close" CssClass="modal-btn-close" OnClick="btnCloseDetailsModal_Click" />
        </div>
    </asp:Panel>

    <!-- Top KPI Summary Card (Above Search Bar) -->
    <div class="sm-metrics-row">
        <div class="sm-stat-card">
            <div class="sm-stat-icon">
                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M10 2v7.31a2 2 0 0 1-.37 1.17l-6.17 9.83A2 2 0 0 0 5.14 23h13.72a2 2 0 0 0 1.68-2.69l-6.17-9.83A2 2 0 0 1 14 9.31V2"/><path d="M8.5 2h7"/></svg>
            </div>
            <div>
                <div class="sm-stat-label">Active Researchers</div>
                <div class="sm-stat-num"><asp:Literal ID="litActiveResearchers" runat="server">0</asp:Literal></div>
            </div>
        </div>
    </div>

    <!-- Search Bar (Below Summary Card) -->
    <div class="sm-toolbar">
        <div class="sm-search-wrap">
            <svg class="sm-search-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>
            <asp:TextBox ID="txtSearchSci" runat="server" CssClass="sm-search-input" placeholder="Search by name, focus, or lab ID..." AutoPostBack="true" OnTextChanged="txtSearchSci_TextChanged"></asp:TextBox>
        </div>
    </div>

    <!-- Table -->
    <div class="sm-table-card">
        <div class="sm-table-scroll-wrap">
            <table class="sm-table">
                <thead>
                    <tr>
                        <th>NAME</th>
                        <th>RESEARCH FOCUS</th>
                        <th>LABORATORY</th>
                        <th>STATUS</th>
                        <th>ACTIONS</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptScientistsTable" runat="server" OnItemCommand="rptScientistsTable_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td>
                                    <div class="sci-col-wrap">
                                        <%# GetScientistAvatarMarkup(Eval("ImageUrl"), Eval("AvatarInitials"), Eval("FullName")) %>
                                        <span class="sci-name-primary"><%# Eval("FullName") %></span>
                                    </div>
                                </td>
                                <td><%# Eval("ResearchFocus") %></td>
                                <td><span class="lab-code-pill"><%# Eval("LaboratoryCode") %></span></td>
                                <td>
                                    <span class='sci-status-pill <%# Eval("Status").ToString() == "Active" ? "status-active-sci" : "status-leave-sci" %>'>
                                        <%# Eval("Status") %>
                                    </span>
                                </td>
                                <td>
                                    <asp:LinkButton ID="btnViewSci" runat="server" CommandName="ViewProfile" CommandArgument='<%# Eval("ScientistId") %>' 
                                        Text="Profile" CssClass="btn-view-sci"></asp:LinkButton>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
    </div>
</asp:Content>
