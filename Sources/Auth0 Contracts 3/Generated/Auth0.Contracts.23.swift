public import Auth0_Types
public import Auth0_Types_3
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
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: Auth0Contracts3.Organizations.Connections.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListOrganizationAllConnectionsResponseContent
            func create(id: String, _ request: Auth0Contracts3.Organizations.Connections.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateOrganizationAllConnectionResponseContent
            func get(id: String, connectionId: String) async throws(Auth0.Failure) -> Auth0.GetOrganizationAllConnectionResponseContent
            func update(
                id: String,
                connectionId: String,
                _ request: Auth0Contracts3.Organizations.Connections.Request.Update
            ) async throws(Auth0.Failure) -> Auth0.UpdateOrganizationAllConnectionResponseContent
            func delete(id: String, connectionId: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.Organizations.Connections: HTTP.Interface {}

extension Auth0Contracts3.Organizations.Connections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/organizations/name/{}")
        "api/v2/organizations"
        \.id
        "connections"
        HTTP.Query.form(Auth0Contracts3.Organizations.Connections.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.Organizations.Connections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/organizations"
        \.id
        "connections"
        HTTP.Body.json(Auth0Contracts3.Organizations.Connections.Request.Create.self)
    }
}

extension Auth0Contracts3.Organizations.Connections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/organizations"
        \.id
        "connections"
        \.connectionId
    }
}

extension Auth0Contracts3.Organizations.Connections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/organizations"
        \.id
        "connections"
        \.connectionId
        HTTP.Body.json(Auth0Contracts3.Organizations.Connections.Request.Update.self)
    }
}

extension Auth0Contracts3.Organizations.Connections.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/organizations"
        \.id
        "connections"
        \.connectionId
    }
}

extension Auth0Contracts3.Organizations.Connections {
    public enum Request {}
}

extension Auth0Contracts3.Organizations.Connections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?
        public var isEnabled: Bool?

        public init(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil, isEnabled: Bool? = nil) {
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
            self.isEnabled = isEnabled
        }
    }
}

extension Auth0Contracts3.Organizations.Connections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var organizationConnectionName: String?
        public var assignMembershipOnLogin: Bool?
        public var showAsButton: Bool?
        public var isSignupEnabled: Bool?
        public var organizationAccessLevel: Auth0Contracts3.Organizations.Connections.Request.Create.OrganizationAccessLevel?
        public var organizationMemberAccessLevel: Auth0Contracts3.Organizations.Connections.Request.Create.OrganizationMemberAccessLevel?
        public var isEnabled: Bool?

        public init(
            connectionId: String,
            organizationConnectionName: String? = nil,
            assignMembershipOnLogin: Bool? = nil,
            showAsButton: Bool? = nil,
            isSignupEnabled: Bool? = nil,
            organizationAccessLevel: Auth0Contracts3.Organizations.Connections.Request.Create.OrganizationAccessLevel? = nil,
            organizationMemberAccessLevel: Auth0Contracts3.Organizations.Connections.Request.Create.OrganizationMemberAccessLevel? = nil,
            isEnabled: Bool? = nil
        ) {
            self.connectionId = connectionId
            self.organizationConnectionName = organizationConnectionName
            self.assignMembershipOnLogin = assignMembershipOnLogin
            self.showAsButton = showAsButton
            self.isSignupEnabled = isSignupEnabled
            self.organizationAccessLevel = organizationAccessLevel
            self.organizationMemberAccessLevel = organizationMemberAccessLevel
            self.isEnabled = isEnabled
        }
    }
}

extension Auth0Contracts3.Organizations.Connections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var organizationConnectionName: String?
        public var assignMembershipOnLogin: Bool?
        public var showAsButton: Bool?
        public var isSignupEnabled: Bool?
        public var organizationAccessLevel: Auth0Contracts3.Organizations.Connections.Request.Update.OrganizationAccessLevel?
        public var organizationMemberAccessLevel: Auth0Contracts3.Organizations.Connections.Request.Update.OrganizationMemberAccessLevel?
        public var isEnabled: Bool?

        public init(
            organizationConnectionName: String? = nil,
            assignMembershipOnLogin: Bool? = nil,
            showAsButton: Bool? = nil,
            isSignupEnabled: Bool? = nil,
            organizationAccessLevel: Auth0Contracts3.Organizations.Connections.Request.Update.OrganizationAccessLevel? = nil,
            organizationMemberAccessLevel: Auth0Contracts3.Organizations.Connections.Request.Update.OrganizationMemberAccessLevel? = nil,
            isEnabled: Bool? = nil
        ) {
            self.organizationConnectionName = organizationConnectionName
            self.assignMembershipOnLogin = assignMembershipOnLogin
            self.showAsButton = showAsButton
            self.isSignupEnabled = isSignupEnabled
            self.organizationAccessLevel = organizationAccessLevel
            self.organizationMemberAccessLevel = organizationMemberAccessLevel
            self.isEnabled = isEnabled
        }
    }
}

extension Auth0Contracts3.Organizations.Connections.Request.Create.OrganizationAccessLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "readonly": .readonly
            case "limited": .limited
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .readonly: "readonly"
        case .limited: "limited"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts3.Organizations.Connections.Request.Create.OrganizationMemberAccessLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "readonly": .readonly
            case "limited": .limited
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .readonly: "readonly"
        case .limited: "limited"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts3.Organizations.Connections.Request.Create {
    public enum OrganizationAccessLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case readonly
        case limited
        case full
        case other(String)
    }
}

extension Auth0Contracts3.Organizations.Connections.Request.Create {
    public enum OrganizationMemberAccessLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case readonly
        case limited
        case full
        case other(String)
    }
}

extension Auth0Contracts3.Organizations.Connections.Request.Update.OrganizationAccessLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "readonly": .readonly
            case "limited": .limited
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .readonly: "readonly"
        case .limited: "limited"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts3.Organizations.Connections.Request.Update.OrganizationMemberAccessLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "readonly": .readonly
            case "limited": .limited
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .readonly: "readonly"
        case .limited: "limited"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts3.Organizations.Connections.Request.Update {
    public enum OrganizationAccessLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case readonly
        case limited
        case full
        case other(String)
    }
}

extension Auth0Contracts3.Organizations.Connections.Request.Update {
    public enum OrganizationMemberAccessLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case readonly
        case limited
        case full
        case other(String)
    }
}
