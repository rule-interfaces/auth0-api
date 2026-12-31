public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventGroupUpdatedPreviousObject: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventGroupUpdatedPreviousObject0(Auth0.EventStreamCloudEventGroupUpdatedPreviousObject0)
        indirect case eventStreamCloudEventGroupUpdatedPreviousObject1(Auth0.EventStreamCloudEventGroupUpdatedPreviousObject1)
        indirect case eventStreamCloudEventGroupUpdatedPreviousObject2(Auth0.EventStreamCloudEventGroupUpdatedPreviousObject2)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventGroupUpdatedPreviousObject {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("connection") {
                    return .eventStreamCloudEventGroupUpdatedPreviousObject0(try Auth0.EventStreamCloudEventGroupUpdatedPreviousObject0.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("organization") {
                    return .eventStreamCloudEventGroupUpdatedPreviousObject1(try Auth0.EventStreamCloudEventGroupUpdatedPreviousObject1.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tenant") {
                    return .eventStreamCloudEventGroupUpdatedPreviousObject2(try Auth0.EventStreamCloudEventGroupUpdatedPreviousObject2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventGroupUpdatedPreviousObject0(let value): try Auth0.EventStreamCloudEventGroupUpdatedPreviousObject0.coder.json(value)
                case .eventStreamCloudEventGroupUpdatedPreviousObject1(let value): try Auth0.EventStreamCloudEventGroupUpdatedPreviousObject1.coder.json(value)
                case .eventStreamCloudEventGroupUpdatedPreviousObject2(let value): try Auth0.EventStreamCloudEventGroupUpdatedPreviousObject2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
