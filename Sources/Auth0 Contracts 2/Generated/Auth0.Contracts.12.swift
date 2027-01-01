public import Async_Sequence
public import Auth0_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface

extension Auth0Contracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Auth0Contracts2.Events.Request.GetQuery) async throws(Auth0.Failure) -> Async.Sequence.Witness<Auth0.EventStreamSubscribeEventsResponseContent, Auth0.Failure>
        }
    }
}

extension Auth0Contracts2.Events: HTTP.Interface {}

extension Auth0Contracts2.Events.Get: HTTP.Streaming {
    public typealias Part = Auth0.EventStreamSubscribeEventsResponseContent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/events"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Query.form(Auth0Contracts2.Events.Request.GetQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.named) }
}

extension Auth0Contracts2.Events {
    public enum Request {}
}

extension Auth0Contracts2.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var from: String?
        public var fromTimestamp: String?
        public var eventType: [Auth0Contracts2.Events.Request.GetQuery.EventType]?

        public init(from: String? = nil, fromTimestamp: String? = nil, eventType: [Auth0Contracts2.Events.Request.GetQuery.EventType]? = nil) {
            self.from = from
            self.fromTimestamp = fromTimestamp
            self.eventType = eventType
        }
    }
}

extension Auth0Contracts2.Events.Request.GetQuery.EventType {
    public var description: String { rawValue }
}

extension Auth0Contracts2.Events.Request.GetQuery {
    public enum EventType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case connectionCreated = "connection.created"
        case connectionDeleted = "connection.deleted"
        case connectionUpdated = "connection.updated"
        case groupCreated = "group.created"
        case groupDeleted = "group.deleted"
        case groupMemberAdded = "group.member.added"
        case groupMemberDeleted = "group.member.deleted"
        case groupRoleAssigned = "group.role.assigned"
        case groupRoleDeleted = "group.role.deleted"
        case groupUpdated = "group.updated"
        case organizationConnectionAdded = "organization.connection.added"
        case organizationConnectionRemoved = "organization.connection.removed"
        case organizationConnectionUpdated = "organization.connection.updated"
        case organizationCreated = "organization.created"
        case organizationDeleted = "organization.deleted"
        case organizationGroupRoleAssigned = "organization.group.role.assigned"
        case organizationGroupRoleDeleted = "organization.group.role.deleted"
        case organizationMemberAdded = "organization.member.added"
        case organizationMemberDeleted = "organization.member.deleted"
        case organizationMemberRoleAssigned = "organization.member.role.assigned"
        case organizationMemberRoleDeleted = "organization.member.role.deleted"
        case organizationUpdated = "organization.updated"
        case userCreated = "user.created"
        case userDeleted = "user.deleted"
        case userUpdated = "user.updated"
    }
}
