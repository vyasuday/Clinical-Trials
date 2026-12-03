<%@ Page Title="Doctor Management - PharmaLink" Language="C#" MasterPageFile="~/layout/Admin.Master" AutoEventWireup="true" CodeBehind="DoctorManagement.aspx.cs" Inherits="Clinical_trials.pages.admin.DoctorManagement" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .dm-header-row { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 28px; }
        .dm-title { font-size: 34px; font-weight: 800; color: #111827; letter-spacing: -0.5px; margin-bottom: 6px; }
        .dm-sub { font-size: 14px; color: #6B7280; }
        .btn-add-doc {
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
        .btn-add-doc:hover, .btn-add-doc:focus, .btn-add-doc:active {
            background: #1F2937;
            border: none !important;
            outline: none !important;
            box-shadow: none !important;
            color: #FFFFFF !important;
            text-decoration: none !important;
        }
        
        .dm-metrics-row { display: grid; grid-template-columns: 1fr 1fr; gap: 24px; margin-bottom: 32px; max-width: 800px; }
        .dm-metric-card { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 10px; padding: 24px 28px; position: relative; }
        .dm-metric-label { font-size: 11px; font-weight: 700; color: #6B7280; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 8px; }
        .dm-metric-num { font-size: 36px; font-weight: 800; color: #111827; }
        .dm-metric-icon { position: absolute; top: 24px; right: 28px; width: 22px; height: 22px; color: #9CA3AF; }
        
        .dm-toolbar { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 8px; padding: 14px 18px; display: flex; gap: 14px; align-items: center; margin-bottom: 24px; }
        .dm-search-wrap { flex: 1; position: relative; display: flex; align-items: center; }
        .dm-search-icon { position: absolute; left: 14px; color: #9CA3AF; width: 18px; height: 18px; }
        .dm-search-input { width: 100%; height: 40px; border: 1px solid #D1D5DB; border-radius: 6px; padding: 0 14px 0 40px; font-size: 14px; outline: none; }
        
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
        
        .dm-table-card { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 10px; overflow: hidden; margin-bottom: 32px; }
        .dm-table-scroll-wrap {
            max-height: 585px;
            overflow-y: auto;
        }
        .dm-table-scroll-wrap::-webkit-scrollbar {
            width: 6px;
        }
        .dm-table-scroll-wrap::-webkit-scrollbar-track {
            background: #F9FAFB;
        }
        .dm-table-scroll-wrap::-webkit-scrollbar-thumb {
            background: #D1D5DB;
            border-radius: 4px;
        }
        .dm-table-scroll-wrap::-webkit-scrollbar-thumb:hover {
            background: #9CA3AF;
        }
        
        .dm-table { width: 100%; border-collapse: collapse; }
        .dm-table th { 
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
        .dm-table td { padding: 16px 20px; font-size: 14px; color: #111827; border-bottom: 1px solid #F3F4F6; vertical-align: middle; }
        
        .doc-col-wrap { display: flex; align-items: center; gap: 14px; }
        .doc-init-avatar { width: 40px; height: 40px; border-radius: 50%; background: #EEF2FF; color: #4F46E5; display: flex; align-items: center; justify-content: center; font-size: 13px; font-weight: 800; flex-shrink: 0; }
        .doc-name-txt { font-weight: 700; color: #111827; margin-bottom: 2px; }
        .doc-code-txt { font-size: 12px; color: #6B7280; font-family: monospace; }
        
        /* Toggle Switch Button */
        .btn-status-toggle {
            background: none !important;
            border: none !important;
            outline: none !important;
            box-shadow: none !important;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            font-weight: 700;
            text-decoration: none !important;
        }
        .btn-status-toggle:hover, .btn-status-toggle:focus, .btn-status-toggle:active {
            text-decoration: none !important;
            border: none !important;
            outline: none !important;
        }
        .toggle-track {
            width: 36px;
            height: 20px;
            border-radius: 10px;
            background: #E5E7EB;
            position: relative;
            transition: background 0.2s;
        }
        .toggle-knob {
            width: 16px;
            height: 16px;
            border-radius: 50%;
            background: #FFFFFF;
            position: absolute;
            top: 2px;
            left: 2px;
            transition: transform 0.2s;
        }
        .toggle-on .toggle-track { background: #10B981; }
        .toggle-on .toggle-knob { transform: translateX(16px); }
        .toggle-on .toggle-txt { color: #065F46; }
        .toggle-off .toggle-txt { color: #6B7280; }
        .toggle-txt { 
            text-decoration: none !important; 
            border-bottom: none !important; 
            display: inline-block;
        }
        
        .btn-view-doc {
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
        .btn-view-doc:hover, .btn-view-doc:focus, .btn-view-doc:active {
            color: #4F46E5 !important;
            text-decoration: none !important;
            border-bottom: none !important;
        }

        /* Doctor Details Modal Profile & Grid */
        .doc-modal-profile {
            display: flex;
            align-items: center;
            gap: 18px;
            margin-bottom: 24px;
            padding-bottom: 20px;
            border-bottom: 1px solid #F3F4F6;
        }
        .doc-modal-avatar {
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
        .doc-modal-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px 24px;
            margin-bottom: 24px;
            background: #F9FAFB;
            padding: 20px 24px;
            border-radius: 10px;
            border: 1px solid #E5E7EB;
        }
        .doc-modal-item label {
            display: block;
            font-size: 11px;
            font-weight: 700;
            color: #6B7280;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 6px;
        }
        .doc-modal-item span {
            font-size: 14px;
            font-weight: 600;
            color: #111827;
            word-break: break-word;
            line-height: 1.4;
        }
        .doc-modal-bio-box {
            margin-bottom: 12px;
        }
        .doc-modal-bio-box label {
            display: block;
            font-size: 11px;
            font-weight: 700;
            color: #6B7280;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 8px;
        }
        .doc-modal-bio-txt {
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
    <div class="dm-header-row">
        <div>
            <h1 class="dm-title">Doctor Management</h1>
            <p class="dm-sub">Manage clinical staff credentials and consultation availability.</p>
        </div>
        <asp:LinkButton ID="btnToggleAddDoc" runat="server" CssClass="btn-add-doc" OnClick="btnToggleAddDoc_Click">
            <span>+ Add New Doctor</span>
        </asp:LinkButton>
    </div>

    <!-- Add Doctor Modal Panel (Pure C# Server-Side Validation) -->
    <asp:Panel ID="pnlAddDoctor" runat="server" Visible="false" CssClass="modal-popup-overlay">
        <div class="modal-popup-dialog">
            <div class="modal-popup-header">
                <h3 class="modal-popup-title">Add Clinical Doctor</h3>
                <asp:LinkButton ID="btnCloseAddDoc" runat="server" CssClass="modal-popup-close" OnClick="btnToggleAddDoc_Click">&times;</asp:LinkButton>
            </div>
            <div class="modal-form-group">
                <label class="modal-form-label">Full Name</label>
                <asp:TextBox ID="txtNewDocName" runat="server" CssClass="modal-form-input" placeholder="Dr. Sarah Jenkins"></asp:TextBox>
                <asp:Label ID="lblDocNameError" runat="server" CssClass="modal-val-error" Visible="false"></asp:Label>
            </div>
            <div class="modal-form-group">
                <label class="modal-form-label">Specialization</label>
                <asp:TextBox ID="txtNewSpecialization" runat="server" CssClass="modal-form-input" placeholder="Neurology"></asp:TextBox>
                <asp:Label ID="lblSpecError" runat="server" CssClass="modal-val-error" Visible="false"></asp:Label>
            </div>
            <div class="modal-form-group">
                <label class="modal-form-label">Contact Email</label>
                <asp:TextBox ID="txtNewDocEmail" runat="server" CssClass="modal-form-input" placeholder="doctor@pharmalink.com"></asp:TextBox>
                <asp:Label ID="lblDocEmailError" runat="server" CssClass="modal-val-error" Visible="false"></asp:Label>
            </div>
            <div class="modal-form-group">
                <label class="modal-form-label">Contact Phone</label>
                <asp:TextBox ID="txtNewDocPhone" runat="server" CssClass="modal-form-input" placeholder="+1 (555) 019-2834"></asp:TextBox>
                <asp:Label ID="lblDocPhoneError" runat="server" CssClass="modal-val-error" Visible="false"></asp:Label>
            </div>
            <div class="modal-form-group">
                <label class="modal-form-label">Doctor Profile Picture (JPG, PNG)</label>
                <asp:FileUpload ID="fuDoctorImage" runat="server" CssClass="modal-form-input" style="padding: 8px 12px; height: auto;" />
                <asp:Label ID="lblDocImageError" runat="server" CssClass="modal-val-error" Visible="false"></asp:Label>
                <div style="font-size: 11px; color: #6B7280; margin-top: 4px;">Optional. Images will be automatically renamed and saved to images/doctors.</div>
            </div>
            <asp:Label ID="lblAddDocGeneralError" runat="server" CssClass="modal-alert-error" Visible="false"></asp:Label>
            <asp:Button ID="btnSaveNewDoctor" runat="server" Text="Register Doctor" CssClass="modal-btn-primary" OnClick="btnSaveNewDoctor_Click" />
        </div>
    </asp:Panel>

    <!-- Doctor Details Modal Dialog (Centered Screen Popup) -->
    <asp:Panel ID="pnlDoctorDetails" runat="server" Visible="false" CssClass="modal-popup-overlay">
        <div class="modal-popup-dialog">
            <div class="modal-popup-header">
                <h3 class="modal-popup-title">Clinical Expert Details</h3>
                <asp:LinkButton ID="btnCloseDoctorDetails" runat="server" CssClass="modal-popup-close" OnClick="btnCloseDoctorDetails_Click">&times;</asp:LinkButton>
            </div>
            
            <div class="doc-modal-profile">
                <div class="doc-modal-avatar"><asp:Literal ID="litDetailAvatar" runat="server"></asp:Literal></div>
                <div>
                    <h4 style="font-size: 19px; font-weight: 800; color: #111827; margin: 0 0 6px 0;"><asp:Literal ID="litDetailDocName" runat="server"></asp:Literal></h4>
                    <div style="font-size: 13px; color: #6B7280;">
                        <span style="font-family: monospace; font-weight: 700; color: #4F46E5;">ID: <asp:Literal ID="litDetailDocCode" runat="server"></asp:Literal></span>
                        &nbsp;&bull;&nbsp;
                        <asp:Literal ID="litDetailSpecialization" runat="server"></asp:Literal>
                    </div>
                </div>
            </div>

            <div class="doc-modal-grid">
                <div class="doc-modal-item">
                    <label>Status</label>
                    <span><asp:Literal ID="litDetailStatus" runat="server"></asp:Literal></span>
                </div>
                <div class="doc-modal-item">
                    <label>Degrees / Title</label>
                    <span><asp:Literal ID="litDetailDegrees" runat="server"></asp:Literal></span>
                </div>
                <div class="doc-modal-item">
                    <label>Contact Email</label>
                    <span><asp:Literal ID="litDetailEmail" runat="server"></asp:Literal></span>
                </div>
                <div class="doc-modal-item">
                    <label>Contact Phone</label>
                    <span><asp:Literal ID="litDetailPhone" runat="server"></asp:Literal></span>
                </div>
                <div class="doc-modal-item">
                    <label>Hospital Affiliation</label>
                    <span><asp:Literal ID="litDetailHospital" runat="server"></asp:Literal></span>
                </div>
                <div class="doc-modal-item">
                    <label>Location</label>
                    <span><asp:Literal ID="litDetailLocation" runat="server"></asp:Literal></span>
                </div>
            </div>

            <div class="doc-modal-bio-box">
                <label>Clinical Biography & Qualifications</label>
                <div class="doc-modal-bio-txt"><asp:Literal ID="litDetailBio" runat="server"></asp:Literal></div>
            </div>

            <asp:Button ID="btnCloseDetailsModal" runat="server" Text="Close" CssClass="modal-btn-close" OnClick="btnCloseDoctorDetails_Click" />
        </div>
    </asp:Panel>

    <!-- Top KPI Row -->
    <div class="dm-metrics-row">
        <div class="dm-metric-card">
            <svg class="dm-metric-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle></svg>
            <div class="dm-metric-label">Total Doctors</div>
            <div class="dm-metric-num"><asp:Literal ID="litTotalDoctorsCount" runat="server">0</asp:Literal></div>
        </div>
        <div class="dm-metric-card">
            <svg class="dm-metric-icon" style="color:#10B981;" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"></circle><path d="m9 12 2 2 4-4"></path></svg>
            <div class="dm-metric-label">Currently Available</div>
            <div class="dm-metric-num" style="color:#10B981;"><asp:Literal ID="litAvailDoctorsCount" runat="server">0</asp:Literal></div>
        </div>
    </div>

    <!-- Toolbar -->
    <div class="dm-toolbar">
        <div class="dm-search-wrap">
            <svg class="dm-search-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>
            <asp:TextBox ID="txtSearchDoc" runat="server" CssClass="dm-search-input" placeholder="Search by name, specialization, or ID..." AutoPostBack="true" OnTextChanged="txtSearchDoc_TextChanged"></asp:TextBox>
        </div>
    </div>

    <!-- Doctors Table -->
    <div class="dm-table-card">
        <div class="dm-table-scroll-wrap">
            <table class="dm-table">
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Specialization</th>
                        <th>Contact</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptDoctorsTable" runat="server" OnItemCommand="rptDoctorsTable_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td>
                                    <div class="doc-col-wrap">
                                        <%# GetDoctorAvatarMarkup(Eval("ImageUrl"), Eval("AvatarInitials"), Eval("FullName")) %>
                                        <div>
                                            <div class="doc-name-txt"><%# Eval("FullName") %></div>
                                            <div class="doc-code-txt">ID: <%# Eval("DoctorCode") %></div>
                                        </div>
                                    </div>
                                </td>
                                <td><%# Eval("Specialization") %></td>
                                <td>
                                    <div><%# Eval("ContactEmail") %></div>
                                    <div style="font-size:12px; color:#6B7280;"><%# Eval("ContactPhone") %></div>
                                </td>
                                <td>
                                    <asp:LinkButton ID="btnToggleStatus" runat="server" CommandName="ToggleAvailability" CommandArgument='<%# Eval("DoctorId") %>' 
                                        CssClass='<%# "btn-status-toggle " + (Convert.ToBoolean(Eval("IsAvailable")) ? "toggle-on" : "toggle-off") %>'>
                                        <div class="toggle-track">
                                            <div class="toggle-knob"></div>
                                        </div>
                                        <span class="toggle-txt"><%# Convert.ToBoolean(Eval("IsAvailable")) ? "Available" : "Unavailable" %></span>
                                    </asp:LinkButton>
                                </td>
                                <td>
                                    <asp:LinkButton ID="btnViewDoc" runat="server" CommandName="ViewDetails" CommandArgument='<%# Eval("DoctorId") %>' 
                                        Text="View" CssClass="btn-view-doc"></asp:LinkButton>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
    </div>
</asp:Content>
