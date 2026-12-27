public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum PhoneProviderCredentials: Hashable, Sendable, JSON.Coded {
        indirect case twilioProviderCredentials(Auth0.TwilioProviderCredentials)
        indirect case customProviderCredentials(JSON)
        case other(JSON)
    }
}

extension Auth0.PhoneProviderCredentials {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Auth0.has(json, ["auth_token"]) { return .twilioProviderCredentials(try Auth0.TwilioProviderCredentials.coder.parse(json: json)) }
                if json.isObject { return .customProviderCredentials(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .twilioProviderCredentials(let value): try Auth0.TwilioProviderCredentials.coder.json(value)
                case .customProviderCredentials(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
