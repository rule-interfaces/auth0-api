public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionProfileCrossAppAccessResourceAppStatus: Hashable, Sendable, JSON.Coded {
        public var defaultValue: Auth0.ConnectionProfileCrossAppAccessResourceAppStatus.DefaultValue
        public var allowedValues: [Auth0.ConnectionProfileCrossAppAccessResourceAppStatus.AllowedValues]?

        public init(defaultValue: Auth0.ConnectionProfileCrossAppAccessResourceAppStatus.DefaultValue, allowedValues: [Auth0.ConnectionProfileCrossAppAccessResourceAppStatus.AllowedValues]? = nil) {
            self.defaultValue = defaultValue
            self.allowedValues = allowedValues
        }
    }
}

extension Auth0.ConnectionProfileCrossAppAccessResourceAppStatus.DefaultValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionProfileCrossAppAccessResourceAppStatus.AllowedValues {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionProfileCrossAppAccessResourceAppStatus {
    public enum DefaultValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Auth0.ConnectionProfileCrossAppAccessResourceAppStatus {
    public enum AllowedValues: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
