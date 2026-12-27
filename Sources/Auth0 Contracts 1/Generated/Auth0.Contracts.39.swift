public import Auth0_Types
public import Auth0_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Auth0Contracts1.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: Auth0Contracts1.Clients.Connections.Request.GetQuery) async throws(Auth0.Failure) -> Auth0.ListClientConnectionsResponseContent
        }
    }
}

extension Auth0Contracts1.Clients.Connections: HTTP.Interface {}

extension Auth0Contracts1.Clients.Connections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/clients"
        \.id
        "connections"
        HTTP.Query.form(Auth0Contracts1.Clients.Connections.Request.GetQuery.self)
    }
}

extension Auth0Contracts1.Clients.Connections {
    public enum Request {}
}

extension Auth0Contracts1.Clients.Connections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var strategy: [Auth0Contracts1.Clients.Connections.Request.GetQuery.Strategy]?
        public var from: String?
        public var take: Int64?
        public var fields: String?
        public var includeFields: Bool?

        public init(strategy: [Auth0Contracts1.Clients.Connections.Request.GetQuery.Strategy]? = nil, from: String? = nil, take: Int64? = nil, fields: String? = nil, includeFields: Bool? = nil) {
            self.strategy = strategy
            self.from = from
            self.take = take
            self.fields = fields
            self.includeFields = includeFields
        }
    }
}

extension Auth0Contracts1.Clients.Connections.Request.GetQuery.Strategy {
    public var description: String { rawValue }
}

extension Auth0Contracts1.Clients.Connections.Request.GetQuery {
    public enum Strategy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ad
        case adfs
        case amazon
        case apple
        case dropbox
        case bitbucket
        case auth0Oidc = "auth0-oidc"
        case auth0
        case baidu
        case bitly
        case box
        case custom
        case daccount
        case dwolla
        case email
        case evernoteSandbox = "evernote-sandbox"
        case evernote
        case exact
        case facebook
        case fitbit
        case github
        case googleApps = "google-apps"
        case googleOauth2 = "google-oauth2"
        case instagram
        case ip
        case line
        case linkedin
        case oauth1
        case oauth2
        case office365
        case oidc
        case okta
        case paypal
        case paypalSandbox = "paypal-sandbox"
        case pingfederate
        case planningcenter
        case salesforceCommunity = "salesforce-community"
        case salesforceSandbox = "salesforce-sandbox"
        case salesforce
        case samlp
        case sharepoint
        case shopify
        case shop
        case sms
        case soundcloud
        case thirtysevensignals
        case twitter
        case untappd
        case vkontakte
        case waad
        case weibo
        case windowslive
        case wordpress
        case yahoo
        case yandex
        case notionMcp = "notion-mcp"
        case asana
        case atlassian
        case cloudflareMcp = "cloudflare-mcp"
        case gitlab
        case hubspotMcp = "hubspot-mcp"
        case linearMcp = "linear-mcp"
        case sentryMcp = "sentry-mcp"
        case slack
        case auth0Adldap = "auth0-adldap"
    }
}
