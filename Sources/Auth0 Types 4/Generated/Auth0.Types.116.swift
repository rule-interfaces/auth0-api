public import Auth0_Types_1
public import Auth0_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamEventBridgeResponseSchema: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var status: Auth0.LogStreamEventBridgeResponseSchema.Status?
        public var type: String?
        @Named("isPriority")
        public var isPriority: Bool?
        public var filters: [Auth0.LogStreamFilter]?
        public var piiConfig: Auth0.LogStreamPiiConfig?
        public var sink: Auth0.LogStreamEventBridgeSink?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String? = nil,
            name: String? = nil,
            status: Auth0.LogStreamEventBridgeResponseSchema.Status? = nil,
            type: String? = nil,
            isPriority: Bool? = nil,
            filters: [Auth0.LogStreamFilter]? = nil,
            piiConfig: Auth0.LogStreamPiiConfig? = nil,
            sink: Auth0.LogStreamEventBridgeSink? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.name = name
            self.status = status
            self.type = type
            self.isPriority = isPriority
            self.filters = filters
            self.piiConfig = piiConfig
            self.sink = sink
            self.additional = additional
        }
    }
}

extension Auth0.LogStreamEventBridgeResponseSchema.Status {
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

extension Auth0.LogStreamEventBridgeResponseSchema {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case suspended
        case other(String)
    }
}
