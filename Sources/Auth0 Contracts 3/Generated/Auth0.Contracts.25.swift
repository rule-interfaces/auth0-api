public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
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

extension Auth0Contracts3.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DiscoveryDomains: DiscoveryDomains.Interface, Sendable {
        public protocol Interface {
            var name: Auth0Contracts3.Organizations.DiscoveryDomains.Name { get }
            func list(id: String, _ query: Auth0Contracts3.Organizations.DiscoveryDomains.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListOrganizationDiscoveryDomainsResponseContent
            func create(id: String, _ request: Auth0Contracts3.Organizations.DiscoveryDomains.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateOrganizationDiscoveryDomainResponseContent
            func get(id: String, discoveryDomainId: String) async throws(Auth0.Failure) -> Auth0.GetOrganizationDiscoveryDomainResponseContent
            func update(
                id: String,
                discoveryDomainId: String,
                _ request: Auth0Contracts3.Organizations.DiscoveryDomains.Request.Update
            ) async throws(Auth0.Failure) -> Auth0.UpdateOrganizationDiscoveryDomainResponseContent
            func delete(id: String, discoveryDomainId: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.Organizations.DiscoveryDomains: HTTP.Interface {}

extension Auth0Contracts3.Organizations.DiscoveryDomains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/organizations/name/{}")
        "api/v2/organizations"
        \.id
        "discovery-domains"
        HTTP.Query.form(Auth0Contracts3.Organizations.DiscoveryDomains.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.Organizations.DiscoveryDomains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/organizations"
        \.id
        "discovery-domains"
        HTTP.Body.json(Auth0Contracts3.Organizations.DiscoveryDomains.Request.Create.self)
    }
}

extension Auth0Contracts3.Organizations.DiscoveryDomains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/organizations"
        \.id
        "discovery-domains"
        \.discoveryDomainId
    }
}

extension Auth0Contracts3.Organizations.DiscoveryDomains.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/organizations"
        \.id
        "discovery-domains"
        \.discoveryDomainId
        HTTP.Body.json(Auth0Contracts3.Organizations.DiscoveryDomains.Request.Update.self)
    }
}

extension Auth0Contracts3.Organizations.DiscoveryDomains.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/organizations"
        \.id
        "discovery-domains"
        \.discoveryDomainId
    }
}

extension Auth0Contracts3.Organizations.DiscoveryDomains {
    public enum Request {}
}

extension Auth0Contracts3.Organizations.DiscoveryDomains.Request {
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

extension Auth0Contracts3.Organizations.DiscoveryDomains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var status: Auth0Contracts3.Organizations.DiscoveryDomains.Request.Create.Status?
        public var useForOrganizationDiscovery: Bool?

        public init(domain: String, status: Auth0Contracts3.Organizations.DiscoveryDomains.Request.Create.Status? = nil, useForOrganizationDiscovery: Bool? = nil) {
            self.domain = domain
            self.status = status
            self.useForOrganizationDiscovery = useForOrganizationDiscovery
        }
    }
}

extension Auth0Contracts3.Organizations.DiscoveryDomains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: Auth0Contracts3.Organizations.DiscoveryDomains.Request.Update.Status?
        public var useForOrganizationDiscovery: Bool?

        public init(status: Auth0Contracts3.Organizations.DiscoveryDomains.Request.Update.Status? = nil, useForOrganizationDiscovery: Bool? = nil) {
            self.status = status
            self.useForOrganizationDiscovery = useForOrganizationDiscovery
        }
    }
}

extension Auth0Contracts3.Organizations.DiscoveryDomains.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts3.Organizations.DiscoveryDomains.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case verified
        case other(String)
    }
}

extension Auth0Contracts3.Organizations.DiscoveryDomains.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts3.Organizations.DiscoveryDomains.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case verified
        case other(String)
    }
}
