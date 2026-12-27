public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts4.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Identities: Identities.Interface, Sendable {
        public protocol Interface {
            func create(id: String, _ request: Auth0Contracts4.Users.Identities.Request.Create) async throws(Auth0.Failure) -> [Auth0.UserIdentity]
            func delete(id: String, provider: String, userId: String) async throws(Auth0.Failure) -> [Auth0Contracts4.Users.Identities.Reply.Delete]
        }
    }
}

extension Auth0Contracts4.Users.Identities: HTTP.Interface {}

extension Auth0Contracts4.Users.Identities.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/users"
        \.id
        "identities"
        HTTP.Body.json(Auth0Contracts4.Users.Identities.Request.Create.self)
    }
}

extension Auth0Contracts4.Users.Identities.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/users"
        \.id
        "identities"
        \.provider
        \.userId
    }
}

extension Auth0Contracts4.Users.Identities {
    public enum Request {}
}

extension Auth0Contracts4.Users.Identities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var provider: Auth0Contracts4.Users.Identities.Request.Create.Provider?
        public var connectionId: String?
        public var userId: Auth0.UserId?
        public var linkWith: String?

        public init(provider: Auth0Contracts4.Users.Identities.Request.Create.Provider? = nil, connectionId: String? = nil, userId: Auth0.UserId? = nil, linkWith: String? = nil) {
            self.provider = provider
            self.connectionId = connectionId
            self.userId = userId
            self.linkWith = linkWith
        }
    }
}

extension Auth0Contracts4.Users.Identities {
    public enum Reply {}
}

extension Auth0Contracts4.Users.Identities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var connection: String
        public var userId: Auth0.UserId
        public var provider: String
        @Named("isSocial")
        public var isSocial: Bool?
        public var accessToken: String?
        public var accessTokenSecret: String?
        public var refreshToken: String?
        @Named("profileData")
        public var profileData: Auth0.UserProfileData?

        public init(
            connection: String,
            userId: Auth0.UserId,
            provider: String,
            isSocial: Bool? = nil,
            accessToken: String? = nil,
            accessTokenSecret: String? = nil,
            refreshToken: String? = nil,
            profileData: Auth0.UserProfileData? = nil
        ) {
            self.connection = connection
            self.userId = userId
            self.provider = provider
            self.isSocial = isSocial
            self.accessToken = accessToken
            self.accessTokenSecret = accessTokenSecret
            self.refreshToken = refreshToken
            self.profileData = profileData
        }
    }
}

extension Auth0Contracts4.Users.Identities.Request.Create.Provider {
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
        case .other(let value): value
        }
    }
}

extension Auth0Contracts4.Users.Identities.Request.Create {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case other(String)
    }
}
