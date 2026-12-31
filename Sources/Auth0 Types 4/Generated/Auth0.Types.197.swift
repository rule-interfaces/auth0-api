public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum EventStreamWebhookAuthorizationResponse: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamWebhookBasicAuth(Auth0.EventStreamWebhookBasicAuth)
        indirect case eventStreamWebhookBearerAuth(Auth0.EventStreamWebhookBearerAuth)
        indirect case eventStreamWebhookCustomHeaderAuth(Auth0.EventStreamWebhookCustomHeaderAuth)
        case other(JSON)
    }
}

extension Auth0.EventStreamWebhookAuthorizationResponse {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["method"] == .string("basic") { return .eventStreamWebhookBasicAuth(try Auth0.EventStreamWebhookBasicAuth.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("custom_header") { return .eventStreamWebhookCustomHeaderAuth(try Auth0.EventStreamWebhookCustomHeaderAuth.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("bearer") { return .eventStreamWebhookBearerAuth(try Auth0.EventStreamWebhookBearerAuth.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamWebhookBasicAuth(let value): try Auth0.EventStreamWebhookBasicAuth.coder.json(value)
                case .eventStreamWebhookBearerAuth(let value): try Auth0.EventStreamWebhookBearerAuth.coder.json(value)
                case .eventStreamWebhookCustomHeaderAuth(let value): try Auth0.EventStreamWebhookCustomHeaderAuth.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
