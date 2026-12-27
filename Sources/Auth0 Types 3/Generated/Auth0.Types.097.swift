public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventGroupMemberAddedPreviousObjectGroup: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventGroupMemberAddedPreviousObjectGroup0(Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectGroup0)
        indirect case eventStreamCloudEventGroupMemberAddedPreviousObjectGroup1(Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectGroup1)
        indirect case eventStreamCloudEventGroupMemberAddedPreviousObjectGroup2(Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectGroup2)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectGroup {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("connection") {
                    return .eventStreamCloudEventGroupMemberAddedPreviousObjectGroup0(try Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectGroup0.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("organization") {
                    return .eventStreamCloudEventGroupMemberAddedPreviousObjectGroup1(try Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectGroup1.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tenant") {
                    return .eventStreamCloudEventGroupMemberAddedPreviousObjectGroup2(try Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectGroup2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventGroupMemberAddedPreviousObjectGroup0(let value): try Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectGroup0.coder.json(value)
                case .eventStreamCloudEventGroupMemberAddedPreviousObjectGroup1(let value): try Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectGroup1.coder.json(value)
                case .eventStreamCloudEventGroupMemberAddedPreviousObjectGroup2(let value): try Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectGroup2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
