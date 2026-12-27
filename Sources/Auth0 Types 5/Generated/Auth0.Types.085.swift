public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionProfileStrategyOverride: Hashable, Sendable, JSON.Coded {
        public var enabledFeatures: [Auth0.ConnectionProfileStrategyOverride.EnabledFeatures]?
        public var connectionConfig: JSON?
        public var provisioning: Auth0.ConnectionProfileStrategyOverridesProvisioning?

        public init(
            enabledFeatures: [Auth0.ConnectionProfileStrategyOverride.EnabledFeatures]? = nil,
            connectionConfig: JSON? = nil,
            provisioning: Auth0.ConnectionProfileStrategyOverridesProvisioning? = nil
        ) {
            self.enabledFeatures = enabledFeatures
            self.connectionConfig = connectionConfig
            self.provisioning = provisioning
        }
    }
}

extension Auth0.ConnectionProfileStrategyOverride.EnabledFeatures {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scim": .scim
            case "universal_logout": .universalLogout
            case "directory_sync": .directorySync
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scim: "scim"
        case .universalLogout: "universal_logout"
        case .directorySync: "directory_sync"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionProfileStrategyOverride {
    public enum EnabledFeatures: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scim
        case universalLogout
        case directorySync
        case other(String)
    }
}
