public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignupSchema: Hashable, Sendable, JSON.Coded {
        public var status: Auth0.SignupSchema.Status?

        public init(status: Auth0.SignupSchema.Status? = nil) {
            self.status = status
        }
    }
}

extension Auth0.SignupSchema.Status {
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

extension Auth0.SignupSchema {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case required
        case optional
        case inactive
        case other(String)
    }
}
