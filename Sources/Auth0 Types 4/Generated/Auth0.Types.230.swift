public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventGroupRoleDeletedObjectGroup: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventGroupRoleDeletedObjectGroup0(Auth0.EventStreamCloudEventGroupRoleDeletedObjectGroup0)
        indirect case eventStreamCloudEventGroupRoleDeletedObjectGroup1(Auth0.EventStreamCloudEventGroupRoleDeletedObjectGroup1)
        indirect case eventStreamCloudEventGroupRoleDeletedObjectGroup2(Auth0.EventStreamCloudEventGroupRoleDeletedObjectGroup2)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventGroupRoleDeletedObjectGroup {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("connection") {
                    return .eventStreamCloudEventGroupRoleDeletedObjectGroup0(try Auth0.EventStreamCloudEventGroupRoleDeletedObjectGroup0.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("organization") {
                    return .eventStreamCloudEventGroupRoleDeletedObjectGroup1(try Auth0.EventStreamCloudEventGroupRoleDeletedObjectGroup1.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tenant") {
                    return .eventStreamCloudEventGroupRoleDeletedObjectGroup2(try Auth0.EventStreamCloudEventGroupRoleDeletedObjectGroup2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventGroupRoleDeletedObjectGroup0(let value): try Auth0.EventStreamCloudEventGroupRoleDeletedObjectGroup0.coder.json(value)
                case .eventStreamCloudEventGroupRoleDeletedObjectGroup1(let value): try Auth0.EventStreamCloudEventGroupRoleDeletedObjectGroup1.coder.json(value)
                case .eventStreamCloudEventGroupRoleDeletedObjectGroup2(let value): try Auth0.EventStreamCloudEventGroupRoleDeletedObjectGroup2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
