public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetEventStreamDeliveryHistoryResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var eventStreamId: String
        public let status: Auth0.GetEventStreamDeliveryHistoryResponseContent.Status
        public var eventType: Auth0.GetEventStreamDeliveryHistoryResponseContent.EventType
        public var attempts: [Auth0.EventStreamDeliveryAttempt]
        public var event: Auth0.EventStreamCloudEvent?

        public init(
            id: String,
            eventStreamId: String,
            eventType: Auth0.GetEventStreamDeliveryHistoryResponseContent.EventType,
            attempts: [Auth0.EventStreamDeliveryAttempt],
            event: Auth0.EventStreamCloudEvent? = nil
        ) {
            self.id = id
            self.eventStreamId = eventStreamId
            self.eventType = eventType
            self.attempts = attempts
            self.event = event
            self.status = .failed
        }

        private init(
            id: String,
            eventStreamId: String,
            status: Auth0.GetEventStreamDeliveryHistoryResponseContent.Status,
            eventType: Auth0.GetEventStreamDeliveryHistoryResponseContent.EventType,
            attempts: [Auth0.EventStreamDeliveryAttempt],
            event: Auth0.EventStreamCloudEvent?
        ) {
            self.id = id
            self.eventStreamId = eventStreamId
            self.status = status
            self.eventType = eventType
            self.attempts = attempts
            self.event = event
        }
    }
}

extension Auth0.GetEventStreamDeliveryHistoryResponseContent.Status {
    public var description: String { rawValue }
}

extension Auth0.GetEventStreamDeliveryHistoryResponseContent.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connection.created": .connectionCreated
            case "connection.deleted": .connectionDeleted
            case "connection.updated": .connectionUpdated
            case "group.created": .groupCreated
            case "group.deleted": .groupDeleted
            case "group.member.added": .groupMemberAdded
            case "group.member.deleted": .groupMemberDeleted
            case "group.role.assigned": .groupRoleAssigned
            case "group.role.deleted": .groupRoleDeleted
            case "group.updated": .groupUpdated
            case "organization.connection.added": .organizationConnectionAdded
            case "organization.connection.removed": .organizationConnectionRemoved
            case "organization.connection.updated": .organizationConnectionUpdated
            case "organization.created": .organizationCreated
            case "organization.deleted": .organizationDeleted
            case "organization.group.role.assigned": .organizationGroupRoleAssigned
            case "organization.group.role.deleted": .organizationGroupRoleDeleted
            case "organization.member.added": .organizationMemberAdded
            case "organization.member.deleted": .organizationMemberDeleted
            case "organization.member.role.assigned": .organizationMemberRoleAssigned
            case "organization.member.role.deleted": .organizationMemberRoleDeleted
            case "organization.updated": .organizationUpdated
            case "user.created": .userCreated
            case "user.deleted": .userDeleted
            case "user.updated": .userUpdated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connectionCreated: "connection.created"
        case .connectionDeleted: "connection.deleted"
        case .connectionUpdated: "connection.updated"
        case .groupCreated: "group.created"
        case .groupDeleted: "group.deleted"
        case .groupMemberAdded: "group.member.added"
        case .groupMemberDeleted: "group.member.deleted"
        case .groupRoleAssigned: "group.role.assigned"
        case .groupRoleDeleted: "group.role.deleted"
        case .groupUpdated: "group.updated"
        case .organizationConnectionAdded: "organization.connection.added"
        case .organizationConnectionRemoved: "organization.connection.removed"
        case .organizationConnectionUpdated: "organization.connection.updated"
        case .organizationCreated: "organization.created"
        case .organizationDeleted: "organization.deleted"
        case .organizationGroupRoleAssigned: "organization.group.role.assigned"
        case .organizationGroupRoleDeleted: "organization.group.role.deleted"
        case .organizationMemberAdded: "organization.member.added"
        case .organizationMemberDeleted: "organization.member.deleted"
        case .organizationMemberRoleAssigned: "organization.member.role.assigned"
        case .organizationMemberRoleDeleted: "organization.member.role.deleted"
        case .organizationUpdated: "organization.updated"
        case .userCreated: "user.created"
        case .userDeleted: "user.deleted"
        case .userUpdated: "user.updated"
        case .other(let value): value
        }
    }
}

extension Auth0.GetEventStreamDeliveryHistoryResponseContent {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension Auth0.GetEventStreamDeliveryHistoryResponseContent {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connectionCreated
        case connectionDeleted
        case connectionUpdated
        case groupCreated
        case groupDeleted
        case groupMemberAdded
        case groupMemberDeleted
        case groupRoleAssigned
        case groupRoleDeleted
        case groupUpdated
        case organizationConnectionAdded
        case organizationConnectionRemoved
        case organizationConnectionUpdated
        case organizationCreated
        case organizationDeleted
        case organizationGroupRoleAssigned
        case organizationGroupRoleDeleted
        case organizationMemberAdded
        case organizationMemberDeleted
        case organizationMemberRoleAssigned
        case organizationMemberRoleDeleted
        case organizationUpdated
        case userCreated
        case userDeleted
        case userUpdated
        case other(String)
    }
}
