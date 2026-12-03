<%@ Page Title="Medicine Management - PharmaLink" Language="C#" MasterPageFile="~/layout/Admin.Master" AutoEventWireup="true" CodeBehind="MedicineManagement.aspx.cs" Inherits="Clinical_trials.pages.admin.MedicineManagement" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .mm-header-row { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 28px; }
        .mm-title { font-size: 34px; font-weight: 800; color: #111827; letter-spacing: -0.5px; margin-bottom: 6px; }
        .mm-sub { font-size: 14px; color: #6B7280; }
        .btn-add-med {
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
            text-decoration: none;
        }
        .btn-add-med:hover, .btn-add-med:focus, .btn-add-med:active {
            background: #1F2937;
            border: none !important;
            outline: none !important;
            box-shadow: none !important;
            color: #FFFFFF;
        }
        
        .btn-table-action-delete {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 34px;
            height: 34px;
            border-radius: 6px;
            background: #FEF2F2;
            border: 1px solid #FECACA;
            cursor: pointer;
            transition: all 0.2s;
            text-decoration: none;
        }
        .btn-table-action-delete:hover {
            background: #FEE2E2;
            border-color: #F87171;
        }
        
        .mm-metrics-row { display: grid; grid-template-columns: 1fr 1fr; gap: 24px; margin-bottom: 28px; max-width: 800px; }
        .mm-metric-card { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 10px; padding: 24px 28px; position: relative; }
        .mm-metric-label { font-size: 11px; font-weight: 700; color: #6B7280; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 8px; }
        .mm-metric-num { font-size: 36px; font-weight: 800; color: #111827; }
        .mm-metric-icon { position: absolute; top: 24px; right: 28px; width: 22px; height: 22px; color: #9CA3AF; }
        
        .mm-search-wrap { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 8px; padding: 12px 16px; margin-bottom: 24px; position: relative; display: flex; align-items: center; }
        .mm-search-icon { position: absolute; left: 16px; color: #9CA3AF; width: 18px; height: 18px; }
        .mm-search-input { width: 100%; border: none; outline: none; padding-left: 36px; font-size: 14px; color: #111827; }
        
        .mm-section-title { font-size: 20px; font-weight: 800; color: #111827; margin: 36px 0 16px 0; }
        
        .mm-table-card { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 10px; overflow: hidden; margin-bottom: 32px; }
        .mm-table-scroll-wrap {
            max-height: 585px;
            overflow-y: auto;
        }
        .mm-table-scroll-wrap::-webkit-scrollbar {
            width: 6px;
        }
        .mm-table-scroll-wrap::-webkit-scrollbar-track {
            background: #F9FAFB;
        }
        .mm-table-scroll-wrap::-webkit-scrollbar-thumb {
            background: #D1D5DB;
            border-radius: 4px;
        }
        .mm-table-scroll-wrap::-webkit-scrollbar-thumb:hover {
            background: #9CA3AF;
        }
        .mm-table { width: 100%; border-collapse: collapse; }
        .mm-table th { 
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
        .mm-table td { padding: 16px 20px; font-size: 14px; color: #111827; border-bottom: 1px solid #F3F4F6; vertical-align: middle; }
        
        .med-name-primary { font-weight: 700; color: #111827; margin-bottom: 2px; }
        .med-cat-sub { font-size: 12px; color: #6B7280; }
        .compound-code { font-family: monospace; font-size: 13px; color: #4B5563; }
        
        .avail-pill { display: inline-flex; align-items: center; gap: 6px; font-size: 12px; font-weight: 700; padding: 4px 10px; border-radius: 12px; }
        .avail-green { background: #ECFDF5; color: #065F46; }
        .avail-yellow { background: #FEF3C7; color: #92400E; }
        .avail-red { background: #FEF2F2; color: #991B1B; }
        .avail-dot { width: 6px; height: 6px; border-radius: 50%; }
        .avail-green .avail-dot { background: #10B981; }
        .avail-yellow .avail-dot { background: #F59E0B; }
        .avail-red .avail-dot { background: #EF4444; }
        
        .btn-action-approve { 
            background: #0D6EFD; 
            color: #FFFFFF; 
            border: none; 
            padding: 7px 16px; 
            border-radius: 6px; 
            font-size: 13px; 
            font-weight: 700; 
            cursor: pointer; 
            margin-right: 8px; 
            transition: background 0.15s;
        }
        .btn-action-approve:hover { background: #0B5ED7; }
        .btn-action-reject { 
            background: #DC2626; 
            color: #FFFFFF; 
            border: none; 
            padding: 7px 16px; 
            border-radius: 6px; 
            font-size: 13px; 
            font-weight: 700; 
            cursor: pointer; 
            transition: background 0.15s;
        }
        .btn-action-reject:hover { background: #B91C1C; }
        
        .status-badge-approved {
            color: #059669;
            font-weight: 700;
            font-size: 13px;
        }
        .status-badge-rejected {
            color: #DC2626;
            font-weight: 700;
            font-size: 13px;
        }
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
            max-width: 820px !important;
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
        .modal-form-grid-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }
        .modal-form-section-title {
            font-size: 14px;
            font-weight: 800;
            color: #111827;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin: 20px 0 12px 0;
            padding-bottom: 6px;
            border-bottom: 1px solid #E5E7EB;
        }
        .modal-form-section-title:first-of-type {
            margin-top: 0;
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
            transition: border-color 0.15s, box-shadow 0.15s;
        }
        .modal-form-textarea {
            width: 100%;
            height: 72px;
            border: 1px solid #D1D5DB;
            border-radius: 8px;
            padding: 10px 14px;
            font-size: 13px;
            color: #111827;
            background: #FFFFFF;
            outline: none;
            box-sizing: border-box;
            resize: vertical;
            font-family: inherit;
            transition: border-color 0.15s, box-shadow 0.15s;
        }
        .modal-form-select {
            width: 100%;
            height: 42px;
            border: 1px solid #D1D5DB;
            border-radius: 8px;
            padding: 0 12px;
            font-size: 14px;
            color: #111827;
            background: #FFFFFF;
            outline: none;
            box-sizing: border-box;
            cursor: pointer;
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
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Header -->
    <div class="mm-header-row">
        <div>
            <h1 class="mm-title">Medicine Management</h1>
            <p class="mm-sub">Configure global formulary and real-time inventory status.</p>
        </div>
        <asp:LinkButton ID="btnToggleAddMed" runat="server" CssClass="btn-add-med" OnClick="btnToggleAddMed_Click">
            <span>+ Add New Medicine</span>
        </asp:LinkButton>
    </div>

    <!-- Add Medicine Modal Panel (Pure C# Server-Side Validation) -->
    <asp:Panel ID="pnlAddMedicine" runat="server" Visible="false" CssClass="modal-popup-overlay">
        <div class="modal-popup-dialog">
            <div class="modal-popup-header">
                <h3 class="modal-popup-title">Add New Compound / Medicine</h3>
                <asp:LinkButton ID="btnCloseAddMed" runat="server" CssClass="modal-popup-close" OnClick="btnToggleAddMed_Click">&times;</asp:LinkButton>
            </div>

            <!-- Basic Identification -->
            <div class="modal-form-section-title">Compound Identification</div>
            <div class="modal-form-grid-2">
                <div class="modal-form-group">
                    <label class="modal-form-label">Compound ID *</label>
                    <asp:TextBox ID="txtNewCompoundId" runat="server" CssClass="modal-form-input" placeholder="e.g. PL-992B"></asp:TextBox>
                    <asp:Label ID="lblCompoundIdError" runat="server" CssClass="modal-val-error" Visible="false"></asp:Label>
                </div>
                <div class="modal-form-group">
                    <label class="modal-form-label">Medicine Name *</label>
                    <asp:TextBox ID="txtNewMedName" runat="server" CssClass="modal-form-input" placeholder="e.g. Atenolol-Beta"></asp:TextBox>
                    <asp:Label ID="lblMedNameError" runat="server" CssClass="modal-val-error" Visible="false"></asp:Label>
                </div>
            </div>

            <div class="modal-form-grid-2">
                <div class="modal-form-group">
                    <label class="modal-form-label">Category *</label>
                    <asp:DropDownList ID="ddlNewCategory" runat="server" CssClass="modal-form-select">
                        <asp:ListItem Value="Small Molecule">Small Molecule</asp:ListItem>
                        <asp:ListItem Value="Monoclonal Antibody">Monoclonal Antibody</asp:ListItem>
                        <asp:ListItem Value="Peptide">Peptide</asp:ListItem>
                        <asp:ListItem Value="Vaccine">Vaccine</asp:ListItem>
                        <asp:ListItem Value="Gene Therapy">Gene Therapy</asp:ListItem>
                        <asp:ListItem Value="Antibiotic">Antibiotic</asp:ListItem>
                        <asp:ListItem Value="Cardiovascular">Cardiovascular</asp:ListItem>
                        <asp:ListItem Value="Analgesic">Analgesic</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="modal-form-group">
                    <label class="modal-form-label">Clinical Phase Status *</label>
                    <asp:DropDownList ID="ddlNewPhaseStatus" runat="server" CssClass="modal-form-select">
                        <asp:ListItem Value="Phase I">Phase I</asp:ListItem>
                        <asp:ListItem Value="Phase II">Phase II</asp:ListItem>
                        <asp:ListItem Value="Phase III">Phase III</asp:ListItem>
                        <asp:ListItem Value="Phase III Approved">Phase III Approved</asp:ListItem>
                        <asp:ListItem Value="Approved">Approved</asp:ListItem>
                        <asp:ListItem Value="In Production">In Production</asp:ListItem>
                        <asp:ListItem Value="Suspended">Suspended</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <div class="modal-form-grid-2">
                <div class="modal-form-group">
                    <label class="modal-form-label">NDC Code</label>
                    <asp:TextBox ID="txtNewNdcCode" runat="server" CssClass="modal-form-input" placeholder="e.g. NDC: 12345-678-90"></asp:TextBox>
                </div>
                <div class="modal-form-group">
                    <label class="modal-form-label">Subtitle / Short Summary</label>
                    <asp:TextBox ID="txtNewSubtitle" runat="server" CssClass="modal-form-input" placeholder="e.g. Targeted beta-blocker for cardiac efficacy."></asp:TextBox>
                </div>
            </div>

            <div class="modal-form-group">
                <label class="modal-form-label">Clinical Overview / Description</label>
                <asp:TextBox ID="txtNewOverviewText" runat="server" TextMode="MultiLine" CssClass="modal-form-textarea" placeholder="Detailed clinical indications, mechanism of action, or trial summary..."></asp:TextBox>
            </div>

            <!-- Dosage & Administration -->
            <div class="modal-form-section-title">Dosage, Administration & Stock</div>
            <div class="modal-form-grid-2">
                <div class="modal-form-group">
                    <label class="modal-form-label">Dosage Form</label>
                    <asp:TextBox ID="txtNewDosageForm" runat="server" CssClass="modal-form-input" placeholder="e.g. Oral Capsule (150mg)"></asp:TextBox>
                </div>
                <div class="modal-form-group">
                    <label class="modal-form-label">Administration Method</label>
                    <asp:TextBox ID="txtNewAdministration" runat="server" CssClass="modal-form-input" placeholder="e.g. Once Daily with Evening Meal"></asp:TextBox>
                </div>
            </div>

            <div class="modal-form-grid-2">
                <div class="modal-form-group">
                    <label class="modal-form-label">Storage Conditions</label>
                    <asp:TextBox ID="txtNewStorage" runat="server" CssClass="modal-form-input" placeholder="e.g. 15°C to 30°C"></asp:TextBox>
                </div>
                <div class="modal-form-group">
                    <label class="modal-form-label">Global Stock Units *</label>
                    <asp:TextBox ID="txtNewStock" runat="server" CssClass="modal-form-input" placeholder="5000"></asp:TextBox>
                    <asp:Label ID="lblStockError" runat="server" CssClass="modal-val-error" Visible="false"></asp:Label>
                </div>
            </div>

            <div class="modal-form-group">
                <label class="modal-form-label">Boxed Warnings</label>
                <asp:TextBox ID="txtNewBoxedWarnings" runat="server" TextMode="MultiLine" CssClass="modal-form-textarea" placeholder="e.g. Risk of respiratory depression when co-administered with CNS depressants."></asp:TextBox>
            </div>

            <!-- Pharmacology & Originating Lab -->
            <div class="modal-form-section-title">Pharmacology & Research Origin</div>
            <div class="modal-form-grid-2">
                <div class="modal-form-group">
                    <label class="modal-form-label">Molecular Weight</label>
                    <asp:TextBox ID="txtNewMolecularWeight" runat="server" CssClass="modal-form-input" placeholder="e.g. 384.5 g/mol"></asp:TextBox>
                </div>
                <div class="modal-form-group">
                    <label class="modal-form-label">Bioavailability</label>
                    <asp:TextBox ID="txtNewBioavailability" runat="server" CssClass="modal-form-input" placeholder="e.g. ~60%"></asp:TextBox>
                </div>
            </div>

            <div class="modal-form-grid-2">
                <div class="modal-form-group">
                    <label class="modal-form-label">Half-Life</label>
                    <asp:TextBox ID="txtNewHalfLife" runat="server" CssClass="modal-form-input" placeholder="e.g. 8.5 hours"></asp:TextBox>
                </div>
                <div class="modal-form-group">
                    <label class="modal-form-label">Metabolism / Elimination</label>
                    <asp:TextBox ID="txtNewMetabolism" runat="server" CssClass="modal-form-input" placeholder="e.g. Hepatic (CYP3A4)"></asp:TextBox>
                </div>
            </div>

            <div class="modal-form-grid-2">
                <div class="modal-form-group">
                    <label class="modal-form-label">Originating Lab Name</label>
                    <asp:TextBox ID="txtNewOriginatingLabName" runat="server" CssClass="modal-form-input" placeholder="e.g. Apex BioPharma Labs"></asp:TextBox>
                </div>
                <div class="modal-form-group">
                    <label class="modal-form-label">Originating Lab Location</label>
                    <asp:TextBox ID="txtNewOriginatingLabLocation" runat="server" CssClass="modal-form-input" placeholder="e.g. Cambridge, MA"></asp:TextBox>
                </div>
            </div>

            <div class="modal-form-group">
                <label class="modal-form-label">Advising Doctor / Specialist</label>
                <asp:TextBox ID="txtNewAdvisingDoctor" runat="server" CssClass="modal-form-input" placeholder="e.g. Dr. Sarah Jenkins"></asp:TextBox>
            </div>

            <asp:Label ID="lblAddMedGeneralError" runat="server" CssClass="modal-alert-error" Visible="false"></asp:Label>
            <asp:Button ID="btnSaveNewMed" runat="server" Text="Save Complete Compound" CssClass="modal-btn-primary" OnClick="btnSaveNewMed_Click" />
        </div>
    </asp:Panel>

    <!-- Top KPI Row -->
    <div class="mm-metrics-row">
        <div class="mm-metric-card">
            <svg class="mm-metric-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="m10.5 20.5 10-10a4.95 4.95 0 1 0-7-7l-10 10a4.95 4.95 0 1 0 7 7Z"/><path d="m8.5 8.5 7 7"/></svg>
            <div class="mm-metric-label">Total Formularies</div>
            <div class="mm-metric-num"><asp:Literal ID="litTotalMedicinesCount" runat="server">0</asp:Literal></div>
        </div>
        <div class="mm-metric-card">
            <svg class="mm-metric-icon" style="color:#10B981;" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"></circle><path d="m9 12 2 2 4-4"></path></svg>
            <div class="mm-metric-label">Available In Stock</div>
            <div class="mm-metric-num" style="color:#10B981;"><asp:Literal ID="litInStockMedicinesCount" runat="server">0</asp:Literal></div>
        </div>
    </div>

    <!-- Search Bar -->
    <div class="mm-search-wrap">
        <svg class="mm-search-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>
        <asp:TextBox ID="txtSearchMed" runat="server" CssClass="mm-search-input" placeholder="Search medicines or compounds..." AutoPostBack="true" OnTextChanged="txtSearchMed_TextChanged"></asp:TextBox>
    </div>

    <!-- Global Formulary Table -->
    <div class="mm-table-card">
        <div class="mm-table-scroll-wrap">
            <table class="mm-table">
                <thead>
                    <tr>
                        <th>Medicine Name</th>
                        <th>Compound ID</th>
                        <th>Global Stock</th>
                        <th>Availability</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptMedicines" runat="server" OnItemCommand="rptMedicines_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td>
                                    <div class="med-name-primary"><%# Eval("Name") %></div>
                                    <div class="med-cat-sub"><%# Eval("Category") %></div>
                                </td>
                                <td><span class="compound-code"><%# Eval("CompoundId") %></span></td>
                                <td><%# Convert.ToInt32(Eval("GlobalStock")).ToString("N0") %> units <%# Convert.ToInt32(Eval("GlobalStock")) > 0 && Convert.ToInt32(Eval("GlobalStock")) < 1000 ? "(Low)" : "" %></td>
                                <td>
                                    <span class='avail-pill <%# GetAvailClass(Eval("Availability").ToString()) %>'>
                                        <span class="avail-dot"></span>
                                        <%# Eval("Availability") %>
                                    </span>
                                </td>
                                <td>
                                    <asp:LinkButton ID="btnDeleteMed" runat="server" CommandName="DeleteMed" CommandArgument='<%# Eval("MedicineId") %>' 
                                        OnClientClick="return confirm('Are you sure you want to remove this compound?');" 
                                        CssClass="btn-table-action-delete" ToolTip="Delete Compound">
                                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#DC2626" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                            <path d="M3 6h18"></path>
                                            <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
                                            <line x1="10" y1="11" x2="10" y2="17"></line>
                                            <line x1="14" y1="11" x2="14" y2="17"></line>
                                        </svg>
                                    </asp:LinkButton>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Requested Medicine Trials Section -->
    <h2 class="mm-section-title">Requested Medicine Trials</h2>

    <div class="mm-table-card">
        <table class="mm-table">
            <thead>
                <tr>
                    <th>Username</th>
                    <th>Medicine Name</th>
                    <th>Global Stock</th>
                    <th>Availability</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptTrialRequests" runat="server" OnItemCommand="rptTrialRequests_ItemCommand">
                    <ItemTemplate>
                        <tr>
                            <td><strong><%# Eval("Username") %></strong></td>
                            <td><%# Eval("MedicineName") %></td>
                            <td><%# Convert.ToInt32(Eval("GlobalStock")).ToString("N0") %> units</td>
                            <td>
                                <span class='avail-pill <%# GetAvailClass(Eval("Availability").ToString()) %>'>
                                    <span class="avail-dot"></span>
                                    <%# Eval("Availability") %>
                                </span>
                            </td>
                            <td>
                                <asp:PlaceHolder ID="phButtons" runat="server" Visible='<%# Eval("Status").ToString() == "Pending" %>'>
                                    <asp:Button ID="btnApprove" runat="server" Text="Approve" CssClass="btn-action-approve" CommandName="Approve" CommandArgument='<%# Eval("RequestId") %>' />
                                    <asp:Button ID="btnReject" runat="server" Text="Reject" CssClass="btn-action-reject" CommandName="Reject" CommandArgument='<%# Eval("RequestId") %>' />
                                </asp:PlaceHolder>
                                <asp:Label ID="lblStatusText" runat="server" Visible='<%# Eval("Status").ToString() != "Pending" %>' 
                                    Text='<%# Eval("Status") %>' 
                                    CssClass='<%# Eval("Status").ToString() == "Approved" ? "status-badge-approved" : "status-badge-rejected" %>'></asp:Label>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
    </div>
</asp:Content>
