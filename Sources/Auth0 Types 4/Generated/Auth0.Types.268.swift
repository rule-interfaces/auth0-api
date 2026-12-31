public import Auth0_Types_1
public import Auth0_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocial: Hashable, Sendable, JSON.Coded {
        public var connection: String
        public var userId: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocialUserId
        public var provider: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocial.Provider
        @Named("isSocial")
        public let isSocial: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocial.IsSocial
        @Named("profileData")
        public var profileData: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocialProfileData?

        public init(
            connection: String,
            userId: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocialUserId,
            provider: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocial.Provider,
            profileData: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocialProfileData? = nil
        ) {
            self.connection = connection
            self.userId = userId
            self.provider = provider
            self.profileData = profileData
            self.isSocial = .`true`
        }

        private init(
            connection: String,
            userId: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocialUserId,
            provider: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocial.Provider,
            isSocial: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocial.IsSocial,
            profileData: Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocialProfileData?
        ) {
            self.connection = connection
            self.userId = userId
            self.provider = provider
            self.isSocial = isSocial
            self.profileData = profileData
        }
    }
}

extension Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocial.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "amazon": .amazon
            case "apple": .apple
            case "dropbox": .dropbox
            case "bitbucket": .bitbucket
            case "auth0-oidc": .auth0Oidc
            case "baidu": .baidu
            case "bitly": .bitly
            case "box": .box
            case "daccount": .daccount
            case "dwolla": .dwolla
            case "evernote-sandbox": .evernoteSandbox
            case "evernote": .evernote
            case "exact": .exact
            case "facebook": .facebook
            case "fitbit": .fitbit
            case "github": .github
            case "google-oauth2": .googleOauth2
            case "instagram": .instagram
            case "line": .line
            case "linkedin": .linkedin
            case "oauth1": .oauth1
            case "oauth2": .oauth2
            case "paypal": .paypal
            case "paypal-sandbox": .paypalSandbox
            case "planningcenter": .planningcenter
            case "salesforce-community": .salesforceCommunity
            case "salesforce-sandbox": .salesforceSandbox
            case "salesforce": .salesforce
            case "shopify": .shopify
            case "soundcloud": .soundcloud
            case "thirtysevensignals": .thirtysevensignals
            case "twitter": .twitter
            case "untapped": .untapped
            case "vkontakte": .vkontakte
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
        case .amazon: "amazon"
        case .apple: "apple"
        case .dropbox: "dropbox"
        case .bitbucket: "bitbucket"
        case .auth0Oidc: "auth0-oidc"
        case .baidu: "baidu"
        case .bitly: "bitly"
        case .box: "box"
        case .daccount: "daccount"
        case .dwolla: "dwolla"
        case .evernoteSandbox: "evernote-sandbox"
        case .evernote: "evernote"
        case .exact: "exact"
        case .facebook: "facebook"
        case .fitbit: "fitbit"
        case .github: "github"
        case .googleOauth2: "google-oauth2"
        case .instagram: "instagram"
        case .line: "line"
        case .linkedin: "linkedin"
        case .oauth1: "oauth1"
        case .oauth2: "oauth2"
        case .paypal: "paypal"
        case .paypalSandbox: "paypal-sandbox"
        case .planningcenter: "planningcenter"
        case .salesforceCommunity: "salesforce-community"
        case .salesforceSandbox: "salesforce-sandbox"
        case .salesforce: "salesforce"
        case .shopify: "shopify"
        case .soundcloud: "soundcloud"
        case .thirtysevensignals: "thirtysevensignals"
        case .twitter: "twitter"
        case .untapped: "untapped"
        case .vkontakte: "vkontakte"
        case .weibo: "weibo"
        case .windowslive: "windowslive"
        case .wordpress: "wordpress"
        case .yahoo: "yahoo"
        case .yandex: "yandex"
        case .other(let value): value
        }
    }
}

extension Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocial.IsSocial {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocial {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazon
        case apple
        case dropbox
        case bitbucket
        case auth0Oidc
        case baidu
        case bitly
        case box
        case daccount
        case dwolla
        case evernoteSandbox
        case evernote
        case exact
        case facebook
        case fitbit
        case github
        case googleOauth2
        case instagram
        case line
        case linkedin
        case oauth1
        case oauth2
        case paypal
        case paypalSandbox
        case planningcenter
        case salesforceCommunity
        case salesforceSandbox
        case salesforce
        case shopify
        case soundcloud
        case thirtysevensignals
        case twitter
        case untapped
        case vkontakte
        case weibo
        case windowslive
        case wordpress
        case yahoo
        case yandex
        case other(String)
    }
}

extension Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocial {
    public enum IsSocial: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
