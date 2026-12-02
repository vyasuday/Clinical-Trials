<%@ Page Title="User Login" Language="C#" MasterPageFile="~/layout/Auth.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Clinical_trials.pages.user.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2 class="pl-auth-title">Authenticate</h2>
    <p class="pl-auth-subtitle">Please enter your credentials to access the secure clinical environment.</p>

    <asp:Label ID="lblGeneralError" runat="server" CssClass="alert-box-error" Visible="false"></asp:Label>
    <asp:Label ID="lblSuccessMessage" runat="server" CssClass="alert-box-success" Visible="false"></asp:Label>

    <div class="form-group">
        <label class="form-label">Email Address</label>
        <div class="input-with-icon">
            <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control-asp" placeholder="researcher@pharmalink.com"></asp:TextBox>
        </div>
        <asp:Label ID="lblEmailError" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
    </div>

    <div class="form-group">
        <div class="form-label-row">
            <label class="form-label">Password</label>
            <asp:HyperLink ID="lnkForgotPassword" runat="server" NavigateUrl="~/pages/user/ResetPassword.aspx" Text="Forgot password?"></asp:HyperLink>
        </div>
        <div class="input-with-icon">
            <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect><path d="M7 11V7a5 5 0 0 1 10 0v4"></path></svg>
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control-asp" placeholder="........"></asp:TextBox>
        </div>
        <asp:Label ID="lblPasswordError" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
    </div>

    <asp:Button ID="btnAuthenticate" runat="server" CssClass="btn-auth-primary" Text="Authenticate" OnClick="btnAuthenticate_Click" />

    <div style="margin-top: 14px; text-align: center;">
        <asp:HyperLink ID="lnkAdminLogin" runat="server" NavigateUrl="~/pages/admin/AdminLogin.aspx" 
            style="display: flex; align-items: center; justify-content: center; gap: 8px; width: 100%; height: 44px; background: #F8FAFC; color: #1E293B; border-radius: 6px; font-weight: 600; font-size: 13.5px; text-decoration: none; border: 1px solid #E2E8F0; transition: all 0.2s;">
            <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="#2563EB" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
            </svg>
            <span>Staff or Clinical Oversight? <strong>Admin Sign In &rarr;</strong></span>
        </asp:HyperLink>
    </div>

    <div class="auth-footer-text" style="margin-top: 22px;">
        Don't have an account? <asp:HyperLink ID="lnkRegister" runat="server" NavigateUrl="~/pages/user/Register.aspx" Text="Register for Access"></asp:HyperLink>
    </div>
</asp:Content>
