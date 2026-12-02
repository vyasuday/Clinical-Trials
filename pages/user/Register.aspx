<%@ Page Title="Create Account" Language="C#" MasterPageFile="~/layout/Auth.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="Clinical_trials.pages.user.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2 class="pl-auth-title">Create Account</h2>
    <p class="pl-auth-subtitle">Register to access the PharmaLink Research Platform.</p>

    <asp:Label ID="lblGeneralError" runat="server" CssClass="alert-box-error" Visible="false"></asp:Label>

    <div class="form-group">
        <label class="form-label">Full Name</label>
        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control-asp no-icon" placeholder="Dr. Krishnan"></asp:TextBox>
        <asp:Label ID="lblFullNameError" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
    </div>

    <div class="form-group">
        <label class="form-label">Email Address</label>
        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control-asp no-icon" placeholder="krishnan@research.edu"></asp:TextBox>
        <asp:Label ID="lblEmailError" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
    </div>

    <div class="form-group">
        <label class="form-label">Password</label>
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control-asp no-icon" placeholder="........"></asp:TextBox>
        <asp:Label ID="lblPasswordHint" runat="server" CssClass="form-subtitle-hint" Text="Must be at least 8 characters long." ForeColor="#6B7280" Font-Size="12px" style="display:block; margin-top:4px;"></asp:Label>
        <asp:Label ID="lblPasswordError" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
    </div>

    <asp:Button ID="btnCreateAccount" runat="server" CssClass="btn-auth-primary btn-auth-blue" Text="Create Account" OnClick="btnCreateAccount_Click" />

    <div class="auth-footer-text">
        Already have an account? <asp:HyperLink ID="lnkLogin" runat="server" NavigateUrl="~/pages/user/Login.aspx" Text="Log In"></asp:HyperLink>
    </div>
</asp:Content>
