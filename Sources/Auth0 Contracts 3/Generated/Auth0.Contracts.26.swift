public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_6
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

extension Auth0Contracts3.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EnabledConnections: EnabledConnections.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: Auth0Contracts3.Organizations.EnabledConnections.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListOrganizationConnectionsResponseContent
            func create(id: String, _ request: Auth0Contracts3.Organizations.EnabledConnections.Request.Create) async throws(Auth0.Failure) -> Auth0.AddOrganizationConnectionResponseContent
            func get(id: String, connectionId: String) async throws(Auth0.Failure) -> Auth0.GetOrganizationConnectionResponseContent
            func update(
                id: String,
                connectionId: String,
                _ request: Auth0Contracts3.Organizations.EnabledConnections.Request.Update
            ) async throws(Auth0.Failure) -> Auth0.UpdateOrganizationConnectionResponseContent
            func delete(id: String, connectionId: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.Organizations.EnabledConnections: HTTP.Interface {}

extension Auth0Contracts3.Organizations.EnabledConnections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/organizations/name/{}")
        "api/v2/organizations"
        \.id
        "enabled_connections"
        HTTP.Query.form(Auth0Contracts3.Organizations.EnabledConnections.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.Organizations.EnabledConnections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/organizations"
        \.id
        "enabled_connections"
        HTTP.Body.json(Auth0Contracts3.Organizations.EnabledConnections.Request.Create.self)
    }
}

extension Auth0Contracts3.Organizations.EnabledConnections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/organizations"
        \.id
        "enabled_connections"
        \.connectionId
    }
}

extension Auth0Contracts3.Organizations.EnabledConnections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/organizations"
        \.id
        "enabled_connections"
        \.connectionId
        HTTP.Body.json(Auth0Contracts3.Organizations.EnabledConnections.Request.Update.self)
    }
}

extension Auth0Contracts3.Organizations.EnabledConnections.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/organizations"
        \.id
        "enabled_connections"
        \.connectionId
    }
}

extension Auth0Contracts3.Organizations.EnabledConnections {
    public enum Request {}
}

extension Auth0Contracts3.Organizations.EnabledConnections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?

        public init(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil) {
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
        }
    }
}

extension Auth0Contracts3.Organizations.EnabledConnections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var assignMembershipOnLogin: Bool?
        public var isSignupEnabled: Bool?
        public var showAsButton: Bool?

        public init(connectionId: String, assignMembershipOnLogin: Bool? = nil, isSignupEnabled: Bool? = nil, showAsButton: Bool? = nil) {
            self.connectionId = connectionId
            self.assignMembershipOnLogin = assignMembershipOnLogin
            self.isSignupEnabled = isSignupEnabled
            self.showAsButton = showAsButton
        }
    }
}

extension Auth0Contracts3.Organizations.EnabledConnections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var assignMembershipOnLogin: Bool?
        public var isSignupEnabled: Bool?
        public var showAsButton: Bool?

        public init(assignMembershipOnLogin: Bool? = nil, isSignupEnabled: Bool? = nil, showAsButton: Bool? = nil) {
            self.assignMembershipOnLogin = assignMembershipOnLogin
            self.isSignupEnabled = isSignupEnabled
            self.showAsButton = showAsButton
        }
    }
}
