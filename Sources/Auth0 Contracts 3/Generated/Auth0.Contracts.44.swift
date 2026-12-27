public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prompts: Prompts.Interface, Sendable {
        public protocol Interface {
            var rendering: Auth0Contracts3.Prompts.Rendering { get }
            var customText: Auth0Contracts3.Prompts.CustomText { get }
            var partials: Auth0Contracts3.Prompts.Partials { get }
            var screen: Auth0Contracts3.Prompts.Screen { get }
            func get() async throws(Auth0.Failure) -> Auth0.GetSettingsResponseContent
            func update(_ request: Auth0Contracts3.Prompts.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateSettingsResponseContent
        }
    }
}

extension Auth0Contracts3.Prompts: HTTP.Interface {}

extension Auth0Contracts3.Prompts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/prompts"
    }
}

extension Auth0Contracts3.Prompts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/prompts"
        HTTP.Body.json(Auth0Contracts3.Prompts.Request.Update.self)
    }
}

extension Auth0Contracts3.Prompts {
    public enum Request {}
}

extension Auth0Contracts3.Prompts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var universalLoginExperience: Auth0Contracts3.Prompts.Request.Update.UniversalLoginExperience?
        public var identifierFirst: Bool?
        public var webauthnPlatformFirstFactor: Bool?

        public init(universalLoginExperience: Auth0Contracts3.Prompts.Request.Update.UniversalLoginExperience? = nil, identifierFirst: Bool? = nil, webauthnPlatformFirstFactor: Bool? = nil) {
            self.universalLoginExperience = universalLoginExperience
            self.identifierFirst = identifierFirst
            self.webauthnPlatformFirstFactor = webauthnPlatformFirstFactor
        }
    }
}

extension Auth0Contracts3.Prompts.Request.Update.UniversalLoginExperience {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "new": .new
            case "classic": .classic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "new"
        case .classic: "classic"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts3.Prompts.Request.Update {
    public enum UniversalLoginExperience: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case classic
        case other(String)
    }
}
