public import Auth0_Types
public import Auth0_Types_1
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0Contracts2.EventStreams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Redeliver: Redeliver.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                id: String,
                _ request: Auth0Contracts2.EventStreams.Redeliver.RequestValues.CallAsFunction
            ) async throws(Auth0.Failure) -> Auth0.CreateEventStreamRedeliveryResponseContent
            func update(id: String, eventId: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts2.EventStreams.Redeliver: HTTP.Interface {}

extension Auth0Contracts2.EventStreams.Redeliver.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/event-streams"
        \.id
        "redeliver"
        HTTP.Body.json(Auth0Contracts2.EventStreams.Redeliver.RequestValues.CallAsFunction.self)
    }
}

extension Auth0Contracts2.EventStreams.Redeliver.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/event-streams"
        \.id
        "redeliver"
        \.eventId
    }
}

extension Auth0Contracts2.EventStreams.Redeliver {
    public enum RequestValues {}
}

extension Auth0Contracts2.EventStreams.Redeliver.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var dateFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var statuses: [String]?
        public var eventTypes: [Auth0Contracts2.EventStreams.Redeliver.RequestValues.CallAsFunction.EventTypes]?

        public init(
            dateFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            statuses: [String]? = nil,
            eventTypes: [Auth0Contracts2.EventStreams.Redeliver.RequestValues.CallAsFunction.EventTypes]? = nil
        ) {
            self.dateFrom = dateFrom
            self.dateTo = dateTo
            self.statuses = statuses
            self.eventTypes = eventTypes
        }
    }
}

extension Auth0Contracts2.EventStreams.Redeliver.RequestValues.CallAsFunction.EventTypes {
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

extension Auth0Contracts2.EventStreams.Redeliver.RequestValues.CallAsFunction {
    public enum EventTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
