<%@ Page Title="User Management - PharmaLink" Language="C#" MasterPageFile="~/layout/Admin.Master" AutoEventWireup="true" CodeBehind="UserManagement.aspx.cs" Inherits="Clinical_trials.pages.admin.UserManagement" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .um-header-row { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 28px; }
        .um-title { font-size: 34px; font-weight: 800; color: #111827; letter-spacing: -0.5px; margin-bottom: 6px; }
        .um-sub { font-size: 14px; color: #6B7280; }
        
        .stat-card-online { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 10px; padding: 20px 24px; width: 240px; margin-bottom: 28px; position: relative; }
        .stat-label-online { font-size: 11px; font-weight: 700; color: #6B7280; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 8px; }
        .stat-num-online { font-size: 32px; font-weight: 800; color: #111827; }
        .online-dot-green { width: 10px; height: 10px; border-radius: 50%; background: #10B981; position: absolute; top: 24px; right: 24px; }
        
        .um-search-wrap { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 8px; padding: 12px 16px; margin-bottom: 24px; position: relative; display: flex; align-items: center; }
        .um-search-icon { position: absolute; left: 16px; color: #9CA3AF; width: 18px; height: 18px; }
        .um-search-input { width: 100%; border: none; outline: none; padding-left: 36px; font-size: 14px; color: #111827; }
        
        .um-table-card { background: #FFFFFF; border: 1px solid #E5E7EB; border-radius: 10px; overflow: hidden; }
        .um-table-scroll-wrap {
            max-height: 385px;
            overflow-y: auto;
            overflow-x: auto;
        }
        .um-table-scroll-wrap::-webkit-scrollbar {
            width: 6px;
            height: 6px;
        }
        .um-table-scroll-wrap::-webkit-scrollbar-track {
            background: #F8FAFC;
        }
        .um-table-scroll-wrap::-webkit-scrollbar-thumb {
            background: #CBD5E1;
            border-radius: 3px;
        }
        .um-table-scroll-wrap::-webkit-scrollbar-thumb:hover {
            background: #94A3B8;
        }
        .um-table { width: 100%; border-collapse: collapse; }
        .um-table th { text-align: left; padding: 14px 20px; font-size: 11px; font-weight: 700; color: #6B7280; text-transform: uppercase; letter-spacing: 0.5px; border-bottom: 1px solid #E5E7EB; background: #F9FAFB; position: sticky; top: 0; z-index: 5; }
        .um-table td { padding: 16px 20px; font-size: 14px; color: #111827; border-bottom: 1px solid #F3F4F6; vertical-align: middle; }
        
        .user-col { display: flex; align-items: center; gap: 14px; }
        .user-init-box { width: 38px; height: 38px; border-radius: 6px; background: #E5E7EB; display: flex; align-items: center; justify-content: center; font-size: 13px; font-weight: 800; color: #374151; }
        .user-name-txt { font-weight: 700; color: #111827; margin-bottom: 2px; }
        .user-email-txt { font-size: 12px; color: #6B7280; }
        
        .role-pill { background: #F3F4F6; color: #374151; font-size: 12px; font-weight: 600; padding: 4px 10px; border-radius: 4px; display: inline-flex; align-items: center; gap: 4px; }
        .status-dot-active { display: inline-flex; align-items: center; gap: 6px; font-size: 13px; font-weight: 600; color: #065F46; }
        .status-dot-active::before { content: ""; width: 6px; height: 6px; border-radius: 50%; background: #10B981; }
        
        .login-status-pill { font-size: 11px; font-weight: 700; padding: 3px 10px; border-radius: 4px; }
        .login-online { background: #ECFDF5; color: #065F46; }
        .login-offline { background: #F3F4F6; color: #6B7280; }
        
        .um-pagination-row { display: flex; justify-content: space-between; align-items: center; padding: 16px 20px; border-top: 1px solid #E5E7EB; }
        .um-page-text { font-size: 13px; color: #6B7280; font-weight: 500; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Header -->
    <div class="um-header-row">
        <div>
            <h1 class="um-title">User Management</h1>
            <p class="um-sub">Manage system access, assign roles, and review registration details for all platform participants.</p>
        </div>
    </div>

    <!-- Total Registered Users Stat -->
    <div class="stat-card-online">
        <div class="stat-label-online">Total Registered Users</div>
        <div class="stat-num-online"><asp:Literal ID="litTotalUsersCount" runat="server">0</asp:Literal></div>
        <span class="online-dot-green"></span>
    </div>

    <!-- Search Bar -->
    <div class="um-search-wrap">
        <svg class="um-search-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>
        <asp:TextBox ID="txtUserSearch" runat="server" CssClass="um-search-input" placeholder="Search by name, email, or ID..." AutoPostBack="true" OnTextChanged="txtUserSearch_TextChanged"></asp:TextBox>
    </div>

    <!-- Table -->
    <div class="um-table-card">
        <div class="um-table-scroll-wrap">
            <table class="um-table">
                <thead>
                    <tr>
                        <th>USER</th>
                        <th>ROLE</th>
                        <th>DEPARTMENT / FOCUS</th>
                        <th>STATUS</th>
                        <th>LOGIN STATUS</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptUsers" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td>
                                    <div class="user-col">
                                        <div class="user-init-box"><%# Eval("AvatarInitials") %></div>
                                        <div>
                                            <div class="user-name-txt"><%# Eval("FullName") %></div>
                                            <div class="user-email-txt"><%# Eval("Email") %></div>
                                        </div>
                                    </div>
                                </td>
                                <td><span class="role-pill"><svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" style="margin-right:2px;"><path d="M19 21v-2a4 4 0 0 0-4-4H9a4 4 0 0 0-4 4v2"></path><circle cx="12" cy="7" r="4"></circle></svg><%# Eval("Role") %></span></td>
                                <td><%# Eval("DepartmentFocus") %></td>
                                <td><span class="status-dot-active"><%# Eval("Status") %></span></td>
                                <td>
                                    <span class='login-status-pill <%# Convert.ToBoolean(Eval("IsOnline")) ? "login-online" : "login-offline" %>'>
                                        <%# Convert.ToBoolean(Eval("IsOnline")) ? "Online" : "Offline" %>
                                    </span>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>

        <div class="um-pagination-row">
            <div class="um-page-text"><asp:Literal ID="litUserPaginationText" runat="server">Showing registered users</asp:Literal></div>
        </div>
    </div>
</asp:Content>
