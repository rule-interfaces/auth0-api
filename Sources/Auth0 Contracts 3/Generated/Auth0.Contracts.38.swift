public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_4
public import Auth0_Types_5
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

extension Auth0Contracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var name: Auth0Contracts3.Organizations.Name { get }
            var search: Auth0Contracts3.Organizations.Search { get }
            var clientGrants: Auth0Contracts3.Organizations.ClientGrants { get }
            var clients: Auth0Contracts3.Organizations.Clients { get }
            var connections: Auth0Contracts3.Organizations.Connections { get }
            var discoveryDomains: Auth0Contracts3.Organizations.DiscoveryDomains { get }
            var enabledConnections: Auth0Contracts3.Organizations.EnabledConnections { get }
            var invitations: Auth0Contracts3.Organizations.Invitations { get }
            var members: Auth0Contracts3.Organizations.Members { get }
            var roles: Auth0Contracts3.Organizations.Roles { get }
            var groups: Auth0Contracts3.Organizations.Groups { get }
            func list(_ query: Auth0Contracts3.Organizations.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListOrganizationsResponseContent
            func create(_ request: Auth0Contracts3.Organizations.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateOrganizationResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetOrganizationResponseContent
            func update(id: String, _ request: Auth0Contracts3.Organizations.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateOrganizationResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.Organizations: HTTP.Interface {}

extension Auth0Contracts3.Organizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/organizations"
        HTTP.Query.form(Auth0Contracts3.Organizations.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.Organizations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/organizations"
        HTTP.Body.json(Auth0Contracts3.Organizations.Request.Create.self)
    }
}

extension Auth0Contracts3.Organizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/organizations/search")
        "api/v2/organizations"
        \.id
    }
}

extension Auth0Contracts3.Organizations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/organizations"
        \.id
        HTTP.Body.json(Auth0Contracts3.Organizations.Request.Update.self)
    }
}

extension Auth0Contracts3.Organizations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/organizations"
        \.id
    }
}

extension Auth0Contracts3.Organizations {
    public enum Request {}
}

extension Auth0Contracts3.Organizations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?
        public var from: String?
        public var take: Int64?
        public var sort: String?
        public var includeClientAssociationFor: String?

        public init(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil, from: String? = nil, take: Int64? = nil, sort: String? = nil, includeClientAssociationFor: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
            self.from = from
            self.take = take
            self.sort = sort
            self.includeClientAssociationFor = includeClientAssociationFor
        }
    }
}

extension Auth0Contracts3.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var displayName: String?
        public var branding: Auth0.OrganizationBranding?
        public var metadata: [String: String]?
        public var enabledConnections: [Auth0.ConnectionForOrganization]?
        public var tokenQuota: Auth0.CreateTokenQuota?
        public var thirdPartyClientAccess: Auth0Contracts3.Organizations.Request.Create.ThirdPartyClientAccess?
        public var isAppEntitlementActive: Bool?

        public init(
            name: String,
            displayName: String? = nil,
            branding: Auth0.OrganizationBranding? = nil,
            metadata: [String: String]? = nil,
            enabledConnections: [Auth0.ConnectionForOrganization]? = nil,
            tokenQuota: Auth0.CreateTokenQuota? = nil,
            thirdPartyClientAccess: Auth0Contracts3.Organizations.Request.Create.ThirdPartyClientAccess? = nil,
            isAppEntitlementActive: Bool? = nil
        ) {
            self.name = name
            self.displayName = displayName
            self.branding = branding
            self.metadata = metadata
            self.enabledConnections = enabledConnections
            self.tokenQuota = tokenQuota
            self.thirdPartyClientAccess = thirdPartyClientAccess
            self.isAppEntitlementActive = isAppEntitlementActive
        }
    }
}

extension Auth0Contracts3.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var name: String?
        public var branding: Auth0.OrganizationBranding?
        public var metadata: [String: String]?
        public var tokenQuota: Auth0.UpdateTokenQuota?
        public var thirdPartyClientAccess: Auth0Contracts3.Organizations.Request.Update.ThirdPartyClientAccess?
        public var isAppEntitlementActive: Bool?

        public init(
            displayName: String? = nil,
            name: String? = nil,
            branding: Auth0.OrganizationBranding? = nil,
            metadata: [String: String]? = nil,
            tokenQuota: Auth0.UpdateTokenQuota? = nil,
            thirdPartyClientAccess: Auth0Contracts3.Organizations.Request.Update.ThirdPartyClientAccess? = nil,
            isAppEntitlementActive: Bool? = nil
        ) {
            self.displayName = displayName
            self.name = name
            self.branding = branding
            self.metadata = metadata
            self.tokenQuota = tokenQuota
            self.thirdPartyClientAccess = thirdPartyClientAccess
            self.isAppEntitlementActive = isAppEntitlementActive
        }
    }
}

extension Auth0Contracts3.Organizations.Request.Create.ThirdPartyClientAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "allow": .allow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .allow: "allow"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts3.Organizations.Request.Create {
    public enum ThirdPartyClientAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case allow
        case other(String)
    }
}

extension Auth0Contracts3.Organizations.Request.Update.ThirdPartyClientAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "allow": .allow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .allow: "allow"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts3.Organizations.Request.Update {
    public enum ThirdPartyClientAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case allow
        case other(String)
    }
}
