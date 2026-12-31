public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup0(Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup0)
        indirect case eventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup1(Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup1)
        indirect case eventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup2(Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup2)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("connection") {
                    return .eventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup0(try Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup0.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("organization") {
                    return .eventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup1(try Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup1.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tenant") {
                    return .eventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup2(try Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup0(let value): try Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup0.coder.json(value)
                case .eventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup1(let value): try Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup1.coder.json(value)
                case .eventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup2(let value): try Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
