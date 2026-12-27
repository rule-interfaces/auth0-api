public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamEventBridgeResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var subscriptions: [Auth0.EventStreamSubscription]?
        public var destination: Auth0.EventStreamEventBridgeDestination?
        public var status: Auth0.EventStreamEventBridgeResponseContent.Status?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            name: String? = nil,
            subscriptions: [Auth0.EventStreamSubscription]? = nil,
            destination: Auth0.EventStreamEventBridgeDestination? = nil,
            status: Auth0.EventStreamEventBridgeResponseContent.Status? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.subscriptions = subscriptions
            self.destination = destination
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Auth0.EventStreamEventBridgeResponseContent.Status {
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

extension Auth0.EventStreamEventBridgeResponseContent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
