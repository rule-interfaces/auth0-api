public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts1.AttackProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PhoneProviderProtection: PhoneProviderProtection.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetPhoneProviderProtectionResponseContent
            func update(_ request: Auth0Contracts1.AttackProtection.PhoneProviderProtection.Request.Update) async throws(Auth0.Failure) -> Auth0.PatchPhoneProviderProtectionResponseContent
        }
    }
}

extension Auth0Contracts1.AttackProtection.PhoneProviderProtection: HTTP.Interface {}

extension Auth0Contracts1.AttackProtection.PhoneProviderProtection.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/attack-protection/phone-provider-protection"
    }
}

extension Auth0Contracts1.AttackProtection.PhoneProviderProtection.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/attack-protection/phone-provider-protection"
        HTTP.Body.json(Auth0Contracts1.AttackProtection.PhoneProviderProtection.Request.Update.self)
    }
}

extension Auth0Contracts1.AttackProtection.PhoneProviderProtection {
    public enum Request {}
}

extension Auth0Contracts1.AttackProtection.PhoneProviderProtection.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var type: Auth0Contracts1.AttackProtection.PhoneProviderProtection.Request.Update.TypeValue

        public init(type: Auth0Contracts1.AttackProtection.PhoneProviderProtection.Request.Update.TypeValue) {
            self.type = type
        }
    }
}

extension Auth0Contracts1.AttackProtection.PhoneProviderProtection.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exponential": .exponential
            case "default": .`default`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exponential: "exponential"
        case .`default`: "default"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts1.AttackProtection.PhoneProviderProtection.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exponential
        case `default`
        case other(String)
    }
}
