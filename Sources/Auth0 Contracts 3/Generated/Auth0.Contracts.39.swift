public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import Auth0_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts3.Prompts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rendering: Rendering.Interface, Sendable {
        public protocol Interface {
            func list(_ query: Auth0Contracts3.Prompts.Rendering.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListAculsResponseContent
            func update(_ request: Auth0Contracts3.Prompts.Rendering.Request.Update) async throws(Auth0.Failure) -> Auth0.BulkUpdateAculResponseContent
        }
    }
}

extension Auth0Contracts3.Prompts.Rendering: HTTP.Interface {}

extension Auth0Contracts3.Prompts.Rendering.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/prompts/rendering"
        HTTP.Query.form(Auth0Contracts3.Prompts.Rendering.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.Prompts.Rendering.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/prompts/rendering"
        HTTP.Body.json(Auth0Contracts3.Prompts.Rendering.Request.Update.self)
    }
}

extension Auth0Contracts3.Prompts.Rendering {
    public enum Request {}
}

extension Auth0Contracts3.Prompts.Rendering.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var includeFields: Bool?
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?
        public var prompt: String?
        public var screen: String?
        public var renderingMode: Auth0Contracts3.Prompts.Rendering.Request.ListQuery.RenderingMode?

        public init(
            fields: String? = nil,
            includeFields: Bool? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            includeTotals: Bool? = nil,
            prompt: String? = nil,
            screen: String? = nil,
            renderingMode: Auth0Contracts3.Prompts.Rendering.Request.ListQuery.RenderingMode? = nil
        ) {
            self.fields = fields
            self.includeFields = includeFields
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
            self.prompt = prompt
            self.screen = screen
            self.renderingMode = renderingMode
        }
    }
}

extension Auth0Contracts3.Prompts.Rendering.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var configs: [Auth0Contracts3.Prompts.Rendering.Request.Update.Configs]

        public init(configs: [Auth0Contracts3.Prompts.Rendering.Request.Update.Configs]) {
            self.configs = configs
        }
    }
}

extension Auth0Contracts3.Prompts.Rendering.Request.ListQuery.RenderingMode {
    public var description: String { rawValue }
}

extension Auth0Contracts3.Prompts.Rendering.Request.ListQuery {
    public enum RenderingMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case advanced
        case standard
    }
}

extension Auth0Contracts3.Prompts.Rendering.Request.Update.Configs.Prompt {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "login": .login
            case "login-id": .loginId
            case "login-password": .loginPassword
            case "login-passwordless": .loginPasswordless
            case "login-email-verification": .loginEmailVerification
            case "signup": .signup
            case "signup-id": .signupId
            case "signup-password": .signupPassword
            case "phone-identifier-enrollment": .phoneIdentifierEnrollment
            case "phone-identifier-challenge": .phoneIdentifierChallenge
            case "email-identifier-challenge": .emailIdentifierChallenge
            case "reset-password": .resetPassword
            case "custom-form": .customForm
            case "consent": .consent
            case "customized-consent": .customizedConsent
            case "logout": .logout
            case "mfa-push": .mfaPush
            case "mfa-otp": .mfaOtp
            case "mfa-voice": .mfaVoice
            case "mfa-phone": .mfaPhone
            case "mfa-webauthn": .mfaWebauthn
            case "mfa-sms": .mfaSms
            case "mfa-email": .mfaEmail
            case "mfa-recovery-code": .mfaRecoveryCode
            case "mfa": .mfa
            case "status": .status
            case "device-flow": .deviceFlow
            case "email-verification": .emailVerification
            case "email-otp-challenge": .emailOtpChallenge
            case "organizations": .organizations
            case "invitation": .invitation
            case "common": .common
            case "passkeys": .passkeys
            case "captcha": .captcha
            case "brute-force-protection": .bruteForceProtection
            case "async-approval-flow": .asyncApprovalFlow
            case "confirmation": .confirmation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .login: "login"
        case .loginId: "login-id"
        case .loginPassword: "login-password"
        case .loginPasswordless: "login-passwordless"
        case .loginEmailVerification: "login-email-verification"
        case .signup: "signup"
        case .signupId: "signup-id"
        case .signupPassword: "signup-password"
        case .phoneIdentifierEnrollment: "phone-identifier-enrollment"
        case .phoneIdentifierChallenge: "phone-identifier-challenge"
        case .emailIdentifierChallenge: "email-identifier-challenge"
        case .resetPassword: "reset-password"
        case .customForm: "custom-form"
        case .consent: "consent"
        case .customizedConsent: "customized-consent"
        case .logout: "logout"
        case .mfaPush: "mfa-push"
        case .mfaOtp: "mfa-otp"
        case .mfaVoice: "mfa-voice"
        case .mfaPhone: "mfa-phone"
        case .mfaWebauthn: "mfa-webauthn"
        case .mfaSms: "mfa-sms"
        case .mfaEmail: "mfa-email"
        case .mfaRecoveryCode: "mfa-recovery-code"
        case .mfa: "mfa"
        case .status: "status"
        case .deviceFlow: "device-flow"
        case .emailVerification: "email-verification"
        case .emailOtpChallenge: "email-otp-challenge"
        case .organizations: "organizations"
        case .invitation: "invitation"
        case .common: "common"
        case .passkeys: "passkeys"
        case .captcha: "captcha"
        case .bruteForceProtection: "brute-force-protection"
        case .asyncApprovalFlow: "async-approval-flow"
        case .confirmation: "confirmation"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts3.Prompts.Rendering.Request.Update.Configs.Screen {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "login": .login
            case "login-id": .loginId
            case "login-password": .loginPassword
            case "login-passwordless-email-code": .loginPasswordlessEmailCode
            case "login-passwordless-email-link": .loginPasswordlessEmailLink
            case "login-passwordless-sms-otp": .loginPasswordlessSmsOtp
            case "login-email-verification": .loginEmailVerification
            case "signup": .signup
            case "signup-id": .signupId
            case "signup-password": .signupPassword
            case "phone-identifier-enrollment": .phoneIdentifierEnrollment
            case "phone-identifier-challenge": .phoneIdentifierChallenge
            case "email-identifier-challenge": .emailIdentifierChallenge
            case "reset-password-request": .resetPasswordRequest
            case "reset-password-email": .resetPasswordEmail
            case "reset-password": .resetPassword
            case "reset-password-success": .resetPasswordSuccess
            case "reset-password-error": .resetPasswordError
            case "reset-password-mfa-email-challenge": .resetPasswordMfaEmailChallenge
            case "reset-password-mfa-otp-challenge": .resetPasswordMfaOtpChallenge
            case "reset-password-mfa-phone-challenge": .resetPasswordMfaPhoneChallenge
            case "reset-password-mfa-push-challenge-push": .resetPasswordMfaPushChallengePush
            case "reset-password-mfa-recovery-code-challenge": .resetPasswordMfaRecoveryCodeChallenge
            case "reset-password-mfa-sms-challenge": .resetPasswordMfaSmsChallenge
            case "reset-password-mfa-voice-challenge": .resetPasswordMfaVoiceChallenge
            case "reset-password-mfa-webauthn-platform-challenge": .resetPasswordMfaWebauthnPlatformChallenge
            case "reset-password-mfa-webauthn-roaming-challenge": .resetPasswordMfaWebauthnRoamingChallenge
            case "custom-form": .customForm
            case "consent": .consent
            case "consent-tenant-scopes": .consentTenantScopes
            case "customized-consent": .customizedConsent
            case "logout": .logout
            case "logout-complete": .logoutComplete
            case "logout-aborted": .logoutAborted
            case "mfa-push-welcome": .mfaPushWelcome
            case "mfa-push-enrollment-qr": .mfaPushEnrollmentQr
            case "mfa-push-enrollment-code": .mfaPushEnrollmentCode
            case "mfa-push-success": .mfaPushSuccess
            case "mfa-push-challenge-push": .mfaPushChallengePush
            case "mfa-push-list": .mfaPushList
            case "mfa-otp-enrollment-qr": .mfaOtpEnrollmentQr
            case "mfa-otp-enrollment-code": .mfaOtpEnrollmentCode
            case "mfa-otp-challenge": .mfaOtpChallenge
            case "mfa-voice-enrollment": .mfaVoiceEnrollment
            case "mfa-voice-challenge": .mfaVoiceChallenge
            case "mfa-phone-challenge": .mfaPhoneChallenge
            case "mfa-phone-enrollment": .mfaPhoneEnrollment
            case "mfa-webauthn-platform-enrollment": .mfaWebauthnPlatformEnrollment
            case "mfa-webauthn-roaming-enrollment": .mfaWebauthnRoamingEnrollment
            case "mfa-webauthn-platform-challenge": .mfaWebauthnPlatformChallenge
            case "mfa-webauthn-roaming-challenge": .mfaWebauthnRoamingChallenge
            case "mfa-webauthn-change-key-nickname": .mfaWebauthnChangeKeyNickname
            case "mfa-webauthn-enrollment-success": .mfaWebauthnEnrollmentSuccess
            case "mfa-webauthn-error": .mfaWebauthnError
            case "mfa-webauthn-not-available-error": .mfaWebauthnNotAvailableError
            case "mfa-country-codes": .mfaCountryCodes
            case "mfa-sms-enrollment": .mfaSmsEnrollment
            case "mfa-sms-challenge": .mfaSmsChallenge
            case "mfa-sms-list": .mfaSmsList
            case "mfa-email-challenge": .mfaEmailChallenge
            case "mfa-email-list": .mfaEmailList
            case "mfa-recovery-code-enrollment": .mfaRecoveryCodeEnrollment
            case "mfa-recovery-code-challenge-new-code": .mfaRecoveryCodeChallengeNewCode
            case "mfa-recovery-code-challenge": .mfaRecoveryCodeChallenge
            case "mfa-detect-browser-capabilities": .mfaDetectBrowserCapabilities
            case "mfa-enroll-result": .mfaEnrollResult
            case "mfa-login-options": .mfaLoginOptions
            case "mfa-begin-enroll-options": .mfaBeginEnrollOptions
            case "status": .status
            case "device-code-activation": .deviceCodeActivation
            case "device-code-activation-allowed": .deviceCodeActivationAllowed
            case "device-code-activation-denied": .deviceCodeActivationDenied
            case "device-code-confirmation": .deviceCodeConfirmation
            case "email-verification-result": .emailVerificationResult
            case "email-otp-challenge": .emailOtpChallenge
            case "organization-selection": .organizationSelection
            case "organization-picker": .organizationPicker
            case "pre-login-organization-picker": .preLoginOrganizationPicker
            case "accept-invitation": .acceptInvitation
            case "redeem-ticket": .redeemTicket
            case "passkey-enrollment": .passkeyEnrollment
            case "passkey-enrollment-local": .passkeyEnrollmentLocal
            case "interstitial-captcha": .interstitialCaptcha
            case "brute-force-protection-unblock": .bruteForceProtectionUnblock
            case "brute-force-protection-unblock-success": .bruteForceProtectionUnblockSuccess
            case "brute-force-protection-unblock-failure": .bruteForceProtectionUnblockFailure
            case "async-approval-error": .asyncApprovalError
            case "async-approval-accepted": .asyncApprovalAccepted
            case "async-approval-denied": .asyncApprovalDenied
            case "confirmation": .confirmation
            case "async-approval-wrong-user": .asyncApprovalWrongUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .login: "login"
        case .loginId: "login-id"
        case .loginPassword: "login-password"
        case .loginPasswordlessEmailCode: "login-passwordless-email-code"
        case .loginPasswordlessEmailLink: "login-passwordless-email-link"
        case .loginPasswordlessSmsOtp: "login-passwordless-sms-otp"
        case .loginEmailVerification: "login-email-verification"
        case .signup: "signup"
        case .signupId: "signup-id"
        case .signupPassword: "signup-password"
        case .phoneIdentifierEnrollment: "phone-identifier-enrollment"
        case .phoneIdentifierChallenge: "phone-identifier-challenge"
        case .emailIdentifierChallenge: "email-identifier-challenge"
        case .resetPasswordRequest: "reset-password-request"
        case .resetPasswordEmail: "reset-password-email"
        case .resetPassword: "reset-password"
        case .resetPasswordSuccess: "reset-password-success"
        case .resetPasswordError: "reset-password-error"
        case .resetPasswordMfaEmailChallenge: "reset-password-mfa-email-challenge"
        case .resetPasswordMfaOtpChallenge: "reset-password-mfa-otp-challenge"
        case .resetPasswordMfaPhoneChallenge: "reset-password-mfa-phone-challenge"
        case .resetPasswordMfaPushChallengePush: "reset-password-mfa-push-challenge-push"
        case .resetPasswordMfaRecoveryCodeChallenge: "reset-password-mfa-recovery-code-challenge"
        case .resetPasswordMfaSmsChallenge: "reset-password-mfa-sms-challenge"
        case .resetPasswordMfaVoiceChallenge: "reset-password-mfa-voice-challenge"
        case .resetPasswordMfaWebauthnPlatformChallenge: "reset-password-mfa-webauthn-platform-challenge"
        case .resetPasswordMfaWebauthnRoamingChallenge: "reset-password-mfa-webauthn-roaming-challenge"
        case .customForm: "custom-form"
        case .consent: "consent"
        case .consentTenantScopes: "consent-tenant-scopes"
        case .customizedConsent: "customized-consent"
        case .logout: "logout"
        case .logoutComplete: "logout-complete"
        case .logoutAborted: "logout-aborted"
        case .mfaPushWelcome: "mfa-push-welcome"
        case .mfaPushEnrollmentQr: "mfa-push-enrollment-qr"
        case .mfaPushEnrollmentCode: "mfa-push-enrollment-code"
        case .mfaPushSuccess: "mfa-push-success"
        case .mfaPushChallengePush: "mfa-push-challenge-push"
        case .mfaPushList: "mfa-push-list"
        case .mfaOtpEnrollmentQr: "mfa-otp-enrollment-qr"
        case .mfaOtpEnrollmentCode: "mfa-otp-enrollment-code"
        case .mfaOtpChallenge: "mfa-otp-challenge"
        case .mfaVoiceEnrollment: "mfa-voice-enrollment"
        case .mfaVoiceChallenge: "mfa-voice-challenge"
        case .mfaPhoneChallenge: "mfa-phone-challenge"
        case .mfaPhoneEnrollment: "mfa-phone-enrollment"
        case .mfaWebauthnPlatformEnrollment: "mfa-webauthn-platform-enrollment"
        case .mfaWebauthnRoamingEnrollment: "mfa-webauthn-roaming-enrollment"
        case .mfaWebauthnPlatformChallenge: "mfa-webauthn-platform-challenge"
        case .mfaWebauthnRoamingChallenge: "mfa-webauthn-roaming-challenge"
        case .mfaWebauthnChangeKeyNickname: "mfa-webauthn-change-key-nickname"
        case .mfaWebauthnEnrollmentSuccess: "mfa-webauthn-enrollment-success"
        case .mfaWebauthnError: "mfa-webauthn-error"
        case .mfaWebauthnNotAvailableError: "mfa-webauthn-not-available-error"
        case .mfaCountryCodes: "mfa-country-codes"
        case .mfaSmsEnrollment: "mfa-sms-enrollment"
        case .mfaSmsChallenge: "mfa-sms-challenge"
        case .mfaSmsList: "mfa-sms-list"
        case .mfaEmailChallenge: "mfa-email-challenge"
        case .mfaEmailList: "mfa-email-list"
        case .mfaRecoveryCodeEnrollment: "mfa-recovery-code-enrollment"
        case .mfaRecoveryCodeChallengeNewCode: "mfa-recovery-code-challenge-new-code"
        case .mfaRecoveryCodeChallenge: "mfa-recovery-code-challenge"
        case .mfaDetectBrowserCapabilities: "mfa-detect-browser-capabilities"
        case .mfaEnrollResult: "mfa-enroll-result"
        case .mfaLoginOptions: "mfa-login-options"
        case .mfaBeginEnrollOptions: "mfa-begin-enroll-options"
        case .status: "status"
        case .deviceCodeActivation: "device-code-activation"
        case .deviceCodeActivationAllowed: "device-code-activation-allowed"
        case .deviceCodeActivationDenied: "device-code-activation-denied"
        case .deviceCodeConfirmation: "device-code-confirmation"
        case .emailVerificationResult: "email-verification-result"
        case .emailOtpChallenge: "email-otp-challenge"
        case .organizationSelection: "organization-selection"
        case .organizationPicker: "organization-picker"
        case .preLoginOrganizationPicker: "pre-login-organization-picker"
        case .acceptInvitation: "accept-invitation"
        case .redeemTicket: "redeem-ticket"
        case .passkeyEnrollment: "passkey-enrollment"
        case .passkeyEnrollmentLocal: "passkey-enrollment-local"
        case .interstitialCaptcha: "interstitial-captcha"
        case .bruteForceProtectionUnblock: "brute-force-protection-unblock"
        case .bruteForceProtectionUnblockSuccess: "brute-force-protection-unblock-success"
        case .bruteForceProtectionUnblockFailure: "brute-force-protection-unblock-failure"
        case .asyncApprovalError: "async-approval-error"
        case .asyncApprovalAccepted: "async-approval-accepted"
        case .asyncApprovalDenied: "async-approval-denied"
        case .confirmation: "confirmation"
        case .asyncApprovalWrongUser: "async-approval-wrong-user"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts3.Prompts.Rendering.Request.Update.Configs.RenderingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "advanced": .advanced
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .advanced: "advanced"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts3.Prompts.Rendering.Request.Update.Configs {
    public enum Prompt: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case login
        case loginId
        case loginPassword
        case loginPasswordless
        case loginEmailVerification
        case signup
        case signupId
        case signupPassword
        case phoneIdentifierEnrollment
        case phoneIdentifierChallenge
        case emailIdentifierChallenge
        case resetPassword
        case customForm
        case consent
        case customizedConsent
        case logout
        case mfaPush
        case mfaOtp
        case mfaVoice
        case mfaPhone
        case mfaWebauthn
        case mfaSms
        case mfaEmail
        case mfaRecoveryCode
        case mfa
        case status
        case deviceFlow
        case emailVerification
        case emailOtpChallenge
        case organizations
        case invitation
        case common
        case passkeys
        case captcha
        case bruteForceProtection
        case asyncApprovalFlow
        case confirmation
        case other(String)
    }
}

extension Auth0Contracts3.Prompts.Rendering.Request.Update.Configs {
    public enum Screen: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case login
        case loginId
        case loginPassword
        case loginPasswordlessEmailCode
        case loginPasswordlessEmailLink
        case loginPasswordlessSmsOtp
        case loginEmailVerification
        case signup
        case signupId
        case signupPassword
        case phoneIdentifierEnrollment
        case phoneIdentifierChallenge
        case emailIdentifierChallenge
        case resetPasswordRequest
        case resetPasswordEmail
        case resetPassword
        case resetPasswordSuccess
        case resetPasswordError
        case resetPasswordMfaEmailChallenge
        case resetPasswordMfaOtpChallenge
        case resetPasswordMfaPhoneChallenge
        case resetPasswordMfaPushChallengePush
        case resetPasswordMfaRecoveryCodeChallenge
        case resetPasswordMfaSmsChallenge
        case resetPasswordMfaVoiceChallenge
        case resetPasswordMfaWebauthnPlatformChallenge
        case resetPasswordMfaWebauthnRoamingChallenge
        case customForm
        case consent
        case consentTenantScopes
        case customizedConsent
        case logout
        case logoutComplete
        case logoutAborted
        case mfaPushWelcome
        case mfaPushEnrollmentQr
        case mfaPushEnrollmentCode
        case mfaPushSuccess
        case mfaPushChallengePush
        case mfaPushList
        case mfaOtpEnrollmentQr
        case mfaOtpEnrollmentCode
        case mfaOtpChallenge
        case mfaVoiceEnrollment
        case mfaVoiceChallenge
        case mfaPhoneChallenge
        case mfaPhoneEnrollment
        case mfaWebauthnPlatformEnrollment
        case mfaWebauthnRoamingEnrollment
        case mfaWebauthnPlatformChallenge
        case mfaWebauthnRoamingChallenge
        case mfaWebauthnChangeKeyNickname
        case mfaWebauthnEnrollmentSuccess
        case mfaWebauthnError
        case mfaWebauthnNotAvailableError
        case mfaCountryCodes
        case mfaSmsEnrollment
        case mfaSmsChallenge
        case mfaSmsList
        case mfaEmailChallenge
        case mfaEmailList
        case mfaRecoveryCodeEnrollment
        case mfaRecoveryCodeChallengeNewCode
        case mfaRecoveryCodeChallenge
        case mfaDetectBrowserCapabilities
        case mfaEnrollResult
        case mfaLoginOptions
        case mfaBeginEnrollOptions
        case status
        case deviceCodeActivation
        case deviceCodeActivationAllowed
        case deviceCodeActivationDenied
        case deviceCodeConfirmation
        case emailVerificationResult
        case emailOtpChallenge
        case organizationSelection
        case organizationPicker
        case preLoginOrganizationPicker
        case acceptInvitation
        case redeemTicket
        case passkeyEnrollment
        case passkeyEnrollmentLocal
        case interstitialCaptcha
        case bruteForceProtectionUnblock
        case bruteForceProtectionUnblockSuccess
        case bruteForceProtectionUnblockFailure
        case asyncApprovalError
        case asyncApprovalAccepted
        case asyncApprovalDenied
        case confirmation
        case asyncApprovalWrongUser
        case other(String)
    }
}

extension Auth0Contracts3.Prompts.Rendering.Request.Update.Configs {
    public enum RenderingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case advanced
        case standard
        case other(String)
    }
}

extension Auth0Contracts3.Prompts.Rendering.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configs: Hashable, Sendable, JSON.Coded {
        public var prompt: Auth0Contracts3.Prompts.Rendering.Request.Update.Configs.Prompt
        public var screen: Auth0Contracts3.Prompts.Rendering.Request.Update.Configs.Screen
        public var renderingMode: Auth0Contracts3.Prompts.Rendering.Request.Update.Configs.RenderingMode?
        public var contextConfiguration: [Auth0.AculContextConfigurationItem]?
        public var defaultHeadTagsDisabled: Bool?
        public var usePageTemplate: Bool?
        public var headTags: [Auth0.AculHeadTag]?
        public var filters: Auth0.AculFilters?

        public init(
            prompt: Auth0Contracts3.Prompts.Rendering.Request.Update.Configs.Prompt,
            screen: Auth0Contracts3.Prompts.Rendering.Request.Update.Configs.Screen,
            renderingMode: Auth0Contracts3.Prompts.Rendering.Request.Update.Configs.RenderingMode? = nil,
            contextConfiguration: [Auth0.AculContextConfigurationItem]? = nil,
            defaultHeadTagsDisabled: Bool? = nil,
            usePageTemplate: Bool? = nil,
            headTags: [Auth0.AculHeadTag]? = nil,
            filters: Auth0.AculFilters? = nil
        ) {
            self.prompt = prompt
            self.screen = screen
            self.renderingMode = renderingMode
            self.contextConfiguration = contextConfiguration
            self.defaultHeadTagsDisabled = defaultHeadTagsDisabled
            self.usePageTemplate = usePageTemplate
            self.headTags = headTags
            self.filters = filters
        }
    }
}
