public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts1.Connections.DirectoryProvisioning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SynchronizedGroups: SynchronizedGroups.Interface, Sendable {
        public protocol Interface {
            func get(
                id: String,
                _ query: Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Request.GetQuery
            ) async throws(Auth0.Failure) -> Auth0.ListSynchronizedGroupsResponseContent
            func create(id: String, _ request: Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Request.Create) async throws(Auth0.Failure)
            func replace(id: String, _ request: Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Request.Replace) async throws(Auth0.Failure)
            func delete(id: String, _ request: Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Request.Delete) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups: HTTP.Interface {}

extension Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/connections"
        \.id
        "directory-provisioning/synchronized-groups"
        HTTP.Query.form(Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Request.GetQuery.self)
    }
}

extension Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/connections"
        \.id
        "directory-provisioning/synchronized-groups"
        HTTP.Body.json(Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Request.Create.self)
    }
}

extension Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/connections"
        \.id
        "directory-provisioning/synchronized-groups"
        HTTP.Body.json(Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Request.Replace.self)
    }
}

extension Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/connections"
        \.id
        "directory-provisioning/synchronized-groups"
        HTTP.Body.json(Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Request.Delete.self)
    }
}

extension Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups {
    public enum Request {}
}

extension Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var from: String?
        public var take: Int64?
        public var q: String?

        public init(from: String? = nil, take: Int64? = nil, q: String? = nil) {
            self.from = from
            self.take = take
            self.q = q
        }
    }
}

extension Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var groups: [Auth0.SynchronizedGroupPayload]

        public init(groups: [Auth0.SynchronizedGroupPayload]) {
            self.groups = groups
        }
    }
}

extension Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var groups: [Auth0.SynchronizedGroupPayload]

        public init(groups: [Auth0.SynchronizedGroupPayload]) {
            self.groups = groups
        }
    }
}

extension Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var groups: [Auth0.SynchronizedGroupSelectionId]

        public init(groups: [Auth0.SynchronizedGroupSelectionId]) {
            self.groups = groups
        }
    }
}
