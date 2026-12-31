public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventGroupMemberDeletedObjectGroup: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventGroupMemberDeletedObjectGroup0(Auth0.EventStreamCloudEventGroupMemberDeletedObjectGroup0)
        indirect case eventStreamCloudEventGroupMemberDeletedObjectGroup1(Auth0.EventStreamCloudEventGroupMemberDeletedObjectGroup1)
        indirect case eventStreamCloudEventGroupMemberDeletedObjectGroup2(Auth0.EventStreamCloudEventGroupMemberDeletedObjectGroup2)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventGroupMemberDeletedObjectGroup {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("connection") {
                    return .eventStreamCloudEventGroupMemberDeletedObjectGroup0(try Auth0.EventStreamCloudEventGroupMemberDeletedObjectGroup0.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("organization") {
                    return .eventStreamCloudEventGroupMemberDeletedObjectGroup1(try Auth0.EventStreamCloudEventGroupMemberDeletedObjectGroup1.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tenant") {
                    return .eventStreamCloudEventGroupMemberDeletedObjectGroup2(try Auth0.EventStreamCloudEventGroupMemberDeletedObjectGroup2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventGroupMemberDeletedObjectGroup0(let value): try Auth0.EventStreamCloudEventGroupMemberDeletedObjectGroup0.coder.json(value)
                case .eventStreamCloudEventGroupMemberDeletedObjectGroup1(let value): try Auth0.EventStreamCloudEventGroupMemberDeletedObjectGroup1.coder.json(value)
                case .eventStreamCloudEventGroupMemberDeletedObjectGroup2(let value): try Auth0.EventStreamCloudEventGroupMemberDeletedObjectGroup2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
