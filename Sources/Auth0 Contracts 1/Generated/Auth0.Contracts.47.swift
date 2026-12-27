public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts1.Connections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DirectoryProvisioning: DirectoryProvisioning.Interface, Sendable {
        public protocol Interface {
            var defaultMapping: Auth0Contracts1.Connections.DirectoryProvisioning.DefaultMapping { get }
            var synchronizations: Auth0Contracts1.Connections.DirectoryProvisioning.Synchronizations { get }
            var synchronizedGroups: Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups { get }
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetDirectoryProvisioningResponseContent
            func create(id: String, _ request: Auth0Contracts1.Connections.DirectoryProvisioning.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateDirectoryProvisioningResponseContent
            func update(id: String, _ request: Auth0Contracts1.Connections.DirectoryProvisioning.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateDirectoryProvisioningResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts1.Connections.DirectoryProvisioning: HTTP.Interface {}

extension Auth0Contracts1.Connections.DirectoryProvisioning.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/connections"
        \.id
        "directory-provisioning"
    }
}

extension Auth0Contracts1.Connections.DirectoryProvisioning.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/connections"
        \.id
        "directory-provisioning"
        HTTP.Body.json(Auth0Contracts1.Connections.DirectoryProvisioning.Request.Create.self)
    }
}

extension Auth0Contracts1.Connections.DirectoryProvisioning.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/connections"
        \.id
        "directory-provisioning"
        HTTP.Body.json(Auth0Contracts1.Connections.DirectoryProvisioning.Request.Update.self)
    }
}

extension Auth0Contracts1.Connections.DirectoryProvisioning.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/connections"
        \.id
        "directory-provisioning"
    }
}

extension Auth0Contracts1.Connections.DirectoryProvisioning {
    public enum Request {}
}

extension Auth0Contracts1.Connections.DirectoryProvisioning.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var mapping: [Auth0.DirectoryProvisioningMappingItem]?
        public var synchronizeAutomatically: Bool?
        public var synchronizeGroups: Auth0Contracts1.Connections.DirectoryProvisioning.Request.Create.SynchronizeGroups?

        public init(
            mapping: [Auth0.DirectoryProvisioningMappingItem]? = nil,
            synchronizeAutomatically: Bool? = nil,
            synchronizeGroups: Auth0Contracts1.Connections.DirectoryProvisioning.Request.Create.SynchronizeGroups? = nil
        ) {
            self.mapping = mapping
            self.synchronizeAutomatically = synchronizeAutomatically
            self.synchronizeGroups = synchronizeGroups
        }
    }
}

extension Auth0Contracts1.Connections.DirectoryProvisioning.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var mapping: [Auth0.DirectoryProvisioningMappingItem]?
        public var synchronizeAutomatically: Bool?
        public var synchronizeGroups: Auth0Contracts1.Connections.DirectoryProvisioning.Request.Update.SynchronizeGroups?

        public init(
            mapping: [Auth0.DirectoryProvisioningMappingItem]? = nil,
            synchronizeAutomatically: Bool? = nil,
            synchronizeGroups: Auth0Contracts1.Connections.DirectoryProvisioning.Request.Update.SynchronizeGroups? = nil
        ) {
            self.mapping = mapping
            self.synchronizeAutomatically = synchronizeAutomatically
            self.synchronizeGroups = synchronizeGroups
        }
    }
}

extension Auth0Contracts1.Connections.DirectoryProvisioning.Request.Create.SynchronizeGroups {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "off": .off
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .off: "off"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts1.Connections.DirectoryProvisioning.Request.Create {
    public enum SynchronizeGroups: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case off
        case selected
        case other(String)
    }
}

extension Auth0Contracts1.Connections.DirectoryProvisioning.Request.Update.SynchronizeGroups {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "off": .off
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .off: "off"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts1.Connections.DirectoryProvisioning.Request.Update {
    public enum SynchronizeGroups: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case off
        case selected
        case other(String)
    }
}
