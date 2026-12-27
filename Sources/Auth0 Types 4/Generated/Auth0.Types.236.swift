public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventOrgGroupRoleDeletedObjectGroup: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventOrgGroupRoleDeletedObjectGroup0(Auth0.EventStreamCloudEventOrgGroupRoleDeletedObjectGroup0)
        indirect case eventStreamCloudEventOrgGroupRoleDeletedObjectGroup1(Auth0.EventStreamCloudEventOrgGroupRoleDeletedObjectGroup1)
        indirect case eventStreamCloudEventOrgGroupRoleDeletedObjectGroup2(Auth0.EventStreamCloudEventOrgGroupRoleDeletedObjectGroup2)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventOrgGroupRoleDeletedObjectGroup {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("connection") {
                    return .eventStreamCloudEventOrgGroupRoleDeletedObjectGroup0(try Auth0.EventStreamCloudEventOrgGroupRoleDeletedObjectGroup0.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("organization") {
                    return .eventStreamCloudEventOrgGroupRoleDeletedObjectGroup1(try Auth0.EventStreamCloudEventOrgGroupRoleDeletedObjectGroup1.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tenant") {
                    return .eventStreamCloudEventOrgGroupRoleDeletedObjectGroup2(try Auth0.EventStreamCloudEventOrgGroupRoleDeletedObjectGroup2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventOrgGroupRoleDeletedObjectGroup0(let value): try Auth0.EventStreamCloudEventOrgGroupRoleDeletedObjectGroup0.coder.json(value)
                case .eventStreamCloudEventOrgGroupRoleDeletedObjectGroup1(let value): try Auth0.EventStreamCloudEventOrgGroupRoleDeletedObjectGroup1.coder.json(value)
                case .eventStreamCloudEventOrgGroupRoleDeletedObjectGroup2(let value): try Auth0.EventStreamCloudEventOrgGroupRoleDeletedObjectGroup2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
