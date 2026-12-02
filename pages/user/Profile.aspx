<%@ Page Title="Participant Profile - PharmaLink" Language="C#" MasterPageFile="~/layout/User.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="Clinical_trials.pages.user.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .profile-header-row { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 32px; }
        .profile-title { font-size: 36px; font-weight: 800; color: #111827; letter-spacing: -0.5px; margin-bottom: 6px; }
        .profile-sub { font-size: 14px; color: #6B7280; }
        .btn-edit-profile { background: #FFFFFF; border: 1px solid #D1D5DB; color: #111827; padding: 10px 20px; border-radius: 6px; font-size: 13px; font-weight: 700; cursor: pointer; display: inline-flex; align-items: center; gap: 8px; text-decoration: none; }
        .btn-edit-profile:hover { background: #F9FAFB; }
        
        .profile-card { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 12px; padding: 32px; margin-bottom: 28px; }
        .p-card-header { display: flex; align-items: center; gap: 10px; font-size: 18px; font-weight: 800; color: #111827; border-bottom: 1px solid #E5E7EB; padding-bottom: 16px; margin-bottom: 24px; }

        /* Saved Bookmarks List */
        .bookmark-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 16px;
            margin-top: 14px;
        }
        .bookmark-card {
            background: #F9FAFB;
            border: 1px solid #E5E7EB;
            border-radius: 8px;
            padding: 16px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            transition: all 0.2s;
        }
        .bookmark-card:hover {
            background: #FFFFFF;
            border-color: #D1D5DB;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
        }
        .bm-top {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 8px;
        }
        .bm-code {
            font-family: monospace;
            font-size: 11px;
            color: #6B7280;
            background: #FFFFFF;
            border: 1px solid #E5E7EB;
            padding: 2px 6px;
            border-radius: 4px;
        }
        .bm-name {
            font-size: 16px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 2px;
        }
        .bm-cat {
            font-size: 11px;
            font-weight: 700;
            color: #6B7280;
            text-transform: uppercase;
            margin-bottom: 12px;
        }
        .bm-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-top: 1px solid #E5E7EB;
            padding-top: 12px;
            margin-top: 8px;
        }
        .bm-link {
            font-size: 12px;
            font-weight: 700;
            color: #111827;
            text-decoration: none;
        }
        .bm-link:hover {
            text-decoration: underline;
        }
        .btn-bm-remove {
            background: transparent;
            border: none;
            color: #DC2626;
            cursor: pointer;
            font-size: 12px;
            font-weight: 600;
            padding: 0;
        }
        .btn-bm-remove:hover {
            text-decoration: underline;
        }
        
        .p-user-meta { display: flex; align-items: center; gap: 20px; margin-bottom: 28px; }
        .p-avatar { width: 72px; height: 72px; border-radius: 8px; background: #E5E7EB; display: flex; align-items: center; justify-content: center; font-size: 24px; font-weight: 800; color: #374151; }
        .p-name { font-size: 22px; font-weight: 800; color: #111827; margin-bottom: 4px; }
        .p-role-tag { font-size: 12px; color: #6B7280; font-weight: 600; }
        
        .details-grid-2col { display: grid; grid-template-columns: 1fr 1fr; gap: 24px; margin-bottom: 20px; }
        .detail-field-label { font-size: 11px; font-weight: 700; color: #6B7280; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 4px; }
        .detail-field-val { font-size: 15px; font-weight: 600; color: #111827; }
        
        /* Active Enrollments */
        .enrollment-box { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 8px; padding: 20px; display: flex; align-items: center; justify-content: space-between; margin-bottom: 16px; }
        .enr-left { display: flex; align-items: center; gap: 18px; }
        .enr-icon { width: 44px; height: 44px; border-radius: 6px; background: #F3F4F6; display: flex; align-items: center; justify-content: center; color: #374151; }
        .enr-protocol { font-size: 11px; font-weight: 700; color: #6B7280; margin-bottom: 2px; }
        .enr-title { font-size: 18px; font-weight: 800; color: #111827; margin-bottom: 8px; }
        .enr-links { display: flex; gap: 16px; font-size: 13px; font-weight: 700; }
        .enr-links a { color: #111827; text-decoration: none; }
        .enr-links a:hover { text-decoration: underline; }
        .enr-status { background: #ECFDF5; color: #065F46; font-size: 11px; font-weight: 700; padding: 4px 10px; border-radius: 12px; }
        
        /* Prescriptions Table */
        .rx-table-wrap {
            border: 1px solid #E5E7EB;
            border-radius: 8px;
            overflow: hidden;
            background: #FFFFFF;
            margin-top: 12px;
        }
        .rx-table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }
        .rx-table th {
            text-align: left;
            padding: 14px 24px;
            font-size: 12px;
            font-weight: 700;
            color: #4B5563;
            border-bottom: 1px solid #E5E7EB;
            background: #F9FAFB;
            letter-spacing: 0.2px;
        }
        .rx-table th:first-child, .rx-table td:first-child { width: 45%; }
        .rx-table th:nth-child(2), .rx-table td:nth-child(2) { width: 30%; }
        .rx-table th:nth-child(3), .rx-table td:nth-child(3) { width: 25%; }
        .rx-table td {
            padding: 16px 24px;
            font-size: 14px;
            font-weight: 500;
            color: #111827;
            border-bottom: 1px solid #F3F4F6;
        }
        .rx-table tbody tr:last-child td {
            border-bottom: none;
        }
        .rx-table tbody tr:hover td {
            background-color: #FAFAFA;
        }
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
            border-color: #2563EB; 
            background-color: #FFFFFF; 
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.12); 
        }
        .form-control-asp.input-error { 
            border-color: #DC2626; 
            background-color: #FEF2F2; 
        }
        .btn-auth-primary { 
            height: 44px; 
            background: #111827; 
            color: #FFFFFF; 
            border: none; 
            border-radius: 8px; 
            font-size: 14px; 
            font-weight: 600; 
            padding: 0 28px; 
            cursor: pointer; 
            transition: all 0.2s; 
            display: inline-flex; 
            align-items: center; 
            justify-content: center; 
            gap: 8px; 
        }
        .btn-auth-primary:hover { 
            background: #1F2937; 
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
        .empty-placeholder {
            padding: 24px;
            text-align: center;
            color: #6B7280;
            font-size: 14px;
            background: #F9FAFB;
            border-radius: 8px;
            border: 1px dashed #E5E7EB;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Header -->
    <div class="profile-header-row">
        <div>
            <h1 class="profile-title">Participant Profile</h1>
            <p class="profile-sub">Manage personal details, medical metrics, and active trial enrollments.</p>
        </div>
        <asp:LinkButton ID="btnToggleEdit" runat="server" CssClass="btn-edit-profile" OnClick="btnToggleEdit_Click">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 20h9"></path><path d="M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"></path></svg>
            <span><asp:Literal ID="litEditBtnText" runat="server" Text="Edit Profile"></asp:Literal></span>
        </asp:LinkButton>
    </div>

    <!-- Personal Details Card -->
    <div class="profile-card">
        <div class="p-card-header">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect><line x1="16" y1="2" x2="16" y2="6"></line><line x1="8" y1="2" x2="8" y2="6"></line><line x1="3" y1="10" x2="21" y2="10"></line></svg>
            <span>Personal Details</span>
        </div>

        <asp:Label ID="lblSaveSuccess" runat="server" CssClass="alert-box-success" Visible="false"></asp:Label>
        <asp:Label ID="lblSaveError" runat="server" CssClass="alert-box-error" Visible="false"></asp:Label>

        <!-- View Mode Panel -->
        <asp:Panel ID="pnlViewMode" runat="server">
            <div class="p-user-meta">
                <div class="p-avatar"><asp:Literal ID="litInitials" runat="server">AR</asp:Literal></div>
                <div>
                    <h2 class="p-name"><asp:Literal ID="litViewFullName" runat="server">Alex Rivera</asp:Literal></h2>
                    <div class="p-role-tag"><asp:Literal ID="litViewRole" runat="server">Clinical Trial Participant</asp:Literal></div>
                </div>
            </div>

            <div class="details-grid-2col">
                <div>
                    <div class="detail-field-label">Full Name</div>
                    <div class="detail-field-val"><asp:Literal ID="litViewName" runat="server">Alex Rivera</asp:Literal></div>
                </div>
                <div>
                    <div class="detail-field-label">Date of Birth</div>
                    <div class="detail-field-val"><asp:Literal ID="litViewDob" runat="server">Oct 12, 1988 (35 y/o)</asp:Literal></div>
                </div>
                <div>
                    <div class="detail-field-label">Email Address</div>
                    <div class="detail-field-val"><asp:Literal ID="litViewEmail" runat="server">arivera.participant@example.com</asp:Literal></div>
                </div>
                <div>
                    <div class="detail-field-label">Phone Number</div>
                    <div class="detail-field-val"><asp:Literal ID="litViewPhone" runat="server">+1 (555) 019-2834</asp:Literal></div>
                </div>
            </div>

            <div>
                <div class="detail-field-label">Residential Address</div>
                <div class="detail-field-val"><asp:Literal ID="litViewAddress" runat="server">402 Science Park Way, Apt 3B Cambridge, MA 02142</asp:Literal></div>
            </div>
        </asp:Panel>

        <!-- Edit Mode Panel (Pure C# Server-Side Validation) -->
        <asp:Panel ID="pnlEditMode" runat="server" Visible="false">
            <div class="details-grid-2col">
                <div class="form-group">
                    <label class="form-label">Full Name</label>
                    <asp:TextBox ID="txtEditFullName" runat="server" CssClass="form-control-asp no-icon" placeholder="Full name"></asp:TextBox>
                    <asp:Label ID="lblFullNameError" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
                </div>
                <div class="form-group">
                    <label class="form-label">Date of Birth</label>
                    <asp:TextBox ID="txtEditDob" runat="server" TextMode="Date" CssClass="form-control-asp no-icon"></asp:TextBox>
                    <asp:Label ID="lblDobError" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
                </div>
                <div class="form-group">
                    <label class="form-label">Phone Number</label>
                    <asp:TextBox ID="txtEditPhone" runat="server" CssClass="form-control-asp no-icon" placeholder="+1 (555) 000-0000"></asp:TextBox>
                    <asp:Label ID="lblPhoneError" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
                </div>
                <div class="form-group">
                    <label class="form-label">Email Address</label>
                    <asp:TextBox ID="txtEditEmail" runat="server" CssClass="form-control-asp no-icon" placeholder="email@example.com"></asp:TextBox>
                    <asp:Label ID="lblEmailError" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
                </div>
            </div>
            <div class="form-group">
                <label class="form-label">Residential Address</label>
                <asp:TextBox ID="txtEditAddress" runat="server" CssClass="form-control-asp no-icon" placeholder="Street address, City, State, Zip"></asp:TextBox>
                <asp:Label ID="lblAddressError" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
            </div>
            <div style="display: flex; gap: 12px; margin-top: 16px; padding-top: 16px; border-top: 1px solid #E5E7EB;">
                <asp:Button ID="btnSaveProfile" runat="server" Text="Save Changes" CssClass="btn-auth-primary" OnClick="btnSaveProfile_Click" />
            </div>
        </asp:Panel>
    </div>

    <!-- Medication & Trials Card -->
    <div class="profile-card">
        <div class="p-card-header">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="m10.5 20.5 10-10a4.95 4.95 0 1 0-7-7l-10 10a4.95 4.95 0 1 0 7 7Z"></path><path d="m8.5 8.5 7 7"></path></svg>
            <span>Medication &amp; Trials</span>
        </div>

        <div class="detail-field-label" style="margin-bottom:12px;">Active Enrollments</div>
        <asp:Repeater ID="rptEnrollments" runat="server">
            <ItemTemplate>
                <div class="enrollment-box">
                    <div class="enr-left">
                        <div class="enr-icon">
                            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M10 2v7.31a2 2 0 0 1-.37 1.17l-6.17 9.83A2 2 0 0 0 5.14 23h13.72a2 2 0 0 0 1.68-2.69l-6.17-9.83A2 2 0 0 1 14 9.31V2"/><path d="M8.5 2h7"/></svg>
                        </div>
                        <div>
                            <div class="enr-protocol"><%# Eval("ProtocolNumber") %></div>
                            <div class="enr-title"><%# Eval("ProtocolTitle") %></div>
                            <div class="enr-links">
                                <a href="<%# ResolveUrl("~/pages/user/MedicineDetails.aspx") %>">View Protocol</a>
                                <a href="javascript:void(0);" onclick="alert('Symptom reporting log recorded.');">Report Symptom</a>
                            </div>
                        </div>
                    </div>
                    <span class="enr-status"><%# Eval("Status") %></span>
                </div>
            </ItemTemplate>
        </asp:Repeater>
        <asp:Panel ID="pnlNoEnrollments" runat="server" Visible="false" CssClass="empty-placeholder">
            No active trial enrollments found.
        </asp:Panel>

        <div class="detail-field-label" style="margin-top: 28px; margin-bottom: 8px;">Current Prescriptions</div>
        <div class="rx-table-wrap">
            <table class="rx-table">
                <thead>
                    <tr>
                        <th>Medication</th>
                        <th>Dosage</th>
                        <th>Frequency</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptPrescriptions" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td><%# Eval("Medication") %></td>
                                <td><%# Eval("Dosage") %></td>
                                <td><%# Eval("Frequency") %></td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
            <asp:Panel ID="pnlNoPrescriptions" runat="server" Visible="false" CssClass="empty-placeholder" style="margin: 12px;">
                No active prescriptions recorded.
            </asp:Panel>
        </div>

        <!-- Saved Compounds & Favorites (Feature 4) -->
        <div class="detail-field-label" style="margin-top: 28px; margin-bottom: 8px;">Saved Compounds &amp; Favorites</div>
        <div class="bookmark-grid">
            <asp:Repeater ID="rptSavedBookmarks" runat="server" OnItemCommand="rptSavedBookmarks_ItemCommand">
                <ItemTemplate>
                    <div class="bookmark-card">
                        <div class="bm-top">
                            <span class="bm-code"><%# Eval("CompoundId") %></span>
                            <span class='enr-status'><%# Eval("PhaseStatus") %></span>
                        </div>
                        <div class="bm-name"><%# Eval("Name") %></div>
                        <div class="bm-cat"><%# Eval("Category") %></div>
                        <div class="bm-footer">
                            <asp:HyperLink ID="lnkViewBookmark" runat="server" 
                                NavigateUrl='<%# "~/pages/user/MedicineDetails.aspx?id=" + Eval("MedicineId") %>' 
                                CssClass="bm-link" Text="View Details &rarr;"></asp:HyperLink>
                            <asp:LinkButton ID="btnRemoveBookmark" runat="server" 
                                CommandName="RemoveBookmark" 
                                CommandArgument='<%# Eval("MedicineId") %>' 
                                CssClass="btn-bm-remove" Text="Remove"></asp:LinkButton>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
        <asp:Panel ID="pnlNoBookmarks" runat="server" Visible="false" CssClass="empty-placeholder" style="margin-top: 12px;">
            You have not saved any medicine compounds to your favorites yet. Explore the <a href="Medicines.aspx" style="color:#111827; font-weight:700;">Medicines page</a> to save compounds.
        </asp:Panel>
    </div>
</asp:Content>
