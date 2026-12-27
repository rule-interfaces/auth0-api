public import Auth0_Types_1
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventGroupMemberAddedObjectGroup: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventGroupMemberAddedObjectGroup0(Auth0.EventStreamCloudEventGroupMemberAddedObjectGroup0)
        indirect case eventStreamCloudEventGroupMemberAddedObjectGroup1(Auth0.EventStreamCloudEventGroupMemberAddedObjectGroup1)
        indirect case eventStreamCloudEventGroupMemberAddedObjectGroup2(Auth0.EventStreamCloudEventGroupMemberAddedObjectGroup2)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventGroupMemberAddedObjectGroup {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("connection") {
                    return .eventStreamCloudEventGroupMemberAddedObjectGroup0(try Auth0.EventStreamCloudEventGroupMemberAddedObjectGroup0.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("organization") {
                    return .eventStreamCloudEventGroupMemberAddedObjectGroup1(try Auth0.EventStreamCloudEventGroupMemberAddedObjectGroup1.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tenant") {
                    return .eventStreamCloudEventGroupMemberAddedObjectGroup2(try Auth0.EventStreamCloudEventGroupMemberAddedObjectGroup2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventGroupMemberAddedObjectGroup0(let value): try Auth0.EventStreamCloudEventGroupMemberAddedObjectGroup0.coder.json(value)
                case .eventStreamCloudEventGroupMemberAddedObjectGroup1(let value): try Auth0.EventStreamCloudEventGroupMemberAddedObjectGroup1.coder.json(value)
                case .eventStreamCloudEventGroupMemberAddedObjectGroup2(let value): try Auth0.EventStreamCloudEventGroupMemberAddedObjectGroup2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
