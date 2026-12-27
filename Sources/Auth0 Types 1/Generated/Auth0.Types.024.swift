public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionProfileOrganization: Hashable, Sendable, JSON.Coded {
        public var showAsButton: Auth0.ConnectionProfileOrganization.ShowAsButton?
        public var assignMembershipOnLogin: Auth0.ConnectionProfileOrganization.AssignMembershipOnLogin?

        public init(showAsButton: Auth0.ConnectionProfileOrganization.ShowAsButton? = nil, assignMembershipOnLogin: Auth0.ConnectionProfileOrganization.AssignMembershipOnLogin? = nil) {
            self.showAsButton = showAsButton
            self.assignMembershipOnLogin = assignMembershipOnLogin
        }
    }
}

extension Auth0.ConnectionProfileOrganization.ShowAsButton {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "optional": .optional
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .optional: "optional"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionProfileOrganization.AssignMembershipOnLogin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "optional": .optional
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .optional: "optional"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionProfileOrganization {
    public enum ShowAsButton: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case optional
        case required
        case other(String)
    }
}

extension Auth0.ConnectionProfileOrganization {
    public enum AssignMembershipOnLogin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case optional
        case required
        case other(String)
    }
}
