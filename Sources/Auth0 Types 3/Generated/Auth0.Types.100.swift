public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventGroupMemberDeletedPreviousObjectGroup: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventGroupMemberDeletedPreviousObjectGroup0(Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectGroup0)
        indirect case eventStreamCloudEventGroupMemberDeletedPreviousObjectGroup1(Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectGroup1)
        indirect case eventStreamCloudEventGroupMemberDeletedPreviousObjectGroup2(Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectGroup2)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectGroup {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("connection") {
                    return .eventStreamCloudEventGroupMemberDeletedPreviousObjectGroup0(try Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectGroup0.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("organization") {
                    return .eventStreamCloudEventGroupMemberDeletedPreviousObjectGroup1(try Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectGroup1.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tenant") {
                    return .eventStreamCloudEventGroupMemberDeletedPreviousObjectGroup2(try Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectGroup2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventGroupMemberDeletedPreviousObjectGroup0(let value): try Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectGroup0.coder.json(value)
                case .eventStreamCloudEventGroupMemberDeletedPreviousObjectGroup1(let value): try Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectGroup1.coder.json(value)
                case .eventStreamCloudEventGroupMemberDeletedPreviousObjectGroup2(let value): try Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectGroup2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
