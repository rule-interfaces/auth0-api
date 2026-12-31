public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthenticationMethodProperties: Hashable, Sendable, JSON.Coded {
        public var type: Auth0.UserAuthenticationMethodProperties.TypeValue?
        public var id: String?
        @Rest
        public var additional: [String: JSON]

        public init(type: Auth0.UserAuthenticationMethodProperties.TypeValue? = nil, id: String? = nil, additional: [String: JSON] = [:]) {
            self.type = type
            self.id = id
            self.additional = additional
        }
    }
}

extension Auth0.UserAuthenticationMethodProperties.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "totp": .totp
            case "push": .push
            case "sms": .sms
            case "voice": .voice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .totp: "totp"
        case .push: "push"
        case .sms: "sms"
        case .voice: "voice"
        case .other(let value): value
        }
    }
}

extension Auth0.UserAuthenticationMethodProperties {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case totp
        case push
        case sms
        case voice
        case other(String)
    }
}
