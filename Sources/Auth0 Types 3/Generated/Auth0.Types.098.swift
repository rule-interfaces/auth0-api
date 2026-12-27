public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventGroupMemberAddedPreviousObjectMember: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventGroupMemberAddedPreviousObjectMember0(Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectMember0)
        indirect case eventStreamCloudEventGroupMemberAddedPreviousObjectMember1(Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectMember1)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectMember {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["member_type"] == .string("connection") {
                    return .eventStreamCloudEventGroupMemberAddedPreviousObjectMember1(try Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectMember1.coder.parse(json: json))
                }
                if json.isObject && json["member_type"] == .string("user") {
                    return .eventStreamCloudEventGroupMemberAddedPreviousObjectMember0(try Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectMember0.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventGroupMemberAddedPreviousObjectMember0(let value): try Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectMember0.coder.json(value)
                case .eventStreamCloudEventGroupMemberAddedPreviousObjectMember1(let value): try Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectMember1.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
