public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePhoneTemplateResponseContent: Hashable, Sendable, JSON.Coded {
        public var content: Auth0.PhoneTemplateContent
        public var type: Auth0.CreatePhoneTemplateResponseContent.TypeValue
        public var disabled: Bool
        public var id: String?
        public var channel: String?
        public var customizable: Bool?
        public var tenant: String?

        public init(
            content: Auth0.PhoneTemplateContent,
            type: Auth0.CreatePhoneTemplateResponseContent.TypeValue,
            disabled: Bool,
            id: String? = nil,
            channel: String? = nil,
            customizable: Bool? = nil,
            tenant: String? = nil
        ) {
            self.content = content
            self.type = type
            self.disabled = disabled
            self.id = id
            self.channel = channel
            self.customizable = customizable
            self.tenant = tenant
        }
    }
}

extension Auth0.CreatePhoneTemplateResponseContent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "otp_verify": .otpVerify
            case "otp_enroll": .otpEnroll
            case "change_password": .changePassword
            case "blocked_account": .blockedAccount
            case "password_breach": .passwordBreach
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .otpVerify: "otp_verify"
        case .otpEnroll: "otp_enroll"
        case .changePassword: "change_password"
        case .blockedAccount: "blocked_account"
        case .passwordBreach: "password_breach"
        case .other(let value): value
        }
    }
}

extension Auth0.CreatePhoneTemplateResponseContent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case otpVerify
        case otpEnroll
        case changePassword
        case blockedAccount
        case passwordBreach
        case other(String)
    }
}
