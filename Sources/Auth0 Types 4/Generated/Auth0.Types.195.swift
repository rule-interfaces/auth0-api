public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignupVerified: Hashable, Sendable, JSON.Coded {
        public var status: Auth0.SignupVerified.Status?
        public var verification: Auth0.SignupVerification?

        public init(status: Auth0.SignupVerified.Status? = nil, verification: Auth0.SignupVerification? = nil) {
            self.status = status
            self.verification = verification
        }
    }
}

extension Auth0.SignupVerified.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "required": .required
            case "optional": .optional
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .required: "required"
        case .optional: "optional"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Auth0.SignupVerified {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case required
        case optional
        case inactive
        case other(String)
    }
}
