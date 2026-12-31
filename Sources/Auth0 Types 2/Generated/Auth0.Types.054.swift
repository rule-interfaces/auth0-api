public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetGuardianFactorsProviderPushNotificationResponseContent: Hashable, Sendable, JSON.Coded {
        public var provider: Auth0.SetGuardianFactorsProviderPushNotificationResponseContent.Provider?

        public init(provider: Auth0.SetGuardianFactorsProviderPushNotificationResponseContent.Provider? = nil) {
            self.provider = provider
        }
    }
}

extension Auth0.SetGuardianFactorsProviderPushNotificationResponseContent.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "guardian": .guardian
            case "sns": .sns
            case "direct": .direct
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .guardian: "guardian"
        case .sns: "sns"
        case .direct: "direct"
        case .other(let value): value
        }
    }
}

extension Auth0.SetGuardianFactorsProviderPushNotificationResponseContent {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case guardian
        case sns
        case direct
        case other(String)
    }
}
