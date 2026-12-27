public import Auth0_Types_1
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventGroupMemberAddedObjectMember: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventGroupMemberAddedObjectMember0(Auth0.EventStreamCloudEventGroupMemberAddedObjectMember0)
        indirect case eventStreamCloudEventGroupMemberAddedObjectMember1(Auth0.EventStreamCloudEventGroupMemberAddedObjectMember1)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventGroupMemberAddedObjectMember {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["member_type"] == .string("connection") {
                    return .eventStreamCloudEventGroupMemberAddedObjectMember1(try Auth0.EventStreamCloudEventGroupMemberAddedObjectMember1.coder.parse(json: json))
                }
                if json.isObject && json["member_type"] == .string("user") {
                    return .eventStreamCloudEventGroupMemberAddedObjectMember0(try Auth0.EventStreamCloudEventGroupMemberAddedObjectMember0.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventGroupMemberAddedObjectMember0(let value): try Auth0.EventStreamCloudEventGroupMemberAddedObjectMember0.coder.json(value)
                case .eventStreamCloudEventGroupMemberAddedObjectMember1(let value): try Auth0.EventStreamCloudEventGroupMemberAddedObjectMember1.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
