<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="RequestSampleModal.ascx.cs" Inherits="Clinical_trials.Controls.RequestSampleModal" %>

<asp:Panel ID="pnlModalOverlay" runat="server" Visible="false" CssClass="rsm-overlay">
    <div class="rsm-dialog">
        <div class="rsm-header">
            <h3 class="rsm-title">Request Medicine</h3>
            <asp:LinkButton ID="btnCloseModal" runat="server" CssClass="rsm-close-btn" OnClick="btnCloseModal_Click">&times;</asp:LinkButton>
        </div>

        <div class="rsm-body">
            <div class="rsm-badge-wrap">
                <asp:Label ID="lblCategoryTag" runat="server" CssClass="rsm-category-badge" Text="MONOCLONAL ANTIBODY"></asp:Label>
            </div>

            <h2 class="rsm-med-name">
                <asp:Literal ID="litMedicineName" runat="server" Text="Atenolol-Beta"></asp:Literal>
            </h2>

            <p class="rsm-desc">
                <asp:Literal ID="litMedicineDesc" runat="server" Text="A beta-blocker primarily used to treat high blood pressure and heart-associated chest pain. Demonstrated high efficacy in recent cardiovascular outcome trials, significantly reducing risks in high-risk demographic clusters."></asp:Literal>
            </p>

            <div class="rsm-adviser-box">
                <div class="rsm-adviser-label">Advised By</div>
                <div class="rsm-adviser-name">
                    <asp:Literal ID="litAdvisedBy" runat="server" Text="Dr. Marcus Thorne"></asp:Literal>
                </div>
            </div>

            <div class="rsm-form-field">
                <label class="rsm-input-label">Your Participant Name / ID</label>
                <asp:TextBox ID="txtRequesterName" runat="server" CssClass="rsm-input"></asp:TextBox>
                <asp:Label ID="lblRequesterNameError" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
            </div>

            <div class="rsm-form-field">
                <label class="rsm-input-label">Delivery Notes / Clinical Reason</label>
                <asp:TextBox ID="txtReason" runat="server" TextMode="MultiLine" Rows="2" CssClass="rsm-input"></asp:TextBox>
                <asp:Label ID="lblReasonError" runat="server" CssClass="field-validation-error" Visible="false"></asp:Label>
            </div>

            <asp:Label ID="lblSuccessMessage" runat="server" CssClass="alert-box-success" Visible="false"></asp:Label>
            <asp:Label ID="lblErrorMessage" runat="server" CssClass="alert-box-error" Visible="false"></asp:Label>

            <asp:Button ID="btnSubmitRequest" runat="server" CssClass="rsm-btn-submit" Text="Request Sample" OnClick="btnSubmitRequest_Click" />
        </div>
    </div>
</asp:Panel>

<style>
    .rsm-overlay {
        position: fixed;
        top: 0;
        left: 0;
        width: 100vw;
        height: 100vh;
        background: rgba(0, 0, 0, 0.6);
        display: flex;
        align-items: center;
        justify-content: center;
        z-index: 9999;
    }
    .rsm-dialog {
        background: #FFFFFF;
        border-radius: 12px;
        width: 90%;
        max-width: 520px;
        padding: 32px;
        box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
        position: relative;
    }
    .rsm-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        border-bottom: 2px solid #E5E7EB;
        padding-bottom: 12px;
        margin-bottom: 24px;
    }
    .rsm-title {
        font-size: 22px;
        font-weight: 800;
        color: #111827;
    }
    .rsm-close-btn {
        background: none;
        border: none;
        font-size: 28px;
        color: #9CA3AF;
        cursor: pointer;
        text-decoration: none;
        line-height: 1;
    }
    .rsm-close-btn:hover {
        color: #111827;
    }
    .rsm-badge-wrap {
        text-align: center;
        margin-bottom: 16px;
    }
    .rsm-category-badge {
        background: #E5E7EB;
        color: #374151;
        padding: 6px 14px;
        border-radius: 4px;
        font-size: 11px;
        font-weight: 700;
        letter-spacing: 0.5px;
        display: inline-block;
    }
    .rsm-med-name {
        font-size: 28px;
        font-weight: 800;
        color: #111827;
        text-align: center;
        margin-bottom: 16px;
    }
    .rsm-desc {
        font-size: 14px;
        line-height: 1.6;
        color: #4B5563;
        text-align: center;
        margin-bottom: 24px;
    }
    .rsm-adviser-box {
        text-align: center;
        margin-bottom: 24px;
    }
    .rsm-adviser-label {
        font-size: 13px;
        color: #6B7280;
        margin-bottom: 4px;
    }
    .rsm-adviser-name {
        font-size: 18px;
        font-weight: 700;
        color: #111827;
    }
    .rsm-form-field {
        margin-bottom: 16px;
    }
    .rsm-input-label {
        display: block;
        font-size: 13px;
        font-weight: 600;
        color: #374151;
        margin-bottom: 6px;
    }
    .rsm-input {
        width: 100%;
        border: 1px solid #D1D5DB;
        border-radius: 6px;
        padding: 10px 14px;
        font-size: 14px;
        outline: none;
    }
    .rsm-input:focus {
        border-color: #000000;
    }
    .rsm-btn-submit {
        width: 100%;
        height: 48px;
        background: #0D6EFD;
        color: #FFFFFF;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        font-weight: 700;
        cursor: pointer;
        transition: background 0.2s;
        margin-top: 8px;
    }
    .rsm-btn-submit:hover {
        background: #0B5ED7;
    }
</style>
