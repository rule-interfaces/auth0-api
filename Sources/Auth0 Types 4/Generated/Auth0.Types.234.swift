public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventOrgGroupRoleAssignedObjectGroup: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventOrgGroupRoleAssignedObjectGroup0(Auth0.EventStreamCloudEventOrgGroupRoleAssignedObjectGroup0)
        indirect case eventStreamCloudEventOrgGroupRoleAssignedObjectGroup1(Auth0.EventStreamCloudEventOrgGroupRoleAssignedObjectGroup1)
        indirect case eventStreamCloudEventOrgGroupRoleAssignedObjectGroup2(Auth0.EventStreamCloudEventOrgGroupRoleAssignedObjectGroup2)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventOrgGroupRoleAssignedObjectGroup {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("connection") {
                    return .eventStreamCloudEventOrgGroupRoleAssignedObjectGroup0(try Auth0.EventStreamCloudEventOrgGroupRoleAssignedObjectGroup0.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("organization") {
                    return .eventStreamCloudEventOrgGroupRoleAssignedObjectGroup1(try Auth0.EventStreamCloudEventOrgGroupRoleAssignedObjectGroup1.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tenant") {
                    return .eventStreamCloudEventOrgGroupRoleAssignedObjectGroup2(try Auth0.EventStreamCloudEventOrgGroupRoleAssignedObjectGroup2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventOrgGroupRoleAssignedObjectGroup0(let value): try Auth0.EventStreamCloudEventOrgGroupRoleAssignedObjectGroup0.coder.json(value)
                case .eventStreamCloudEventOrgGroupRoleAssignedObjectGroup1(let value): try Auth0.EventStreamCloudEventOrgGroupRoleAssignedObjectGroup1.coder.json(value)
                case .eventStreamCloudEventOrgGroupRoleAssignedObjectGroup2(let value): try Auth0.EventStreamCloudEventOrgGroupRoleAssignedObjectGroup2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
