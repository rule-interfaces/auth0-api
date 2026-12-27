public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAttributeIdentifier: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        public var defaultMethod: Auth0.EmailAttributeIdentifier.DefaultMethod?

        public init(active: Bool? = nil, defaultMethod: Auth0.EmailAttributeIdentifier.DefaultMethod? = nil) {
            self.active = active
            self.defaultMethod = defaultMethod
        }
    }
}

extension Auth0.EmailAttributeIdentifier.DefaultMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "password": .password
            case "email_otp": .emailOtp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .password: "password"
        case .emailOtp: "email_otp"
        case .other(let value): value
        }
    }
}

extension Auth0.EmailAttributeIdentifier {
    public enum DefaultMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case password
        case emailOtp
        case other(String)
    }
}
