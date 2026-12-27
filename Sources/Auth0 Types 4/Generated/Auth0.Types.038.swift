public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEventStreamActionRequestContent: Hashable, Sendable, JSON.Coded {
        public var destination: Auth0.EventStreamActionDestination
        public var name: String?
        public var subscriptions: [Auth0.EventStreamSubscription]?
        public var status: Auth0.CreateEventStreamActionRequestContent.Status?

        public init(
            destination: Auth0.EventStreamActionDestination,
            name: String? = nil,
            subscriptions: [Auth0.EventStreamSubscription]? = nil,
            status: Auth0.CreateEventStreamActionRequestContent.Status? = nil
        ) {
            self.destination = destination
            self.name = name
            self.subscriptions = subscriptions
            self.status = status
        }
    }
}

extension Auth0.CreateEventStreamActionRequestContent.Status {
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

extension Auth0.CreateEventStreamActionRequestContent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
