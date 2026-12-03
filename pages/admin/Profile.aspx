<%@ Page Title="Admin Profile - PharmaLink" Language="C#" MasterPageFile="~/layout/Admin.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="Clinical_trials.pages.admin.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .ap-header { margin-bottom: 28px; }
        .ap-title { font-size: 34px; font-weight: 800; color: #111827; letter-spacing: -0.5px; margin-bottom: 6px; }
        .ap-sub { font-size: 14px; color: #6B7280; }
        
        .ap-card { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 12px; padding: 32px; margin-bottom: 28px; }
        .ap-card-header-row { display: flex; justify-content: space-between; align-items: center; margin-bottom: 28px; }
        .ap-card-title { font-size: 20px; font-weight: 800; color: #111827; }
        .btn-edit-details { background: #064E3B; color: #34D399; border: none; padding: 10px 20px; border-radius: 6px; font-size: 13px; font-weight: 700; cursor: pointer; display: inline-flex; align-items: center; gap: 8px; }
        .btn-edit-details:hover { opacity: 0.9; }
        
        .admin-info-layout { display: flex; gap: 32px; align-items: flex-start; }
        .admin-photo-box { width: 120px; height: 120px; border-radius: 10px; background: #E5E7EB; display: flex; align-items: center; justify-content: center; font-size: 40px; font-weight: 800; color: #374151; flex-shrink: 0; }
        .admin-fields-grid { flex: 1; display: grid; grid-template-columns: 1fr 1fr; gap: 24px; }
        
        .ap-field-label { font-size: 11px; font-weight: 700; color: #6B7280; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 4px; }
        .ap-field-val { font-size: 16px; font-weight: 700; color: #111827; }
        .emp-id-badge { background: #F3F4F6; color: #374151; padding: 3px 10px; border-radius: 4px; font-family: monospace; font-size: 13px; font-weight: 700; display: inline-block; }
        
        /* Scope & Stats */
        .scope-stats-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 24px; }
        .scope-card { background: #F9FAFB; border: 1px solid #E5E7EB; border-radius: 10px; padding: 24px; display: flex; align-items: center; gap: 18px; }
        .scope-icon-box { width: 48px; height: 48px; border-radius: 8px; background: #EEF2FF; color: #4F46E5; display: flex; align-items: center; justify-content: center; }
        .scope-icon-box.purple { background: #F5F3FF; color: #7C3AED; }
        .scope-icon-box.grey { background: #F3F4F6; color: #374151; }
        .scope-label { font-size: 11px; font-weight: 700; color: #6B7280; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 4px; }
        .scope-num { font-size: 28px; font-weight: 800; color: #111827; }
        .scope-text-large { font-size: 18px; font-weight: 800; color: #111827; }
        
        /* Edit Mode & Form Styling */
        .form-group { margin-bottom: 18px; }
        .form-label { display: block; font-size: 13px; font-weight: 600; color: #374151; margin-bottom: 6px; }
        .form-control-asp { 
            width: 100%; 
            height: 44px; 
            padding: 0 14px; 
            border: 1px solid #D1D5DB; 
            border-radius: 8px; 
            font-size: 14px; 
            color: #111827; 
            background-color: #F9FAFB; 
            transition: all 0.2s; 
            outline: none; 
            box-sizing: border-box; 
        }
        .form-control-asp:focus { 
            border-color: #064E3B; 
            background-color: #FFFFFF; 
            box-shadow: 0 0 0 3px rgba(52, 211, 153, 0.25); 
        }
        .form-control-asp.input-error { 
            border-color: #DC2626; 
            background-color: #FEF2F2; 
        }
        .btn-auth-primary { 
            height: 44px; 
            background: #064E3B; 
            color: #34D399; 
            border: none; 
            border-radius: 8px; 
            font-size: 14px; 
            font-weight: 700; 
            padding: 0 28px; 
            cursor: pointer; 
            transition: all 0.2s; 
            display: inline-flex; 
            align-items: center; 
            justify-content: center; 
            gap: 8px; 
        }
        .btn-auth-primary:hover { 
            opacity: 0.92; 
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .alert-box-success { 
            background: #ECFDF5; 
            border: 1px solid #A7F3D0; 
            color: #065F46; 
            padding: 12px 16px; 
            border-radius: 8px; 
            font-size: 13px; 
            font-weight: 600; 
            margin-bottom: 20px; 
            display: block; 
        }
        .alert-box-error { 
            background: #FEF2F2; 
            border: 1px solid #FCA5A5; 
            color: #991B1B; 
            padding: 12px 16px; 
            border-radius: 8px; 
            font-size: 13px; 
            font-weight: 600; 
            margin-bottom: 20px; 
            display: block; 
        }
        .field-validation-error { 
            color: #DC2626; 
            font-size: 12px; 
            font-weight: 600; 
            margin-top: 5px; 
            display: block; 
        }
        
        @media (max-width: 900px) {
            .admin-info-layout { flex-direction: column; }
            .scope-stats-grid { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Header -->
    <div class="ap-header">
        <h1 class="ap-title">Admin Profile</h1>
        <p class="ap-sub">Manage your personal information and administrative settings.</p>
    </div>

    <!-- Personal Information Card -->
    <div class="ap-card">
        <div class="ap-card-header-row">
            <h2 class="ap-card-title">Personal Information</h2>
            <asp:LinkButton ID="btnToggleAdminEdit" runat="server" CssClass="btn-edit-details" OnClick="btnToggleAdminEdit_Click">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 20h9"></path><path d="M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"></path></svg>
                <span><asp:Literal ID="litEditBtnLabel" runat="server" Text="Edit Details"></asp:Literal></span>
            </asp:LinkButton>
        </div>

        <asp:Label ID="lblAdminSaveSuccess" runat="server" CssClass="alert-box-success" Visible="false"></asp:Label>
        <asp:Label ID="lblAdminSaveError" runat="server" CssClass="alert-box-error" Visible="false"></asp:Label>

        <!-- View Mode -->
        <asp:Panel ID="pnlAdminView" runat="server">
            <div class="admin-info-layout">
                <div class="admin-photo-box">
                    <asp:Literal ID="litAdminAvatarInitials" runat="server" Text="JV"></asp:Literal>
                </div>
                <div class="admin-fields-grid">
                    <div>
                        <div class="ap-field-label">Full Name</div>
                        <div class="ap-field-val"><asp:Literal ID="litAdminFullName" runat="server" Text="Dr. Jordan Vance"></asp:Literal></div>
                    </div>
                    <div>
                        <div class="ap-field-label">Role</div>
                        <div class="ap-field-val"><asp:Literal ID="litAdminRole" runat="server" Text="Chief of Clinical Operations"></asp:Literal></div>
                    </div>
                    <div>
                        <div class="ap-field-label">Email</div>
                        <div class="ap-field-val"><asp:Literal ID="litAdminEmail" runat="server" Text="admin@pharmalink.com"></asp:Literal></div>
                    </div>
                    <div>
                        <div class="ap-field-label">Phone</div>
                        <div class="ap-field-val"><asp:Literal ID="litAdminPhone" runat="server" Text="+1 (555) 010-4422"></asp:Literal></div>
                    </div>
                    <div>
                        <div class="ap-field-label">Department</div>
                        <div class="ap-field-val"><asp:Literal ID="litAdminDept" runat="server" Text="Clinical Oversight"></asp:Literal></div>
                    </div>
                    <div>
                        <div class="ap-field-label">Employee ID</div>
                        <div><span class="emp-id-badge"><asp:Literal ID="litAdminEmpId" runat="server" Text="AD-9842"></asp:Literal></span></div>
                    </div>
                </div>
            </div>
        </asp:Panel>

        <!-- Edit Mode (Pure C# Server-Side Validation) -->
        <asp:Panel ID="pnlAdminEdit" runat="server" Visible="false">
            <div class="admin-fields-grid" style="margin-bottom:20px;">
                <div class="form-group">
                    <label class="form-label">Full Name</label>
                    <asp:TextBox ID="txtEditAdminName" runat="server" CssClass="form-control-asp no-icon" placeholder="Full name"></asp:TextBox>
                    <asp:Label ID="lblAdminNameErr" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
                </div>
                <div class="form-group">
                    <label class="form-label">Role / Title</label>
                    <asp:TextBox ID="txtEditAdminRole" runat="server" CssClass="form-control-asp no-icon" placeholder="e.g. Chief of Clinical Operations"></asp:TextBox>
                    <asp:Label ID="lblAdminRoleErr" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
                </div>
                <div class="form-group">
                    <label class="form-label">Email Address</label>
                    <asp:TextBox ID="txtEditAdminEmail" runat="server" CssClass="form-control-asp no-icon" placeholder="admin@pharmalink.com"></asp:TextBox>
                    <asp:Label ID="lblAdminEmailErr" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
                </div>
                <div class="form-group">
                    <label class="form-label">Phone Number</label>
                    <asp:TextBox ID="txtEditAdminPhone" runat="server" CssClass="form-control-asp no-icon" placeholder="+1 (555) 000-0000"></asp:TextBox>
                    <asp:Label ID="lblAdminPhoneErr" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
                </div>
                <div class="form-group" style="grid-column: span 2;">
                    <label class="form-label">Department</label>
                    <asp:TextBox ID="txtEditAdminDept" runat="server" CssClass="form-control-asp no-icon" placeholder="Clinical Oversight"></asp:TextBox>
                    <asp:Label ID="lblAdminDeptErr" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
                </div>
            </div>
            <div style="display: flex; gap: 12px; margin-top: 16px; padding-top: 16px; border-top: 1px solid #E5E7EB;">
                <asp:Button ID="btnSaveAdminProfile" runat="server" Text="Save Details" CssClass="btn-auth-primary" OnClick="btnSaveAdminProfile_Click" />
            </div>
        </asp:Panel>
    </div>

    <!-- Administrative Scope & Stats -->
    <div class="ap-card">
        <h2 class="ap-card-title" style="margin-bottom:24px;">Administrative Scope &amp; Stats</h2>

        <div class="scope-stats-grid">
            <div class="scope-card">
                <div class="scope-icon-box">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle></svg>
                </div>
                <div>
                    <div class="scope-label">Managed Users</div>
                    <div class="scope-num"><asp:Literal ID="litManagedUsersCount" runat="server" Text="0"></asp:Literal></div>
                </div>
            </div>

            <div class="scope-card">
                <div class="scope-icon-box purple">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M10 2v7.31a2 2 0 0 1-.37 1.17l-6.17 9.83A2 2 0 0 0 5.14 23h13.72a2 2 0 0 0 1.68-2.69l-6.17-9.83A2 2 0 0 1 14 9.31V2"/><path d="M8.5 2h7"/></svg>
                </div>
                <div>
                    <div class="scope-label">Active Trials Overseen</div>
                    <div class="scope-num"><asp:Literal ID="litActiveTrialsCount" runat="server" Text="0"></asp:Literal></div>
                </div>
            </div>

            <div class="scope-card">
                <div class="scope-icon-box grey">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path></svg>
                </div>
                <div>
                    <div class="scope-label">Access Level</div>
                    <div class="scope-text-large"><asp:Literal ID="litAccessLevel" runat="server" Text="Global Administrator"></asp:Literal></div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
