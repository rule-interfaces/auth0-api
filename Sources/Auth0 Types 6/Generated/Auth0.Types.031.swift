public import Auth0_Types_1
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum CreateEventStreamResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamWebhookResponseContent(Auth0.EventStreamWebhookResponseContent)
        indirect case eventStreamEventBridgeResponseContent(Auth0.EventStreamEventBridgeResponseContent)
        indirect case eventStreamActionResponseContent(Auth0.EventStreamActionResponseContent)
        case other(JSON)
    }
}

extension Auth0.CreateEventStreamResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .eventStreamWebhookResponseContent(try Auth0.EventStreamWebhookResponseContent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .eventStreamEventBridgeResponseContent(try Auth0.EventStreamEventBridgeResponseContent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .eventStreamActionResponseContent(try Auth0.EventStreamActionResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamWebhookResponseContent(let value): try Auth0.EventStreamWebhookResponseContent.coder.json(value)
                case .eventStreamEventBridgeResponseContent(let value): try Auth0.EventStreamEventBridgeResponseContent.coder.json(value)
                case .eventStreamActionResponseContent(let value): try Auth0.EventStreamActionResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
