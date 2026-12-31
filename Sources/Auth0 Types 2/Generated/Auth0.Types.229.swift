public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneAttributeIdentifier: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        public var defaultMethod: Auth0.PhoneAttributeIdentifier.DefaultMethod?

        public init(active: Bool? = nil, defaultMethod: Auth0.PhoneAttributeIdentifier.DefaultMethod? = nil) {
            self.active = active
            self.defaultMethod = defaultMethod
        }
    }
}

extension Auth0.PhoneAttributeIdentifier.DefaultMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "password": .password
            case "phone_otp": .phoneOtp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .password: "password"
        case .phoneOtp: "phone_otp"
        case .other(let value): value
        }
    }
}

extension Auth0.PhoneAttributeIdentifier {
    public enum DefaultMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case password
        case phoneOtp
        case other(String)
    }
}
