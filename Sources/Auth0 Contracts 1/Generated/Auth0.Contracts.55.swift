public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_3
public import Auth0_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            var clients: Auth0Contracts1.Connections.Clients { get }
            var directoryProvisioning: Auth0Contracts1.Connections.DirectoryProvisioning { get }
            var keys: Auth0Contracts1.Connections.Keys { get }
            var scimConfiguration: Auth0Contracts1.Connections.ScimConfiguration { get }
            var status: Auth0Contracts1.Connections.Status { get }
            var users: Auth0Contracts1.Connections.Users { get }
            func list(_ query: Auth0Contracts1.Connections.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListConnectionsResponseContent
            func create(_ request: Auth0Contracts1.Connections.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateConnectionResponseContent
            func get(id: String, _ query: Auth0Contracts1.Connections.Request.GetQuery) async throws(Auth0.Failure) -> Auth0.GetConnectionResponseContent
            func update(id: String, _ request: Auth0Contracts1.Connections.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateConnectionResponseContent
            func delete(id: String) async throws(Auth0.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension Auth0Contracts1.Connections: HTTP.Interface {}

extension Auth0Contracts1.Connections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/connections"
        HTTP.Query.form(Auth0Contracts1.Connections.Request.ListQuery.self)
    }
}

extension Auth0Contracts1.Connections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/connections"
        HTTP.Body.json(Auth0Contracts1.Connections.Request.Create.self)
    }
}

extension Auth0Contracts1.Connections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/connections"
        \.id
        HTTP.Query.form(Auth0Contracts1.Connections.Request.GetQuery.self)
    }
}

extension Auth0Contracts1.Connections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/connections"
        \.id
        HTTP.Body.json(Auth0Contracts1.Connections.Request.Update.self)
    }
}

extension Auth0Contracts1.Connections.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/connections"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Auth0.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Auth0.Failure.refusal)
    }
}

extension Auth0Contracts1.Connections {
    public enum Request {}
}

extension Auth0Contracts1.Connections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var includeTotals: Bool?
        public var from: String?
        public var take: Int64?
        public var strategy: [Auth0Contracts1.Connections.Request.ListQuery.Strategy]?
        public var name: String?
        public var fields: String?
        public var includeFields: Bool?

        public init(
            perPage: Int64? = nil,
            page: Int64? = nil,
            includeTotals: Bool? = nil,
            from: String? = nil,
            take: Int64? = nil,
            strategy: [Auth0Contracts1.Connections.Request.ListQuery.Strategy]? = nil,
            name: String? = nil,
            fields: String? = nil,
            includeFields: Bool? = nil
        ) {
            self.perPage = perPage
            self.page = page
            self.includeTotals = includeTotals
            self.from = from
            self.take = take
            self.strategy = strategy
            self.name = name
            self.fields = fields
            self.includeFields = includeFields
        }
    }
}

extension Auth0Contracts1.Connections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var strategy: Auth0Contracts1.Connections.Request.Create.Strategy
        public var displayName: String?
        public var options: Auth0.ConnectionPropertiesOptions?
        public var enabledClients: [String]?
        public var isDomainConnection: Bool?
        public var showAsButton: Bool?
        public var realms: [String]?
        public var metadata: [String: String?]?
        public var authentication: Auth0.ConnectionAuthenticationPurpose?
        public var connectedAccounts: Auth0.ConnectionConnectedAccountsPurpose?
        public var crossAppAccessRequestingApp: Auth0.CrossAppAccessRequestingApp?
        public var crossAppAccessResourceApp: Auth0.CreateCrossAppAccessResourceApp?

        @inline(never)
        public init(
            name: String,
            strategy: Auth0Contracts1.Connections.Request.Create.Strategy,
            displayName: String? = nil,
            options: Auth0.ConnectionPropertiesOptions? = nil,
            enabledClients: [String]? = nil,
            isDomainConnection: Bool? = nil,
            showAsButton: Bool? = nil,
            realms: [String]? = nil,
            metadata: [String: String?]? = nil,
            authentication: Auth0.ConnectionAuthenticationPurpose? = nil,
            connectedAccounts: Auth0.ConnectionConnectedAccountsPurpose? = nil,
            crossAppAccessRequestingApp: Auth0.CrossAppAccessRequestingApp? = nil,
            crossAppAccessResourceApp: Auth0.CreateCrossAppAccessResourceApp? = nil
        ) {
            self.name = name
            self.strategy = strategy
            self.displayName = displayName
            self.options = options
            self.enabledClients = enabledClients
            self.isDomainConnection = isDomainConnection
            self.showAsButton = showAsButton
            self.realms = realms
            self.metadata = metadata
            self.authentication = authentication
            self.connectedAccounts = connectedAccounts
            self.crossAppAccessRequestingApp = crossAppAccessRequestingApp
            self.crossAppAccessResourceApp = crossAppAccessResourceApp
        }
    }
}

extension Auth0Contracts1.Connections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var includeFields: Bool?

        public init(fields: String? = nil, includeFields: Bool? = nil) {
            self.fields = fields
            self.includeFields = includeFields
        }
    }
}

extension Auth0Contracts1.Connections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var options: Auth0.UpdateConnectionOptions?
        public var enabledClients: [String]?
        public var isDomainConnection: Bool?
        public var showAsButton: Bool?
        public var realms: [String]?
        public var metadata: [String: String?]?
        public var authentication: Auth0.ConnectionAuthenticationPurpose?
        public var connectedAccounts: Auth0.ConnectionConnectedAccountsPurpose?
        public var crossAppAccessRequestingApp: Auth0.CrossAppAccessRequestingApp?
        public var crossAppAccessResourceApp: Auth0.UpdateCrossAppAccessResourceApp?

        @inline(never)
        public init(
            displayName: String? = nil,
            options: Auth0.UpdateConnectionOptions? = nil,
            enabledClients: [String]? = nil,
            isDomainConnection: Bool? = nil,
            showAsButton: Bool? = nil,
            realms: [String]? = nil,
            metadata: [String: String?]? = nil,
            authentication: Auth0.ConnectionAuthenticationPurpose? = nil,
            connectedAccounts: Auth0.ConnectionConnectedAccountsPurpose? = nil,
            crossAppAccessRequestingApp: Auth0.CrossAppAccessRequestingApp? = nil,
            crossAppAccessResourceApp: Auth0.UpdateCrossAppAccessResourceApp? = nil
        ) {
            self.displayName = displayName
            self.options = options
            self.enabledClients = enabledClients
            self.isDomainConnection = isDomainConnection
            self.showAsButton = showAsButton
            self.realms = realms
            self.metadata = metadata
            self.authentication = authentication
            self.connectedAccounts = connectedAccounts
            self.crossAppAccessRequestingApp = crossAppAccessRequestingApp
            self.crossAppAccessResourceApp = crossAppAccessResourceApp
        }
    }
}

extension Auth0Contracts1.Connections.Request.ListQuery.Strategy {
    public var description: String { rawValue }
}

extension Auth0Contracts1.Connections.Request.ListQuery {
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

extension Auth0Contracts1.Connections.Request.Create.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ad": .ad
            case "adfs": .adfs
            case "amazon": .amazon
            case "apple": .apple
            case "dropbox": .dropbox
            case "bitbucket": .bitbucket
            case "auth0-oidc": .auth0Oidc
            case "auth0": .auth0
            case "baidu": .baidu
            case "bitly": .bitly
            case "box": .box
            case "custom": .custom
            case "daccount": .daccount
            case "dwolla": .dwolla
            case "email": .email
            case "evernote-sandbox": .evernoteSandbox
            case "evernote": .evernote
            case "exact": .exact
            case "facebook": .facebook
            case "fitbit": .fitbit
            case "github": .github
            case "google-apps": .googleApps
            case "google-oauth2": .googleOauth2
            case "instagram": .instagram
            case "ip": .ip
            case "line": .line
            case "linkedin": .linkedin
            case "oauth1": .oauth1
            case "oauth2": .oauth2
            case "office365": .office365
            case "oidc": .oidc
            case "okta": .okta
            case "paypal": .paypal
            case "paypal-sandbox": .paypalSandbox
            case "pingfederate": .pingfederate
            case "planningcenter": .planningcenter
            case "salesforce-community": .salesforceCommunity
            case "salesforce-sandbox": .salesforceSandbox
            case "salesforce": .salesforce
            case "samlp": .samlp
            case "sharepoint": .sharepoint
            case "shopify": .shopify
            case "shop": .shop
            case "sms": .sms
            case "soundcloud": .soundcloud
            case "thirtysevensignals": .thirtysevensignals
            case "twitter": .twitter
            case "untappd": .untappd
            case "vkontakte": .vkontakte
            case "waad": .waad
            case "weibo": .weibo
            case "windowslive": .windowslive
            case "wordpress": .wordpress
            case "yahoo": .yahoo
            case "yandex": .yandex
            case "notion-mcp": .notionMcp
            case "asana": .asana
            case "atlassian": .atlassian
            case "cloudflare-mcp": .cloudflareMcp
            case "gitlab": .gitlab
            case "hubspot-mcp": .hubspotMcp
            case "linear-mcp": .linearMcp
            case "sentry-mcp": .sentryMcp
            case "slack": .slack
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ad: "ad"
        case .adfs: "adfs"
        case .amazon: "amazon"
        case .apple: "apple"
        case .dropbox: "dropbox"
        case .bitbucket: "bitbucket"
        case .auth0Oidc: "auth0-oidc"
        case .auth0: "auth0"
        case .baidu: "baidu"
        case .bitly: "bitly"
        case .box: "box"
        case .custom: "custom"
        case .daccount: "daccount"
        case .dwolla: "dwolla"
        case .email: "email"
        case .evernoteSandbox: "evernote-sandbox"
        case .evernote: "evernote"
        case .exact: "exact"
        case .facebook: "facebook"
        case .fitbit: "fitbit"
        case .github: "github"
        case .googleApps: "google-apps"
        case .googleOauth2: "google-oauth2"
        case .instagram: "instagram"
        case .ip: "ip"
        case .line: "line"
        case .linkedin: "linkedin"
        case .oauth1: "oauth1"
        case .oauth2: "oauth2"
        case .office365: "office365"
        case .oidc: "oidc"
        case .okta: "okta"
        case .paypal: "paypal"
        case .paypalSandbox: "paypal-sandbox"
        case .pingfederate: "pingfederate"
        case .planningcenter: "planningcenter"
        case .salesforceCommunity: "salesforce-community"
        case .salesforceSandbox: "salesforce-sandbox"
        case .salesforce: "salesforce"
        case .samlp: "samlp"
        case .sharepoint: "sharepoint"
        case .shopify: "shopify"
        case .shop: "shop"
        case .sms: "sms"
        case .soundcloud: "soundcloud"
        case .thirtysevensignals: "thirtysevensignals"
        case .twitter: "twitter"
        case .untappd: "untappd"
        case .vkontakte: "vkontakte"
        case .waad: "waad"
        case .weibo: "weibo"
        case .windowslive: "windowslive"
        case .wordpress: "wordpress"
        case .yahoo: "yahoo"
        case .yandex: "yandex"
        case .notionMcp: "notion-mcp"
        case .asana: "asana"
        case .atlassian: "atlassian"
        case .cloudflareMcp: "cloudflare-mcp"
        case .gitlab: "gitlab"
        case .hubspotMcp: "hubspot-mcp"
        case .linearMcp: "linear-mcp"
        case .sentryMcp: "sentry-mcp"
        case .slack: "slack"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts1.Connections.Request.Create {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ad
        case adfs
        case amazon
        case apple
        case dropbox
        case bitbucket
        case auth0Oidc
        case auth0
        case baidu
        case bitly
        case box
        case custom
        case daccount
        case dwolla
        case email
        case evernoteSandbox
        case evernote
        case exact
        case facebook
        case fitbit
        case github
        case googleApps
        case googleOauth2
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
        case paypalSandbox
        case pingfederate
        case planningcenter
        case salesforceCommunity
        case salesforceSandbox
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
        case notionMcp
        case asana
        case atlassian
        case cloudflareMcp
        case gitlab
        case hubspotMcp
        case linearMcp
        case sentryMcp
        case slack
        case other(String)
    }
}
