public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectionProfiles: ConnectionProfiles.Interface, Sendable {
        public protocol Interface {
            var templates: Auth0Contracts1.ConnectionProfiles.Templates { get }
            func list(_ query: Auth0Contracts1.ConnectionProfiles.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListConnectionProfilesPaginatedResponseContent
            func create(_ request: Auth0Contracts1.ConnectionProfiles.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateConnectionProfileResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetConnectionProfileResponseContent
            func update(id: String, _ request: Auth0Contracts1.ConnectionProfiles.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateConnectionProfileResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts1.ConnectionProfiles: HTTP.Interface {}

extension Auth0Contracts1.ConnectionProfiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/connection-profiles"
        HTTP.Query.form(Auth0Contracts1.ConnectionProfiles.Request.ListQuery.self)
    }
}

extension Auth0Contracts1.ConnectionProfiles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/connection-profiles"
        HTTP.Body.json(Auth0Contracts1.ConnectionProfiles.Request.Create.self)
    }
}

extension Auth0Contracts1.ConnectionProfiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/connection-profiles/templates")
        "api/v2/connection-profiles"
        \.id
    }
}

extension Auth0Contracts1.ConnectionProfiles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/connection-profiles"
        \.id
        HTTP.Body.json(Auth0Contracts1.ConnectionProfiles.Request.Update.self)
    }
}

extension Auth0Contracts1.ConnectionProfiles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/connection-profiles"
        \.id
    }
}

extension Auth0Contracts1.ConnectionProfiles {
    public enum Request {}
}

extension Auth0Contracts1.ConnectionProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: String?
        public var take: Int64?

        public init(from: String? = nil, take: Int64? = nil) {
            self.from = from
            self.take = take
        }
    }
}

extension Auth0Contracts1.ConnectionProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var organization: Auth0.ConnectionProfileOrganization?
        public var connectionNamePrefixTemplate: String?
        public var enabledFeatures: [Auth0Contracts1.ConnectionProfiles.Request.Create.EnabledFeatures]?
        public var connectionConfig: JSON?
        public var strategyOverrides: Auth0.ConnectionProfileStrategyOverrides?
        public var provisioning: Auth0.ConnectionProfileProvisioning?
        public var crossAppAccessResourceApp: Auth0.ConnectionProfileCrossAppAccessResourceApp?

        @inline(never)
        public init(
            name: String,
            organization: Auth0.ConnectionProfileOrganization? = nil,
            connectionNamePrefixTemplate: String? = nil,
            enabledFeatures: [Auth0Contracts1.ConnectionProfiles.Request.Create.EnabledFeatures]? = nil,
            connectionConfig: JSON? = nil,
            strategyOverrides: Auth0.ConnectionProfileStrategyOverrides? = nil,
            provisioning: Auth0.ConnectionProfileProvisioning? = nil,
            crossAppAccessResourceApp: Auth0.ConnectionProfileCrossAppAccessResourceApp? = nil
        ) {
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

extension Auth0Contracts1.ConnectionProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var organization: Auth0.ConnectionProfileOrganization?
        public var connectionNamePrefixTemplate: String?
        public var enabledFeatures: [Auth0Contracts1.ConnectionProfiles.Request.Update.EnabledFeatures]?
        public var connectionConfig: JSON?
        public var strategyOverrides: Auth0.ConnectionProfileStrategyOverrides?
        public var provisioning: Auth0.ConnectionProfileProvisioning?
        public var crossAppAccessResourceApp: Auth0.ConnectionProfileCrossAppAccessResourceApp?

        @inline(never)
        public init(
            name: String? = nil,
            organization: Auth0.ConnectionProfileOrganization? = nil,
            connectionNamePrefixTemplate: String? = nil,
            enabledFeatures: [Auth0Contracts1.ConnectionProfiles.Request.Update.EnabledFeatures]? = nil,
            connectionConfig: JSON? = nil,
            strategyOverrides: Auth0.ConnectionProfileStrategyOverrides? = nil,
            provisioning: Auth0.ConnectionProfileProvisioning? = nil,
            crossAppAccessResourceApp: Auth0.ConnectionProfileCrossAppAccessResourceApp? = nil
        ) {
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

extension Auth0Contracts1.ConnectionProfiles.Request.Create.EnabledFeatures {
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

extension Auth0Contracts1.ConnectionProfiles.Request.Create {
    public enum EnabledFeatures: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scim
        case universalLogout
        case directorySync
        case other(String)
    }
}

extension Auth0Contracts1.ConnectionProfiles.Request.Update.EnabledFeatures {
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

extension Auth0Contracts1.ConnectionProfiles.Request.Update {
    public enum EnabledFeatures: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scim
        case universalLogout
        case directorySync
        case other(String)
    }
}
