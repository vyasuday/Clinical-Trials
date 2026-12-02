<%@ Page Title="Reset Password" Language="C#" MasterPageFile="~/layout/Auth.Master" AutoEventWireup="true" CodeBehind="ResetPassword.aspx.cs" Inherits="Clinical_trials.pages.user.ResetPassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .step-indicator {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 24px;
        }
        .step-dot {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background: #E5E7EB;
        }
        .step-dot.active {
            background: #10B981;
            width: 24px;
            border-radius: 4px;
        }
        .otp-input-wrap {
            letter-spacing: 4px;
            font-family: monospace;
            font-size: 18px;
            font-weight: 700;
            text-align: center;
        }
        .info-pill {
            background: #F0FDF4;
            border: 1px solid #BBF7D0;
            color: #166534;
            border-radius: 6px;
            padding: 10px 14px;
            font-size: 13px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .btn-link-resend {
            background: none;
            border: none;
            color: #2563EB;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            padding: 0;
            text-decoration: underline;
        }
        .btn-link-resend:hover {
            color: #1D4ED8;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2 class="pl-auth-title">Reset Password</h2>
    <p class="pl-auth-subtitle">Secure verification and credential recovery for PharmaLink accounts.</p>

    <asp:Label ID="lblGeneralError" runat="server" CssClass="alert-box-error" Visible="false"></asp:Label>
    <asp:Label ID="lblSuccessMessage" runat="server" CssClass="alert-box-success" Visible="false"></asp:Label>

    <!-- STEP 1: Enter Email -->
    <asp:Panel ID="pnlStep1" runat="server">
        <div class="form-group">
            <label class="form-label">Registered Email Address</label>
            <div class="input-with-icon">
                <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control-asp" placeholder="name@domain.com"></asp:TextBox>
            </div>
            <asp:Label ID="lblEmailError" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
        </div>

        <asp:Button ID="btnSendReset" runat="server" CssClass="btn-auth-primary" Text="Send Verification Code &rarr;" OnClick="btnSendReset_Click" />
    </asp:Panel>

    <!-- STEP 2: Verify Code & Set New Password -->
    <asp:Panel ID="pnlStep2" runat="server" Visible="false">
        <div class="info-pill">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path><polyline points="22 4 12 14.01 9 11.01"></polyline></svg>
            <span>Verification code sent to: <strong><asp:Literal ID="litTargetEmail" runat="server"></asp:Literal></strong></span>
        </div>

        <div class="form-group">
            <div class="form-label-row">
                <label class="form-label">6-Digit Verification Code</label>
                <asp:LinkButton ID="btnResendOtp" runat="server" CssClass="btn-link-resend" OnClick="btnResendOtp_Click">Resend code</asp:LinkButton>
            </div>
            <div class="input-with-icon">
                <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect><path d="M7 11V7a5 5 0 0 1 10 0v4"></path></svg>
                <asp:TextBox ID="txtOtpCode" runat="server" CssClass="form-control-asp otp-input-wrap" MaxLength="6" placeholder="123456"></asp:TextBox>
            </div>
            <asp:Label ID="lblOtpError" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
        </div>

        <div class="form-group">
            <label class="form-label">New Password</label>
            <div class="input-with-icon">
                <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect><path d="M7 11V7a5 5 0 0 1 10 0v4"></path></svg>
                <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="form-control-asp" placeholder="Minimum 6 characters"></asp:TextBox>
            </div>
            <asp:Label ID="lblNewPasswordError" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
        </div>

        <div class="form-group">
            <label class="form-label">Confirm New Password</label>
            <div class="input-with-icon">
                <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect><path d="M7 11V7a5 5 0 0 1 10 0v4"></path></svg>
                <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control-asp" placeholder="Re-type new password"></asp:TextBox>
            </div>
            <asp:Label ID="lblConfirmPasswordError" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
        </div>

        <asp:Button ID="btnConfirmReset" runat="server" CssClass="btn-auth-primary" Text="Update Password &rarr;" OnClick="btnConfirmReset_Click" />
    </asp:Panel>

    <!-- STEP 3: SUCCESS -->
    <asp:Panel ID="pnlSuccess" runat="server" Visible="false">
        <div style="text-align: center; padding: 20px 0;">
            <div style="width: 56px; height: 56px; background: #ECFDF5; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 16px auto;">
                <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="#059669" stroke-width="3"><polyline points="20 6 9 17 4 12"></polyline></svg>
            </div>
            <h3 style="font-size: 20px; font-weight: 800; color: #111827; margin-bottom: 8px;">Password Updated!</h3>
            <p style="font-size: 14px; color: #4B5563; margin-bottom: 24px;">Your password has been successfully updated in the system. You can now login with your new credentials.</p>
            <asp:HyperLink ID="lnkSuccessLogin" runat="server" NavigateUrl="~/pages/user/Login.aspx" CssClass="btn-auth-primary" style="display: block; text-align: center; text-decoration: none;">
                Proceed to Login &rarr;
            </asp:HyperLink>
        </div>
    </asp:Panel>

    <div class="auth-footer-text" style="margin-top: 24px;">
        <asp:HyperLink ID="lnkBackLogin" runat="server" NavigateUrl="~/pages/user/Login.aspx">
            <span>&larr; Back to Login</span>
        </asp:HyperLink>
    </div>
</asp:Content>
