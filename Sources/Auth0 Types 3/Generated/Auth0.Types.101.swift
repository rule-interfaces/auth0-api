public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventGroupMemberDeletedPreviousObjectMember: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventGroupMemberDeletedPreviousObjectMember0(Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectMember0)
        indirect case eventStreamCloudEventGroupMemberDeletedPreviousObjectMember1(Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectMember1)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectMember {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["member_type"] == .string("connection") {
                    return .eventStreamCloudEventGroupMemberDeletedPreviousObjectMember1(try Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectMember1.coder.parse(json: json))
                }
                if json.isObject && json["member_type"] == .string("user") {
                    return .eventStreamCloudEventGroupMemberDeletedPreviousObjectMember0(try Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectMember0.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventGroupMemberDeletedPreviousObjectMember0(let value): try Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectMember0.coder.json(value)
                case .eventStreamCloudEventGroupMemberDeletedPreviousObjectMember1(let value): try Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectMember1.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
