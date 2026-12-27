public import Auth0_Types_1
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventGroupCreatedObject: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventGroupCreatedObject0(Auth0.EventStreamCloudEventGroupCreatedObject0)
        indirect case eventStreamCloudEventGroupCreatedObject1(Auth0.EventStreamCloudEventGroupCreatedObject1)
        indirect case eventStreamCloudEventGroupCreatedObject2(Auth0.EventStreamCloudEventGroupCreatedObject2)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventGroupCreatedObject {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("connection") {
                    return .eventStreamCloudEventGroupCreatedObject0(try Auth0.EventStreamCloudEventGroupCreatedObject0.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("organization") {
                    return .eventStreamCloudEventGroupCreatedObject1(try Auth0.EventStreamCloudEventGroupCreatedObject1.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tenant") { return .eventStreamCloudEventGroupCreatedObject2(try Auth0.EventStreamCloudEventGroupCreatedObject2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventGroupCreatedObject0(let value): try Auth0.EventStreamCloudEventGroupCreatedObject0.coder.json(value)
                case .eventStreamCloudEventGroupCreatedObject1(let value): try Auth0.EventStreamCloudEventGroupCreatedObject1.coder.json(value)
                case .eventStreamCloudEventGroupCreatedObject2(let value): try Auth0.EventStreamCloudEventGroupCreatedObject2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
