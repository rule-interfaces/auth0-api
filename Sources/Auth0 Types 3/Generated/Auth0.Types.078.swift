public import Auth0_Types_1
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventGroupCreatedPreviousObject: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventGroupCreatedPreviousObject0(Auth0.EventStreamCloudEventGroupCreatedPreviousObject0)
        indirect case eventStreamCloudEventGroupCreatedPreviousObject1(Auth0.EventStreamCloudEventGroupCreatedPreviousObject1)
        indirect case eventStreamCloudEventGroupCreatedPreviousObject2(Auth0.EventStreamCloudEventGroupCreatedPreviousObject2)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventGroupCreatedPreviousObject {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("connection") {
                    return .eventStreamCloudEventGroupCreatedPreviousObject0(try Auth0.EventStreamCloudEventGroupCreatedPreviousObject0.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("organization") {
                    return .eventStreamCloudEventGroupCreatedPreviousObject1(try Auth0.EventStreamCloudEventGroupCreatedPreviousObject1.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tenant") {
                    return .eventStreamCloudEventGroupCreatedPreviousObject2(try Auth0.EventStreamCloudEventGroupCreatedPreviousObject2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventGroupCreatedPreviousObject0(let value): try Auth0.EventStreamCloudEventGroupCreatedPreviousObject0.coder.json(value)
                case .eventStreamCloudEventGroupCreatedPreviousObject1(let value): try Auth0.EventStreamCloudEventGroupCreatedPreviousObject1.coder.json(value)
                case .eventStreamCloudEventGroupCreatedPreviousObject2(let value): try Auth0.EventStreamCloudEventGroupCreatedPreviousObject2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
