public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetUserAuthenticationMethods: Hashable, Sendable, JSON.Coded {
        public var type: Auth0.SetUserAuthenticationMethods.TypeValue
        public var preferredAuthenticationMethod: Auth0.SetUserAuthenticationMethods.PreferredAuthenticationMethod?
        public var name: String?
        public var phoneNumber: String?
        public var email: String?
        public var totpSecret: String?

        public init(
            type: Auth0.SetUserAuthenticationMethods.TypeValue,
            preferredAuthenticationMethod: Auth0.SetUserAuthenticationMethods.PreferredAuthenticationMethod? = nil,
            name: String? = nil,
            phoneNumber: String? = nil,
            email: String? = nil,
            totpSecret: String? = nil
        ) {
            self.type = type
            self.preferredAuthenticationMethod = preferredAuthenticationMethod
            self.name = name
            self.phoneNumber = phoneNumber
            self.email = email
            self.totpSecret = totpSecret
        }
    }
}

extension Auth0.SetUserAuthenticationMethods.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "phone": .phone
            case "email": .email
            case "totp": .totp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .phone: "phone"
        case .email: "email"
        case .totp: "totp"
        case .other(let value): value
        }
    }
}

extension Auth0.SetUserAuthenticationMethods.PreferredAuthenticationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "voice": .voice
            case "sms": .sms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .voice: "voice"
        case .sms: "sms"
        case .other(let value): value
        }
    }
}

extension Auth0.SetUserAuthenticationMethods {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case phone
        case email
        case totp
        case other(String)
    }
}

extension Auth0.SetUserAuthenticationMethods {
    public enum PreferredAuthenticationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voice
        case sms
        case other(String)
    }
}
