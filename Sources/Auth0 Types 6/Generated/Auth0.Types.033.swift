public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum EventStreamDestinationPatch: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamWebhookDestination(Auth0.EventStreamWebhookDestination)
        indirect case eventStreamActionDestination(Auth0.EventStreamActionDestination)
        case other(JSON)
    }
}

extension Auth0.EventStreamDestinationPatch {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("webhook") { return .eventStreamWebhookDestination(try Auth0.EventStreamWebhookDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("action") { return .eventStreamActionDestination(try Auth0.EventStreamActionDestination.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamWebhookDestination(let value): try Auth0.EventStreamWebhookDestination.coder.json(value)
                case .eventStreamActionDestination(let value): try Auth0.EventStreamActionDestination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
