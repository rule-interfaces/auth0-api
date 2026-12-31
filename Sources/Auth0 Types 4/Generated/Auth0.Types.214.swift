public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventGroupUpdatedObject: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventGroupUpdatedObject0(Auth0.EventStreamCloudEventGroupUpdatedObject0)
        indirect case eventStreamCloudEventGroupUpdatedObject1(Auth0.EventStreamCloudEventGroupUpdatedObject1)
        indirect case eventStreamCloudEventGroupUpdatedObject2(Auth0.EventStreamCloudEventGroupUpdatedObject2)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventGroupUpdatedObject {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("connection") {
                    return .eventStreamCloudEventGroupUpdatedObject0(try Auth0.EventStreamCloudEventGroupUpdatedObject0.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("organization") {
                    return .eventStreamCloudEventGroupUpdatedObject1(try Auth0.EventStreamCloudEventGroupUpdatedObject1.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tenant") { return .eventStreamCloudEventGroupUpdatedObject2(try Auth0.EventStreamCloudEventGroupUpdatedObject2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventGroupUpdatedObject0(let value): try Auth0.EventStreamCloudEventGroupUpdatedObject0.coder.json(value)
                case .eventStreamCloudEventGroupUpdatedObject1(let value): try Auth0.EventStreamCloudEventGroupUpdatedObject1.coder.json(value)
                case .eventStreamCloudEventGroupUpdatedObject2(let value): try Auth0.EventStreamCloudEventGroupUpdatedObject2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
