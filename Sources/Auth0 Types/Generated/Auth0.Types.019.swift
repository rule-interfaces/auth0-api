public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConnectionProfileResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var organization: Auth0.ConnectionProfileOrganization?
        public var connectionNamePrefixTemplate: String?
        public var enabledFeatures: [Auth0.CreateConnectionProfileResponseContent.EnabledFeatures]?
        public var connectionConfig: JSON?
        public var strategyOverrides: Auth0.ConnectionProfileStrategyOverrides?
        public var provisioning: Auth0.ConnectionProfileProvisioning?
        public var crossAppAccessResourceApp: Auth0.ConnectionProfileCrossAppAccessResourceApp?

        @inline(never)
        public init(
            id: String? = nil,
            name: String? = nil,
            organization: Auth0.ConnectionProfileOrganization? = nil,
            connectionNamePrefixTemplate: String? = nil,
            enabledFeatures: [Auth0.CreateConnectionProfileResponseContent.EnabledFeatures]? = nil,
            connectionConfig: JSON? = nil,
            strategyOverrides: Auth0.ConnectionProfileStrategyOverrides? = nil,
            provisioning: Auth0.ConnectionProfileProvisioning? = nil,
            crossAppAccessResourceApp: Auth0.ConnectionProfileCrossAppAccessResourceApp? = nil
        ) {
            self.id = id
            self.name = name
            self.organization = organization
            self.connectionNamePrefixTemplate = connectionNamePrefixTemplate
            self.enabledFeatures = enabledFeatures
            self.connectionConfig = connectionConfig
            self.strategyOverrides = strategyOverrides
            self.provisioning = provisioning
            self.crossAppAccessResourceApp = crossAppAccessResourceApp
        }
    }
}

extension Auth0.CreateConnectionProfileResponseContent.EnabledFeatures {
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

extension Auth0.CreateConnectionProfileResponseContent {
    public enum EnabledFeatures: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scim
        case universalLogout
        case directorySync
        case other(String)
    }
}
