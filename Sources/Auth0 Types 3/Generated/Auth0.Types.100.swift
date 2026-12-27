public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventGroupMemberDeletedObjectMember: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventGroupMemberDeletedObjectMember0(Auth0.EventStreamCloudEventGroupMemberDeletedObjectMember0)
        indirect case eventStreamCloudEventGroupMemberDeletedObjectMember1(Auth0.EventStreamCloudEventGroupMemberDeletedObjectMember1)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventGroupMemberDeletedObjectMember {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["member_type"] == .string("connection") {
                    return .eventStreamCloudEventGroupMemberDeletedObjectMember1(try Auth0.EventStreamCloudEventGroupMemberDeletedObjectMember1.coder.parse(json: json))
                }
                if json.isObject && json["member_type"] == .string("user") {
                    return .eventStreamCloudEventGroupMemberDeletedObjectMember0(try Auth0.EventStreamCloudEventGroupMemberDeletedObjectMember0.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventGroupMemberDeletedObjectMember0(let value): try Auth0.EventStreamCloudEventGroupMemberDeletedObjectMember0.coder.json(value)
                case .eventStreamCloudEventGroupMemberDeletedObjectMember1(let value): try Auth0.EventStreamCloudEventGroupMemberDeletedObjectMember1.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
