<%@ Page Title="Laboratory Management - PharmaLink" Language="C#" MasterPageFile="~/layout/Admin.Master" AutoEventWireup="true" CodeBehind="LaboratoryManagement.aspx.cs" Inherits="Clinical_trials.pages.admin.LaboratoryManagement" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .lm-header-row { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 28px; }
        .lm-title { font-size: 34px; font-weight: 800; color: #111827; letter-spacing: -0.5px; margin-bottom: 6px; }
        .lm-sub { font-size: 14px; color: #6B7280; }
        .btn-add-lab {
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
        .btn-add-lab:hover, .btn-add-lab:focus, .btn-add-lab:active {
            background: #1F2937;
            border: none !important;
            outline: none !important;
            box-shadow: none !important;
            color: #FFFFFF !important;
            text-decoration: none !important;
        }
        
        .lm-metrics-row { margin-bottom: 24px; max-width: 400px; }
        .lm-stat-card { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 10px; padding: 24px; display: flex; align-items: center; gap: 18px; }
        .lm-stat-icon { width: 48px; height: 48px; border-radius: 10px; background: #EEF2FF; color: #4F46E5; display: flex; align-items: center; justify-content: center; }
        .lm-stat-label { font-size: 11px; font-weight: 700; color: #6B7280; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 4px; }
        .lm-stat-num { font-size: 36px; font-weight: 800; color: #111827; }
        
        .lm-toolbar { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 8px; padding: 14px 18px; display: flex; gap: 14px; align-items: center; margin-bottom: 24px; }
        .lm-search-wrap { flex: 1; position: relative; display: flex; align-items: center; }
        .lm-search-icon { position: absolute; left: 14px; color: #9CA3AF; width: 18px; height: 18px; }
        .lm-search-input { width: 100%; height: 40px; border: 1px solid #D1D5DB; border-radius: 6px; padding: 0 14px 0 40px; font-size: 14px; outline: none; }
        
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
            color: #6B7280 !important;
            cursor: pointer;
            text-decoration: none !important;
            font-size: 18px;
            line-height: 1;
            transition: background 0.15s, color 0.15s;
        }
        .modal-popup-close:hover {
            background: #E5E7EB !important;
            color: #111827 !important;
        }
        .modal-form-group {
            margin-bottom: 16px;
        }
        .modal-form-label {
            display: block;
            font-size: 13px;
            font-weight: 700;
            color: #374151;
            margin-bottom: 6px;
        }
        .modal-form-input {
            width: 100%;
            height: 42px;
            border: 1px solid #D1D5DB;
            border-radius: 8px;
            padding: 0 14px;
            font-size: 14px;
            color: #111827;
            background: #FFFFFF;
            outline: none;
            box-sizing: border-box;
            transition: border-color 0.15s;
        }
        .modal-form-input:focus {
            border-color: #2563EB;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }
        .modal-form-textarea {
            width: 100%;
            height: 90px;
            border: 1px solid #D1D5DB;
            border-radius: 8px;
            padding: 10px 14px;
            font-size: 14px;
            color: #111827;
            background: #FFFFFF;
            outline: none;
            box-sizing: border-box;
            resize: vertical;
        }
        .modal-form-textarea:focus {
            border-color: #2563EB;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }
        .modal-val-error {
            color: #DC2626;
            font-size: 12px;
            font-weight: 600;
            margin-top: 4px;
            display: block;
        }
        .modal-alert-error {
            background: #FEF2F2;
            border: 1px solid #F87171;
            color: #B91C1C;
            padding: 10px 14px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 500;
            margin-bottom: 16px;
            display: block;
        }
        .modal-btn-primary {
            background: #000000;
            color: #FFFFFF;
            border: none !important;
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
        
        .lm-table-card { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 10px; overflow: hidden; margin-bottom: 32px; }
        .lm-table-scroll-wrap {
            max-height: 585px;
            overflow-y: auto;
        }
        .lm-table-scroll-wrap::-webkit-scrollbar {
            width: 6px;
        }
        .lm-table-scroll-wrap::-webkit-scrollbar-track {
            background: #F9FAFB;
        }
        .lm-table-scroll-wrap::-webkit-scrollbar-thumb {
            background: #D1D5DB;
            border-radius: 4px;
        }
        .lm-table-scroll-wrap::-webkit-scrollbar-thumb:hover {
            background: #9CA3AF;
        }
        
        .lm-table { width: 100%; border-collapse: collapse; }
        .lm-table th { 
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
        .lm-table td { padding: 16px 20px; font-size: 14px; color: #111827; border-bottom: 1px solid #F3F4F6; vertical-align: middle; }
        
        .lab-col-wrap { display: flex; align-items: center; gap: 14px; }
        .lab-thumb-img {
            width: 44px;
            height: 44px;
            border-radius: 8px;
            object-fit: cover;
            border: 1px solid #E5E7EB;
            background: #F3F4F6;
        }
        .lab-thumb-avatar { 
            width: 44px; 
            height: 44px; 
            border-radius: 8px; 
            background: #EEF2FF; 
            color: #4F46E5; 
            font-weight: 800; 
            font-size: 14px; 
            display: flex; 
            align-items: center; 
            justify-content: center; 
            flex-shrink: 0; 
            letter-spacing: 0.5px;
        }
        .lab-name-primary { font-weight: 700; color: #111827; font-size: 14px; }
        .safety-badge {
            display: inline-block;
            background: #FEF3C7;
            color: #B45309;
            font-size: 12px;
            font-weight: 700;
            padding: 3px 10px;
            border-radius: 12px;
        }
        
        .btn-view-profile {
            background: #F3F4F6;
            color: #374151;
            border: 1px solid #E5E7EB;
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none !important;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            transition: all 0.15s ease;
        }
        .btn-view-profile:hover {
            background: #E5E7EB;
            color: #111827;
        }
        
        /* Modal Profile Display */
        .lab-modal-profile { display: flex; align-items: center; gap: 18px; margin-bottom: 24px; padding-bottom: 20px; border-bottom: 1px solid #F3F4F6; }
        .lab-modal-avatar { 
            width: 64px; 
            height: 64px; 
            border-radius: 10px; 
            background: #EEF2FF; 
            color: #4F46E5; 
            font-size: 22px; 
            font-weight: 800; 
            display: flex; 
            align-items: center; 
            justify-content: center;
            overflow: hidden;
            border: 1px solid #E5E7EB;
        }
        .lab-modal-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .lab-modal-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 14px; margin-bottom: 20px; }
        .lab-modal-item { background: #F9FAFB; border: 1px solid #F3F4F6; border-radius: 8px; padding: 12px 14px; }
        .lab-modal-item label { display: block; font-size: 11px; font-weight: 700; color: #6B7280; text-transform: uppercase; margin-bottom: 4px; }
        .lab-modal-item span { font-size: 13px; font-weight: 600; color: #111827; }
        .lab-modal-desc-box { background: #F9FAFB; border: 1px solid #F3F4F6; border-radius: 8px; padding: 14px; margin-top: 14px; }
        .lab-modal-desc-box label { display: block; font-size: 11px; font-weight: 700; color: #6B7280; text-transform: uppercase; margin-bottom: 6px; }
        .lab-modal-desc-txt { font-size: 13px; line-height: 1.6; color: #374151; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Header -->
    <div class="lm-header-row">
        <div>
            <h1 class="lm-title">Laboratory Management</h1>
            <div class="lm-sub">Oversee bio-safety facilities, clinical laboratories, and research equipment.</div>
        </div>
        <div>
            <asp:LinkButton ID="btnToggleAddLab" runat="server" CssClass="btn-add-lab" OnClick="btnToggleAddLab_Click">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
                <span>Add Laboratory</span>
            </asp:LinkButton>
        </div>
    </div>

    <!-- Add Laboratory Modal Dialog (Centered Screen Popup) -->
    <asp:Panel ID="pnlAddLab" runat="server" Visible="false" CssClass="modal-popup-overlay">
        <div class="modal-popup-dialog">
            <div class="modal-popup-header">
                <h3 class="modal-popup-title">Add Laboratory Facility</h3>
                <asp:LinkButton ID="btnCloseAddLab" runat="server" CssClass="modal-popup-close" OnClick="btnCloseAddLab_Click">&times;</asp:LinkButton>
            </div>
            
            <div class="modal-form-group">
                <label class="modal-form-label">Laboratory Name</label>
                <asp:TextBox ID="txtNewLabName" runat="server" CssClass="modal-form-input" placeholder="e.g. Helix Research Lab"></asp:TextBox>
                <asp:Label ID="lblLabNameError" runat="server" CssClass="modal-val-error" Visible="false"></asp:Label>
            </div>
            <div class="modal-form-group">
                <label class="modal-form-label">Safety Level</label>
                <asp:TextBox ID="txtNewSafetyLevel" runat="server" CssClass="modal-form-input" placeholder="e.g. Level 4 Bio-Safety Facility"></asp:TextBox>
                <asp:Label ID="lblSafetyLevelError" runat="server" CssClass="modal-val-error" Visible="false"></asp:Label>
            </div>
            <div class="modal-form-group">
                <label class="modal-form-label">Location</label>
                <asp:TextBox ID="txtNewLocation" runat="server" CssClass="modal-form-input" placeholder="e.g. Cambridge, MA"></asp:TextBox>
                <asp:Label ID="lblLocationError" runat="server" CssClass="modal-val-error" Visible="false"></asp:Label>
            </div>
            <div class="modal-form-group">
                <label class="modal-form-label">Affiliations (comma or semicolon separated)</label>
                <asp:TextBox ID="txtNewAffiliations" runat="server" CssClass="modal-form-input" placeholder="e.g. Global Health Institute, National Biotech Consortium"></asp:TextBox>
            </div>
            <div class="modal-form-group">
                <label class="modal-form-label">Laboratory Photo (JPG, PNG, WEBP)</label>
                <asp:FileUpload ID="fuLabImage" runat="server" CssClass="modal-form-input" style="padding: 8px 12px; height: auto;" />
                <asp:Label ID="lblLabImageError" runat="server" CssClass="modal-val-error" Visible="false"></asp:Label>
                <div style="font-size: 11px; color: #6B7280; margin-top: 4px;">Optional. Files will be uniquely renamed and saved to images/laboratories.</div>
            </div>
            <div class="modal-form-group">
                <label class="modal-form-label">Description & Capabilities</label>
                <asp:TextBox ID="txtNewDescription" runat="server" TextMode="MultiLine" CssClass="modal-form-textarea" placeholder="Describe the facility equipment, cryogenic storage, clinical research focus..."></asp:TextBox>
            </div>
            <asp:Label ID="lblAddLabGeneralError" runat="server" CssClass="modal-alert-error" Visible="false"></asp:Label>
            <asp:Button ID="btnSaveNewLab" runat="server" Text="Save Laboratory" CssClass="modal-btn-primary" OnClick="btnSaveNewLab_Click" />
        </div>
    </asp:Panel>

    <!-- Laboratory Details Modal Dialog (Centered Screen Popup) -->
    <asp:Panel ID="pnlLabDetails" runat="server" Visible="false" CssClass="modal-popup-overlay">
        <div class="modal-popup-dialog">
            <div class="modal-popup-header">
                <h3 class="modal-popup-title">Laboratory Facility Details</h3>
                <asp:LinkButton ID="btnCloseLabDetails" runat="server" CssClass="modal-popup-close" OnClick="btnCloseLabDetails_Click">&times;</asp:LinkButton>
            </div>
            
            <div class="lab-modal-profile">
                <div class="lab-modal-avatar"><asp:Literal ID="litDetailAvatar" runat="server"></asp:Literal></div>
                <div>
                    <h4 style="font-size: 19px; font-weight: 800; color: #111827; margin: 0 0 6px 0;"><asp:Literal ID="litDetailLabName" runat="server"></asp:Literal></h4>
                    <div style="font-size: 13px; color: #6B7280;">
                        <span class="safety-badge"><asp:Literal ID="litDetailSafetyLevel" runat="server"></asp:Literal></span>
                        &nbsp;&bull;&nbsp;
                        <asp:Literal ID="litDetailLocation" runat="server"></asp:Literal>
                    </div>
                </div>
            </div>

            <div class="lab-modal-grid">
                <div class="lab-modal-item">
                    <label>Facility ID</label>
                    <span>#<asp:Literal ID="litDetailLabId" runat="server"></asp:Literal></span>
                </div>
                <div class="lab-modal-item">
                    <label>Location</label>
                    <span><asp:Literal ID="litDetailLocationGrid" runat="server"></asp:Literal></span>
                </div>
                <div class="lab-modal-item" style="grid-column: span 2;">
                    <label>Affiliations</label>
                    <span><asp:Literal ID="litDetailAffiliations" runat="server"></asp:Literal></span>
                </div>
            </div>

            <div class="lab-modal-desc-box">
                <label>Facility Overview & Equipment</label>
                <div class="lab-modal-desc-txt"><asp:Literal ID="litDetailDesc" runat="server"></asp:Literal></div>
            </div>

            <asp:Button ID="btnCloseDetailsModal" runat="server" Text="Close" CssClass="modal-btn-close" OnClick="btnCloseDetailsModal_Click" />
        </div>
    </asp:Panel>

    <!-- Top KPI Summary Card (Above Search Bar) -->
    <div class="lm-metrics-row">
        <div class="lm-stat-card">
            <div class="lm-stat-icon">
                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M19 14c1.49-1.46 3-3.21 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.76 0-3 .5-4.5 2-1.5-1.5-2.74-2-4.5-2A5.5 5.5 0 0 0 2 8.5c0 2.3 1.5 4.05 3 5.5l7 7Z"></path></svg>
            </div>
            <div>
                <div class="lm-stat-label">Active Research Facilities</div>
                <div class="lm-stat-num"><asp:Literal ID="litTotalLaboratories" runat="server">0</asp:Literal></div>
            </div>
        </div>
    </div>

    <!-- Search Bar (Below Summary Card) -->
    <div class="lm-toolbar">
        <div class="lm-search-wrap">
            <svg class="lm-search-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>
            <asp:TextBox ID="txtSearchLab" runat="server" CssClass="lm-search-input" placeholder="Search by laboratory name, location, or safety level..." AutoPostBack="true" OnTextChanged="txtSearchLab_TextChanged"></asp:TextBox>
        </div>
    </div>

    <!-- Table -->
    <div class="lm-table-card">
        <div class="lm-table-scroll-wrap">
            <table class="lm-table">
                <thead>
                    <tr>
                        <th>LABORATORY NAME</th>
                        <th>SAFETY LEVEL</th>
                        <th>LOCATION</th>
                        <th>AFFILIATIONS</th>
                        <th>ACTIONS</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptLaboratoriesTable" runat="server" OnItemCommand="rptLaboratoriesTable_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td>
                                    <div class="lab-col-wrap">
                                        <%# GetLabThumbnailMarkup(Eval("ImageUrl"), Eval("Name")) %>
                                        <span class="lab-name-primary"><%# Eval("Name") %></span>
                                    </div>
                                </td>
                                <td><span class="safety-badge"><%# Eval("SafetyLevel") %></span></td>
                                <td><%# Eval("Location") %></td>
                                <td><%# Eval("Affiliations") %></td>
                                <td>
                                    <asp:LinkButton ID="btnViewDetails" runat="server" CssClass="btn-view-profile" CommandName="ViewDetails" CommandArgument='<%# Eval("LabId") %>'>
                                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path><circle cx="12" cy="12" r="3"></circle></svg>
                                        <span>View Details</span>
                                    </asp:LinkButton>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
    </div>
</asp:Content>
