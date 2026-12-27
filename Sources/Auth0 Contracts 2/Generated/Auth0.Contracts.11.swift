public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_3
public import Auth0_Types_4
public import Auth0_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventStreams: EventStreams.Interface, Sendable {
        public protocol Interface {
            var deliveries: Auth0Contracts2.EventStreams.Deliveries { get }
            var redeliver: Auth0Contracts2.EventStreams.Redeliver { get }
            func list(_ query: Auth0Contracts2.EventStreams.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListEventStreamsResponseContent
            func create(_ request: Auth0Contracts2.EventStreams.Request.CreateBody) async throws(Auth0.Failure) -> Auth0.CreateEventStreamResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetEventStreamResponseContent
            func update(id: String, _ request: Auth0Contracts2.EventStreams.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateEventStreamResponseContent
            func delete(id: String) async throws(Auth0.Failure)
            func test(id: String, _ request: Auth0Contracts2.EventStreams.Request.Test) async throws(Auth0.Failure) -> Auth0.CreateEventStreamTestEventResponseContent
        }
    }
}

extension Auth0Contracts2.EventStreams: HTTP.Interface {}

extension Auth0Contracts2.EventStreams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/event-streams"
        HTTP.Query.form(Auth0Contracts2.EventStreams.Request.ListQuery.self)
    }
}

extension Auth0Contracts2.EventStreams.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/event-streams"
        HTTP.Body.json(Auth0Contracts2.EventStreams.Request.CreateBody.self)
    }
}

extension Auth0Contracts2.EventStreams.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/event-streams"
        \.id
    }
}

extension Auth0Contracts2.EventStreams.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/event-streams"
        \.id
        HTTP.Body.json(Auth0Contracts2.EventStreams.Request.Update.self)
    }
}

extension Auth0Contracts2.EventStreams.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/event-streams"
        \.id
    }
}

extension Auth0Contracts2.EventStreams.Test: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/event-streams"
        \.id
        "test"
        HTTP.Body.json(Auth0Contracts2.EventStreams.Request.Test.self)
    }
}

extension Auth0Contracts2.EventStreams {
    public enum Request {}
}

extension Auth0Contracts2.EventStreams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: String?
        public var take: Int64?

        public init(from: String? = nil, take: Int64? = nil) {
            self.from = from
            self.take = take
        }
    }
}

extension Auth0Contracts2.EventStreams.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case createEventStreamWebHookRequestContent(Auth0.CreateEventStreamWebHookRequestContent)
        indirect case createEventStreamEventBridgeRequestContent(Auth0.CreateEventStreamEventBridgeRequestContent)
        indirect case createEventStreamActionRequestContent(Auth0.CreateEventStreamActionRequestContent)
        case other(JSON)
    }
}

extension Auth0Contracts2.EventStreams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var subscriptions: [Auth0.EventStreamSubscription]?
        public var destination: Auth0.EventStreamDestinationPatch?
        public var status: Auth0Contracts2.EventStreams.Request.Update.Status?

        public init(
            name: String? = nil,
            subscriptions: [Auth0.EventStreamSubscription]? = nil,
            destination: Auth0.EventStreamDestinationPatch? = nil,
            status: Auth0Contracts2.EventStreams.Request.Update.Status? = nil
        ) {
            self.name = name
            self.subscriptions = subscriptions
            self.destination = destination
            self.status = status
        }
    }
}

extension Auth0Contracts2.EventStreams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        public var eventType: Auth0Contracts2.EventStreams.Request.Test.EventType
        public var data: JSON?

        public init(eventType: Auth0Contracts2.EventStreams.Request.Test.EventType, data: JSON? = nil) {
            self.eventType = eventType
            self.data = data
        }
    }
}

extension Auth0Contracts2.EventStreams.Request.CreateBody {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Auth0.has(json, ["destination"]) {
                    do throws(JSON.Error) {
                        return .createEventStreamWebHookRequestContent(try Auth0.CreateEventStreamWebHookRequestContent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Auth0.has(json, ["destination"]) {
                    do throws(JSON.Error) {
                        return .createEventStreamEventBridgeRequestContent(try Auth0.CreateEventStreamEventBridgeRequestContent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Auth0.has(json, ["destination"]) { return .createEventStreamActionRequestContent(try Auth0.CreateEventStreamActionRequestContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createEventStreamWebHookRequestContent(let value): try Auth0.CreateEventStreamWebHookRequestContent.coder.json(value)
                case .createEventStreamEventBridgeRequestContent(let value): try Auth0.CreateEventStreamEventBridgeRequestContent.coder.json(value)
                case .createEventStreamActionRequestContent(let value): try Auth0.CreateEventStreamActionRequestContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Auth0Contracts2.EventStreams.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.EventStreams.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Auth0Contracts2.EventStreams.Request.Test.EventType {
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

extension Auth0Contracts2.EventStreams.Request.Test {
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
