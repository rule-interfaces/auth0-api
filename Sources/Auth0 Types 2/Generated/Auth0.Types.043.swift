public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetGuardianFactorsProviderPhoneResponseContent: Hashable, Sendable, JSON.Coded {
        public var provider: Auth0.GetGuardianFactorsProviderPhoneResponseContent.Provider?

        public init(provider: Auth0.GetGuardianFactorsProviderPhoneResponseContent.Provider? = nil) {
            self.provider = provider
        }
    }
}

extension Auth0.GetGuardianFactorsProviderPhoneResponseContent.Provider {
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

extension Auth0.GetGuardianFactorsProviderPhoneResponseContent {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auth0
        case twilio
        case phoneMessageHook
        case other(String)
    }
}
