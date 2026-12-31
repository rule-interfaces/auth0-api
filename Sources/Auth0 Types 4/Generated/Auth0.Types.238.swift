public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup0(Auth0.EventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup0)
        indirect case eventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup1(Auth0.EventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup1)
        indirect case eventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup2(Auth0.EventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup2)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("connection") {
                    return .eventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup0(try Auth0.EventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup0.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("organization") {
                    return .eventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup1(try Auth0.EventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup1.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tenant") {
                    return .eventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup2(try Auth0.EventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup0(let value): try Auth0.EventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup0.coder.json(value)
                case .eventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup1(let value): try Auth0.EventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup1.coder.json(value)
                case .eventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup2(let value): try Auth0.EventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
