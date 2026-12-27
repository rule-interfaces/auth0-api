public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamEventBridgeDestination: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.EventStreamEventBridgeDestination.TypeValue
        public var configuration: Auth0.EventStreamEventBridgeConfiguration

        public init(configuration: Auth0.EventStreamEventBridgeConfiguration) {
            self.configuration = configuration
            self.type = .eventbridge
        }

        private init(type: Auth0.EventStreamEventBridgeDestination.TypeValue, configuration: Auth0.EventStreamEventBridgeConfiguration) {
            self.type = type
            self.configuration = configuration
        }
    }
}

extension Auth0.EventStreamEventBridgeDestination.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.EventStreamEventBridgeDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eventbridge
    }
}
