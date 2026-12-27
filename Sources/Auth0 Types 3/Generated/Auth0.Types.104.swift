public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventGroupRoleAssignedPreviousObjectGroup: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventGroupRoleAssignedPreviousObjectGroup0(Auth0.EventStreamCloudEventGroupRoleAssignedPreviousObjectGroup0)
        indirect case eventStreamCloudEventGroupRoleAssignedPreviousObjectGroup1(Auth0.EventStreamCloudEventGroupRoleAssignedPreviousObjectGroup1)
        indirect case eventStreamCloudEventGroupRoleAssignedPreviousObjectGroup2(Auth0.EventStreamCloudEventGroupRoleAssignedPreviousObjectGroup2)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventGroupRoleAssignedPreviousObjectGroup {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("connection") {
                    return .eventStreamCloudEventGroupRoleAssignedPreviousObjectGroup0(try Auth0.EventStreamCloudEventGroupRoleAssignedPreviousObjectGroup0.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("organization") {
                    return .eventStreamCloudEventGroupRoleAssignedPreviousObjectGroup1(try Auth0.EventStreamCloudEventGroupRoleAssignedPreviousObjectGroup1.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tenant") {
                    return .eventStreamCloudEventGroupRoleAssignedPreviousObjectGroup2(try Auth0.EventStreamCloudEventGroupRoleAssignedPreviousObjectGroup2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventGroupRoleAssignedPreviousObjectGroup0(let value): try Auth0.EventStreamCloudEventGroupRoleAssignedPreviousObjectGroup0.coder.json(value)
                case .eventStreamCloudEventGroupRoleAssignedPreviousObjectGroup1(let value): try Auth0.EventStreamCloudEventGroupRoleAssignedPreviousObjectGroup1.coder.json(value)
                case .eventStreamCloudEventGroupRoleAssignedPreviousObjectGroup2(let value): try Auth0.EventStreamCloudEventGroupRoleAssignedPreviousObjectGroup2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
