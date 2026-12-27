public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum PhoneProviderConfiguration: Hashable, Sendable, JSON.Coded {
        indirect case twilioProviderConfiguration(Auth0.TwilioProviderConfiguration)
        indirect case customProviderConfiguration(Auth0.CustomProviderConfiguration)
        case other(JSON)
    }
}

extension Auth0.PhoneProviderConfiguration {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Auth0.has(json, ["sid", "delivery_methods"]) { return .twilioProviderConfiguration(try Auth0.TwilioProviderConfiguration.coder.parse(json: json)) }
                if json.isObject && Auth0.has(json, ["delivery_methods"]) { return .customProviderConfiguration(try Auth0.CustomProviderConfiguration.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .twilioProviderConfiguration(let value): try Auth0.TwilioProviderConfiguration.coder.json(value)
                case .customProviderConfiguration(let value): try Auth0.CustomProviderConfiguration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
