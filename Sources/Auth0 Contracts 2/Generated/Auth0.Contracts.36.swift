public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts2.Guardian.Factors.Phone {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SelectedProvider: SelectedProvider.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetGuardianFactorsProviderPhoneResponseContent
            func replace(_ request: Auth0Contracts2.Guardian.Factors.Phone.SelectedProvider.Request.Replace) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorsProviderPhoneResponseContent
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.Phone.SelectedProvider: HTTP.Interface {}

extension Auth0Contracts2.Guardian.Factors.Phone.SelectedProvider.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/guardian/factors/phone/selected-provider"
    }
}

extension Auth0Contracts2.Guardian.Factors.Phone.SelectedProvider.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/guardian/factors/phone/selected-provider"
        HTTP.Body.json(Auth0Contracts2.Guardian.Factors.Phone.SelectedProvider.Request.Replace.self)
    }
}

extension Auth0Contracts2.Guardian.Factors.Phone.SelectedProvider {
    public enum Request {}
}

extension Auth0Contracts2.Guardian.Factors.Phone.SelectedProvider.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var provider: Auth0Contracts2.Guardian.Factors.Phone.SelectedProvider.Request.Replace.Provider

        public init(provider: Auth0Contracts2.Guardian.Factors.Phone.SelectedProvider.Request.Replace.Provider) {
            self.provider = provider
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.Phone.SelectedProvider.Request.Replace.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auth0": .auth0
            case "twilio": .twilio
            case "phone-message-hook": .phoneMessageHook
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auth0: "auth0"
        case .twilio: "twilio"
        case .phoneMessageHook: "phone-message-hook"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.Phone.SelectedProvider.Request.Replace {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auth0
        case twilio
        case phoneMessageHook
        case other(String)
    }
}
