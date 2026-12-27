public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_5
public import Auth0_Types_6
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LogStreams: LogStreams.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Auth0.Failure) -> [Auth0.LogStreamResponseSchema]
            func create(_ request: Auth0.CreateLogStreamRequestContent) async throws(Auth0.Failure) -> Auth0.CreateLogStreamResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetLogStreamResponseContent
            func update(id: String, _ request: Auth0Contracts3.LogStreams.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateLogStreamResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts3.LogStreams: HTTP.Interface {}

extension Auth0Contracts3.LogStreams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/log-streams"
    }
}

extension Auth0Contracts3.LogStreams.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/log-streams"
        HTTP.Body.json(Auth0.CreateLogStreamRequestContent.self)
    }
}

extension Auth0Contracts3.LogStreams.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/log-streams"
        \.id
    }
}

extension Auth0Contracts3.LogStreams.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/log-streams"
        \.id
        HTTP.Body.json(Auth0Contracts3.LogStreams.Request.Update.self)
    }
}

extension Auth0Contracts3.LogStreams.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/log-streams"
        \.id
    }
}

extension Auth0Contracts3.LogStreams {
    public enum Request {}
}

extension Auth0Contracts3.LogStreams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var status: Auth0Contracts3.LogStreams.Request.Update.Status?
        @Named("isPriority")
        public var isPriority: Bool?
        public var filters: [Auth0.LogStreamFilter]?
        public var piiConfig: Auth0.LogStreamPiiConfig?
        public var sink: Auth0.LogStreamSinkPatch?

        public init(
            name: String? = nil,
            status: Auth0Contracts3.LogStreams.Request.Update.Status? = nil,
            isPriority: Bool? = nil,
            filters: [Auth0.LogStreamFilter]? = nil,
            piiConfig: Auth0.LogStreamPiiConfig? = nil,
            sink: Auth0.LogStreamSinkPatch? = nil
        ) {
            self.name = name
            self.status = status
            self.isPriority = isPriority
            self.filters = filters
            self.piiConfig = piiConfig
            self.sink = sink
        }
    }
}

extension Auth0Contracts3.LogStreams.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "paused": .paused
            case "suspended": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .paused: "paused"
        case .suspended: "suspended"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts3.LogStreams.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case suspended
        case other(String)
    }
}
