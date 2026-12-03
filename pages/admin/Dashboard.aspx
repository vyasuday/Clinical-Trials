<%@ Page Title="Admin Overview - PharmaLink" Language="C#" MasterPageFile="~/layout/Admin.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Clinical_trials.pages.admin.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .admin-page-header { margin-bottom: 32px; }
        .admin-page-title { font-size: 36px; font-weight: 800; color: #111827; letter-spacing: -0.5px; margin-bottom: 6px; }
        .admin-page-sub { font-size: 14px; color: #6B7280; }
        
        /* Top Metrics */
        .dash-metrics-grid { display: grid; grid-template-columns: 1fr 1fr 1.2fr; gap: 24px; margin-bottom: 36px; }
        .dash-metric-card { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 12px; padding: 28px; position: relative; }
        .dash-metric-card.black-card { background: #000000; color: #FFFFFF; border-color: #000000; }
        .dash-metric-label { font-size: 11px; font-weight: 700; color: #6B7280; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 12px; }
        .dash-metric-num { font-size: 40px; font-weight: 800; color: #111827; line-height: 1; }
        .dash-metric-card.black-card .dash-metric-num { color: #FFFFFF; }
        .dash-metric-sub { font-size: 13px; color: #9CA3AF; margin-top: 8px; }
        .dash-metric-icon-top { position: absolute; top: 28px; right: 28px; width: 22px; height: 22px; }
        
        /* Two Column Body */
        .dash-body-grid { display: grid; grid-template-columns: 2fr 1.2fr; gap: 28px; }
        .dash-section-card { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 12px; padding: 28px; }
        
        /* Alerts */
        .alerts-card-title { font-size: 20px; font-weight: 800; color: #111827; margin-bottom: 20px; }
        .alert-feed-item { background: #F9FAFB; border: 1px solid #F3F4F6; border-radius: 8px; padding: 16px; margin-bottom: 14px; display: flex; gap: 14px; }
        .alert-feed-item:last-child { margin-bottom: 0; }
        .alert-feed-icon { width: 22px; height: 22px; flex-shrink: 0; margin-top: 2px; }
        .alert-feed-icon.red { color: #DC2626; }
        .alert-feed-icon.green { color: #10B981; }
        .alert-feed-icon.blue { color: #3B82F6; }
        .alert-feed-heading { font-size: 14px; font-weight: 700; color: #111827; margin-bottom: 2px; }
        .alert-feed-msg { font-size: 13px; color: #4B5563; margin-bottom: 6px; }
        .alert-feed-time { font-size: 11px; color: #9CA3AF; font-weight: 600; }
        
        /* Recent Registrations Table */
        .reg-header-row { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .reg-table { width: 100%; border-collapse: collapse; }
        .reg-table th { text-align: left; padding: 12px 16px; font-size: 11px; font-weight: 700; color: #6B7280; text-transform: uppercase; letter-spacing: 0.5px; border-bottom: 1px solid #E5E7EB; background: #F9FAFB; }
        .reg-table td { padding: 16px; font-size: 14px; color: #111827; border-bottom: 1px solid #F3F4F6; vertical-align: middle; }
        .reg-user-name { font-weight: 700; color: #111827; }
        .reg-user-id { font-size: 12px; color: #6B7280; font-family: monospace; }
        .status-pill-user { display: inline-block; font-size: 11px; font-weight: 700; padding: 3px 10px; border-radius: 12px; }
        .status-active { background: #ECFDF5; color: #065F46; }
        .status-pending { background: #F3F4F6; color: #4B5563; }
        
        @media (max-width: 1000px) {
            .dash-metrics-grid { grid-template-columns: 1fr; }
            .dash-body-grid { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Page Header -->
    <div class="admin-page-header">
        <h1 class="admin-page-title">Overview</h1>
        <p class="admin-page-sub">System metrics and platform activity for Clinical Oversight.</p>
    </div>

    <!-- Top KPI Cards -->
    <div class="dash-metrics-grid">
        <div class="dash-metric-card">
            <svg class="dash-metric-icon-top" style="color:#10B981;" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle><path d="M23 21v-2a4 4 0 0 0-3-3.87"></path><path d="M16 3.13a4 4 0 0 1 0 7.75"></path></svg>
            <div class="dash-metric-label">Total Registered Users</div>
            <div class="dash-metric-num"><asp:Literal ID="litTotalUsers" runat="server">0</asp:Literal></div>
        </div>

        <div class="dash-metric-card">
            <svg class="dash-metric-icon-top" style="color:#10B981;" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M10 2v7.31a2 2 0 0 1-.37 1.17l-6.17 9.83A2 2 0 0 0 5.14 23h13.72a2 2 0 0 0 1.68-2.69l-6.17-9.83A2 2 0 0 1 14 9.31V2"/><path d="M8.5 2h7"/></svg>
            <div class="dash-metric-label">Clinical Formularies</div>
            <div class="dash-metric-num"><asp:Literal ID="litTotalMedicines" runat="server">0</asp:Literal></div>
        </div>

        <div class="dash-metric-card black-card">
            <div class="dash-metric-num"><asp:Literal ID="litTotalDoctors" runat="server">0</asp:Literal></div>
            <div class="dash-metric-sub">Active Clinical Doctors & Scientists</div>
        </div>
    </div>

    <!-- Main Grid -->
    <div class="dash-body-grid">
        <!-- Recent Registrations (Left) -->
        <div class="dash-section-card">
            <div class="reg-header-row">
                <h2 style="font-size:20px; font-weight:800; color:#111827; margin:0;">Recent User Registrations</h2>
                <asp:HyperLink ID="lnkViewAllUsers" runat="server" NavigateUrl="~/pages/admin/UserManagement.aspx" Text="View All Users" ForeColor="#111827" Font-Size="13px" Font-Bold="true"></asp:HyperLink>
            </div>

            <table class="reg-table">
                <thead>
                    <tr>
                        <th>NAME / ID</th>
                        <th>ROLE</th>
                        <th>LOCATION</th>
                        <th>STATUS</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptRecentUsers" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td>
                                    <div class="reg-user-name"><%# Eval("FullName") %></div>
                                    <div class="reg-user-id">ID: <%# Eval("UserCode") %></div>
                                </td>
                                <td><%# Eval("Role") %></td>
                                <td><%# Eval("ResidentialAddress") %></td>
                                <td>
                                    <span class='status-pill-user <%# Eval("Status").ToString() == "Active" ? "status-active" : "status-pending" %>'>
                                        <%# Eval("Status") %>
                                    </span>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>

        <!-- Recent Alerts (Right) -->
        <div class="dash-section-card">
            <h2 class="alerts-card-title">Recent Alerts</h2>

            <asp:Repeater ID="rptRecentAlerts" runat="server">
                <ItemTemplate>
                    <div class="alert-feed-item">
                        <%# GetAlertIconHtml(Eval("AlertType").ToString()) %>
                        <div>
                            <div class="alert-feed-heading"><%# Eval("Title") %></div>
                            <div class="alert-feed-msg"><%# Eval("Description") %></div>
                            <div class="alert-feed-time"><%# Eval("TimeAgo") %></div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>
