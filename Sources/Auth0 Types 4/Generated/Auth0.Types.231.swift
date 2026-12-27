public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventGroupRoleDeletedPreviousObjectGroup: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventGroupRoleDeletedPreviousObjectGroup0(Auth0.EventStreamCloudEventGroupRoleDeletedPreviousObjectGroup0)
        indirect case eventStreamCloudEventGroupRoleDeletedPreviousObjectGroup1(Auth0.EventStreamCloudEventGroupRoleDeletedPreviousObjectGroup1)
        indirect case eventStreamCloudEventGroupRoleDeletedPreviousObjectGroup2(Auth0.EventStreamCloudEventGroupRoleDeletedPreviousObjectGroup2)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventGroupRoleDeletedPreviousObjectGroup {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("connection") {
                    return .eventStreamCloudEventGroupRoleDeletedPreviousObjectGroup0(try Auth0.EventStreamCloudEventGroupRoleDeletedPreviousObjectGroup0.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("organization") {
                    return .eventStreamCloudEventGroupRoleDeletedPreviousObjectGroup1(try Auth0.EventStreamCloudEventGroupRoleDeletedPreviousObjectGroup1.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tenant") {
                    return .eventStreamCloudEventGroupRoleDeletedPreviousObjectGroup2(try Auth0.EventStreamCloudEventGroupRoleDeletedPreviousObjectGroup2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventGroupRoleDeletedPreviousObjectGroup0(let value): try Auth0.EventStreamCloudEventGroupRoleDeletedPreviousObjectGroup0.coder.json(value)
                case .eventStreamCloudEventGroupRoleDeletedPreviousObjectGroup1(let value): try Auth0.EventStreamCloudEventGroupRoleDeletedPreviousObjectGroup1.coder.json(value)
                case .eventStreamCloudEventGroupRoleDeletedPreviousObjectGroup2(let value): try Auth0.EventStreamCloudEventGroupRoleDeletedPreviousObjectGroup2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
