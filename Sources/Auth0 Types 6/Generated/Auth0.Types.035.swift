public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum EventStreamSubscribeEventsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventConnectionCreated(Auth0.EventStreamCloudEventConnectionCreated)
        indirect case eventStreamCloudEventConnectionDeleted(Auth0.EventStreamCloudEventConnectionDeleted)
        indirect case eventStreamCloudEventConnectionUpdated(Auth0.EventStreamCloudEventConnectionUpdated)
        indirect case eventStreamCloudEventGroupCreated(Auth0.EventStreamCloudEventGroupCreated)
        indirect case eventStreamCloudEventGroupDeleted(Auth0.EventStreamCloudEventGroupDeleted)
        indirect case eventStreamCloudEventGroupMemberAdded(Auth0.EventStreamCloudEventGroupMemberAdded)
        indirect case eventStreamCloudEventGroupMemberDeleted(Auth0.EventStreamCloudEventGroupMemberDeleted)
        indirect case eventStreamCloudEventGroupRoleAssigned(Auth0.EventStreamCloudEventGroupRoleAssigned)
        indirect case eventStreamCloudEventGroupRoleDeleted(Auth0.EventStreamCloudEventGroupRoleDeleted)
        indirect case eventStreamCloudEventGroupUpdated(Auth0.EventStreamCloudEventGroupUpdated)
        indirect case eventStreamCloudEventOrgConnectionAdded(Auth0.EventStreamCloudEventOrgConnectionAdded)
        indirect case eventStreamCloudEventOrgConnectionRemoved(Auth0.EventStreamCloudEventOrgConnectionRemoved)
        indirect case eventStreamCloudEventOrgConnectionUpdated(Auth0.EventStreamCloudEventOrgConnectionUpdated)
        indirect case eventStreamCloudEventOrgCreated(Auth0.EventStreamCloudEventOrgCreated)
        indirect case eventStreamCloudEventOrgDeleted(Auth0.EventStreamCloudEventOrgDeleted)
        indirect case eventStreamCloudEventOrgGroupRoleAssigned(Auth0.EventStreamCloudEventOrgGroupRoleAssigned)
        indirect case eventStreamCloudEventOrgGroupRoleDeleted(Auth0.EventStreamCloudEventOrgGroupRoleDeleted)
        indirect case eventStreamCloudEventOrgMemberAdded(Auth0.EventStreamCloudEventOrgMemberAdded)
        indirect case eventStreamCloudEventOrgMemberDeleted(Auth0.EventStreamCloudEventOrgMemberDeleted)
        indirect case eventStreamCloudEventOrgMemberRoleAssigned(Auth0.EventStreamCloudEventOrgMemberRoleAssigned)
        indirect case eventStreamCloudEventOrgMemberRoleDeleted(Auth0.EventStreamCloudEventOrgMemberRoleDeleted)
        indirect case eventStreamCloudEventOrgUpdated(Auth0.EventStreamCloudEventOrgUpdated)
        indirect case eventStreamCloudEventUserCreated(Auth0.EventStreamCloudEventUserCreated)
        indirect case eventStreamCloudEventUserDeleted(Auth0.EventStreamCloudEventUserDeleted)
        indirect case eventStreamCloudEventUserUpdated(Auth0.EventStreamCloudEventUserUpdated)
        indirect case eventStreamCloudEventOffsetOnlyMessage(Auth0.EventStreamCloudEventOffsetOnlyMessage)
        case other(JSON)
    }
}

extension Auth0.EventStreamSubscribeEventsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["event"] == .string("connection.created") {
                    return .eventStreamCloudEventConnectionCreated(try Auth0.EventStreamCloudEventConnectionCreated.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("connection.deleted") {
                    return .eventStreamCloudEventConnectionDeleted(try Auth0.EventStreamCloudEventConnectionDeleted.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("connection.updated") {
                    return .eventStreamCloudEventConnectionUpdated(try Auth0.EventStreamCloudEventConnectionUpdated.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("group.created") { return .eventStreamCloudEventGroupCreated(try Auth0.EventStreamCloudEventGroupCreated.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("group.deleted") { return .eventStreamCloudEventGroupDeleted(try Auth0.EventStreamCloudEventGroupDeleted.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("group.member.added") {
                    return .eventStreamCloudEventGroupMemberAdded(try Auth0.EventStreamCloudEventGroupMemberAdded.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("group.member.deleted") {
                    return .eventStreamCloudEventGroupMemberDeleted(try Auth0.EventStreamCloudEventGroupMemberDeleted.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("group.role.assigned") {
                    return .eventStreamCloudEventGroupRoleAssigned(try Auth0.EventStreamCloudEventGroupRoleAssigned.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("group.role.deleted") {
                    return .eventStreamCloudEventGroupRoleDeleted(try Auth0.EventStreamCloudEventGroupRoleDeleted.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("group.updated") { return .eventStreamCloudEventGroupUpdated(try Auth0.EventStreamCloudEventGroupUpdated.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("organization.connection.added") {
                    return .eventStreamCloudEventOrgConnectionAdded(try Auth0.EventStreamCloudEventOrgConnectionAdded.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("organization.connection.removed") {
                    return .eventStreamCloudEventOrgConnectionRemoved(try Auth0.EventStreamCloudEventOrgConnectionRemoved.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("organization.connection.updated") {
                    return .eventStreamCloudEventOrgConnectionUpdated(try Auth0.EventStreamCloudEventOrgConnectionUpdated.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("organization.created") { return .eventStreamCloudEventOrgCreated(try Auth0.EventStreamCloudEventOrgCreated.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("organization.deleted") { return .eventStreamCloudEventOrgDeleted(try Auth0.EventStreamCloudEventOrgDeleted.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("organization.group.role.assigned") {
                    return .eventStreamCloudEventOrgGroupRoleAssigned(try Auth0.EventStreamCloudEventOrgGroupRoleAssigned.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("organization.group.role.deleted") {
                    return .eventStreamCloudEventOrgGroupRoleDeleted(try Auth0.EventStreamCloudEventOrgGroupRoleDeleted.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("organization.member.added") {
                    return .eventStreamCloudEventOrgMemberAdded(try Auth0.EventStreamCloudEventOrgMemberAdded.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("organization.member.deleted") {
                    return .eventStreamCloudEventOrgMemberDeleted(try Auth0.EventStreamCloudEventOrgMemberDeleted.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("organization.member.role.assigned") {
                    return .eventStreamCloudEventOrgMemberRoleAssigned(try Auth0.EventStreamCloudEventOrgMemberRoleAssigned.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("organization.member.role.deleted") {
                    return .eventStreamCloudEventOrgMemberRoleDeleted(try Auth0.EventStreamCloudEventOrgMemberRoleDeleted.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("organization.updated") { return .eventStreamCloudEventOrgUpdated(try Auth0.EventStreamCloudEventOrgUpdated.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("user.created") { return .eventStreamCloudEventUserCreated(try Auth0.EventStreamCloudEventUserCreated.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("user.deleted") { return .eventStreamCloudEventUserDeleted(try Auth0.EventStreamCloudEventUserDeleted.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("user.updated") { return .eventStreamCloudEventUserUpdated(try Auth0.EventStreamCloudEventUserUpdated.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("offset-only") {
                    return .eventStreamCloudEventOffsetOnlyMessage(try Auth0.EventStreamCloudEventOffsetOnlyMessage.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventConnectionCreated(let value): try Auth0.EventStreamCloudEventConnectionCreated.coder.json(value)
                case .eventStreamCloudEventConnectionDeleted(let value): try Auth0.EventStreamCloudEventConnectionDeleted.coder.json(value)
                case .eventStreamCloudEventConnectionUpdated(let value): try Auth0.EventStreamCloudEventConnectionUpdated.coder.json(value)
                case .eventStreamCloudEventGroupCreated(let value): try Auth0.EventStreamCloudEventGroupCreated.coder.json(value)
                case .eventStreamCloudEventGroupDeleted(let value): try Auth0.EventStreamCloudEventGroupDeleted.coder.json(value)
                case .eventStreamCloudEventGroupMemberAdded(let value): try Auth0.EventStreamCloudEventGroupMemberAdded.coder.json(value)
                case .eventStreamCloudEventGroupMemberDeleted(let value): try Auth0.EventStreamCloudEventGroupMemberDeleted.coder.json(value)
                case .eventStreamCloudEventGroupRoleAssigned(let value): try Auth0.EventStreamCloudEventGroupRoleAssigned.coder.json(value)
                case .eventStreamCloudEventGroupRoleDeleted(let value): try Auth0.EventStreamCloudEventGroupRoleDeleted.coder.json(value)
                case .eventStreamCloudEventGroupUpdated(let value): try Auth0.EventStreamCloudEventGroupUpdated.coder.json(value)
                case .eventStreamCloudEventOrgConnectionAdded(let value): try Auth0.EventStreamCloudEventOrgConnectionAdded.coder.json(value)
                case .eventStreamCloudEventOrgConnectionRemoved(let value): try Auth0.EventStreamCloudEventOrgConnectionRemoved.coder.json(value)
                case .eventStreamCloudEventOrgConnectionUpdated(let value): try Auth0.EventStreamCloudEventOrgConnectionUpdated.coder.json(value)
                case .eventStreamCloudEventOrgCreated(let value): try Auth0.EventStreamCloudEventOrgCreated.coder.json(value)
                case .eventStreamCloudEventOrgDeleted(let value): try Auth0.EventStreamCloudEventOrgDeleted.coder.json(value)
                case .eventStreamCloudEventOrgGroupRoleAssigned(let value): try Auth0.EventStreamCloudEventOrgGroupRoleAssigned.coder.json(value)
                case .eventStreamCloudEventOrgGroupRoleDeleted(let value): try Auth0.EventStreamCloudEventOrgGroupRoleDeleted.coder.json(value)
                case .eventStreamCloudEventOrgMemberAdded(let value): try Auth0.EventStreamCloudEventOrgMemberAdded.coder.json(value)
                case .eventStreamCloudEventOrgMemberDeleted(let value): try Auth0.EventStreamCloudEventOrgMemberDeleted.coder.json(value)
                case .eventStreamCloudEventOrgMemberRoleAssigned(let value): try Auth0.EventStreamCloudEventOrgMemberRoleAssigned.coder.json(value)
                case .eventStreamCloudEventOrgMemberRoleDeleted(let value): try Auth0.EventStreamCloudEventOrgMemberRoleDeleted.coder.json(value)
                case .eventStreamCloudEventOrgUpdated(let value): try Auth0.EventStreamCloudEventOrgUpdated.coder.json(value)
                case .eventStreamCloudEventUserCreated(let value): try Auth0.EventStreamCloudEventUserCreated.coder.json(value)
                case .eventStreamCloudEventUserDeleted(let value): try Auth0.EventStreamCloudEventUserDeleted.coder.json(value)
                case .eventStreamCloudEventUserUpdated(let value): try Auth0.EventStreamCloudEventUserUpdated.coder.json(value)
                case .eventStreamCloudEventOffsetOnlyMessage(let value): try Auth0.EventStreamCloudEventOffsetOnlyMessage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
