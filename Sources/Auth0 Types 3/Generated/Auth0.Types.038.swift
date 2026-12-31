public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamActionDestination: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.EventStreamActionDestination.TypeValue
        public var configuration: Auth0.EventStreamActionConfiguration

        public init(configuration: Auth0.EventStreamActionConfiguration) {
            self.configuration = configuration
            self.type = .action
        }

        private init(type: Auth0.EventStreamActionDestination.TypeValue, configuration: Auth0.EventStreamActionConfiguration) {
            self.type = type
            self.configuration = configuration
        }
    }
}

extension Auth0.EventStreamActionDestination.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.EventStreamActionDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case action
    }
}
